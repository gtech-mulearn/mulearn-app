import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/campus/domain/entities/execom.dart';
import 'package:mulearn_app/features/campus/presentation/providers/execom_providers.dart';

/// The campus's execom (the dashboard's Execom section): who holds which
/// role, each opening their profile. A verified Campus Lead or Lead Enabler
/// adds a current student with a role (or a new role) and removes one.
class CampusExecomScreen extends ConsumerWidget {
  const CampusExecomScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final manager =
        ref.watch(workspaceAccessProvider).value?.campusChapters ?? false;
    final execom = ref.watch(campusExecomProvider);
    return MuWorkspacePage(
      body: MuRefresh(
        onRefresh: () => ref.refresh(campusExecomProvider.future),
        child: ListView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: muListPadding,
          children: [
            Semantics(
              header: true,
              child: Text(
                'Execom',
                style: mu.text.display.copyWith(fontSize: 32),
              ),
            ),
            if (manager) ...[
              const SizedBox(height: MuSpacing.space4),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: MuButton(
                  label: 'Add member',
                  icon: LucideIcons.userPlus,
                  size: MuButtonSize.small,
                  onPressed: () => unawaited(showAddExecomSheet(context)),
                ),
              ),
            ],
            const SizedBox(height: MuSpacing.space4),
            execom.when(
              skipError: true,
              skipLoadingOnReload: true,
              loading: () => const Padding(
                padding: EdgeInsets.all(MuSpacing.space6),
                child: Center(child: MuDotsLoader(label: 'Loading execom…')),
              ),
              error: (e, _) => ErrorRetryView(
                error: e,
                onRetry: () => ref.invalidate(campusExecomProvider),
              ),
              data: (members) => members.isEmpty
                  ? MuStateDisplay(
                      variant: MuStateVariant.noResults,
                      size: MuStateSize.sm,
                      title: 'No execom yet',
                      description: manager
                          ? 'Add the students who run your campus chapter.'
                          : 'The students who run your campus chapter '
                                'appear here.',
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          members.length == 1
                              ? '1 role'
                              : '${members.length} roles',
                          style: mu.text.caption,
                        ),
                        const SizedBox(height: MuSpacing.space2),
                        MuFeedGroup(
                          children: [
                            for (var i = 0; i < members.length; i++)
                              _MemberRow(
                                member: members[i],
                                manager: manager,
                                last: i == members.length - 1,
                              ),
                          ],
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> _report(
  BuildContext context,
  Future<String> Function() action,
  String done,
) async {
  try {
    final message = await action();
    if (context.mounted) {
      MuToast.show(
        context,
        message: message.isEmpty ? done : message,
        type: MuToastType.success,
      );
    }
  } on Object catch (e) {
    if (context.mounted) {
      MuToast.show(
        context,
        message: ApiException.messageFor(e),
        type: MuToastType.error,
      );
    }
  }
}

class _MemberRow extends ConsumerWidget {
  const _MemberRow({
    required this.member,
    required this.manager,
    required this.last,
  });

  final ExecomMember member;
  final bool manager;
  final bool last;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final m = member;
    final name = m.fullName.isEmpty ? m.muid : m.fullName;
    Future<void> remove() async {
      final ok = await showMuConfirm(
        context,
        title: 'Remove $name as ${m.roleTitle}?',
        body: 'They stay a member of the campus; only this role is removed.',
        confirmLabel: 'Remove role',
        destructive: true,
      );
      if (ok && context.mounted) {
        await _report(
          context,
          () => ref.read(execomActionsProvider.notifier).remove(m),
          'Role removed',
        );
      }
    }

    return MuFeedRow(
      leading: MuAvatar(name: name, size: MuSizes.avatarMd),
      subject: name,
      body: m.roleTitle,
      time: [m.muid, if (m.igName != null) m.igName!].join(' · '),
      divider: !last,
      onTap: m.muid.isEmpty
          ? null
          : () => context.push(RoutePaths.publicProfilePath(m.muid)),
      trailing: manager
          ? MuIconButton(
              icon: LucideIcons.userMinus,
              tooltip: 'Remove $name as ${m.roleTitle}',
              onPressed: () => unawaited(remove()),
            )
          : null,
    );
  }
}

/// Find a current student, then pick their role or create one.
Future<void> showAddExecomSheet(BuildContext context) =>
    showMuSheet<void>(context, builder: (_) => const _AddExecomSheet());

class _AddExecomSheet extends ConsumerStatefulWidget {
  const _AddExecomSheet();

  @override
  ConsumerState<_AddExecomSheet> createState() => _AddExecomSheetState();
}

class _AddExecomSheetState extends ConsumerState<_AddExecomSheet> {
  final _search = TextEditingController();
  final _newRole = TextEditingController();
  late final _debouncer = SearchDebouncer((q) {
    if (mounted) setState(() => _query = q);
  });
  String _query = '';
  ExecomCandidate? _person;
  String? _role;
  bool _creating = false;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    _newRole.dispose();
    super.dispose();
  }

  String? get _chosenRole => _creating ? _newRole.text.trim() : _role;

  Future<void> _submit() async {
    final person = _person;
    final role = _chosenRole;
    if (person == null) {
      setState(() => _error = 'Choose a student first.');
      return;
    }
    if (role == null || role.isEmpty) {
      setState(() => _error = 'Choose a role or name a new one.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final message = await ref
          .read(execomActionsProvider.notifier)
          .add(person.muid, role, newRole: _creating);
      if (!mounted) return;
      Navigator.pop(context);
      MuToast.show(
        context,
        message: message.isEmpty ? 'Role assigned' : message,
        type: MuToastType.success,
      );
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = ApiException.messageFor(e);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final person = _person;
    return MuFormSheet(
      title: 'Add to execom',
      lead: 'Current students of your campus only.',
      action: MuButton(
        label: _saving ? 'Adding…' : 'Add to execom',
        block: true,
        onPressed: _saving ? null : () => unawaited(_submit()),
      ),
      children: [
        if (person == null) ...[
          MuSearchField(
            controller: _search,
            hint: 'Search by name or muID',
            onChanged: _debouncer.onChanged,
          ),
          const SizedBox(height: MuSpacing.space3),
          if (_query.trim().isNotEmpty)
            ref
                .watch(execomCandidatesProvider(_query))
                .when(
                  skipLoadingOnReload: true,
                  loading: () => const Padding(
                    padding: EdgeInsets.all(MuSpacing.space4),
                    child: Center(child: MuDotsLoader()),
                  ),
                  error: (e, _) => Text(
                    ApiException.messageFor(e),
                    style: mu.text.caption.copyWith(color: mu.colors.danger),
                  ),
                  data: (people) => people.isEmpty
                      ? Text(
                          'No current student matches.',
                          style: mu.text.caption,
                        )
                      : MuFeedGroup(
                          children: [
                            for (var i = 0; i < people.length; i++)
                              MuFeedRow(
                                leading: MuAvatar(
                                  name: people[i].fullName,
                                  size: MuSizes.avatarMd,
                                ),
                                subject: people[i].fullName.isEmpty
                                    ? people[i].muid
                                    : people[i].fullName,
                                time: people[i].muid,
                                divider: i < people.length - 1,
                                onTap: () =>
                                    setState(() => _person = people[i]),
                              ),
                          ],
                        ),
                ),
        ] else ...[
          MuFeedGroup(
            children: [
              MuFeedRow(
                leading: MuAvatar(
                  name: person.fullName,
                  size: MuSizes.avatarMd,
                ),
                subject: person.fullName.isEmpty
                    ? person.muid
                    : person.fullName,
                time: person.muid,
                divider: false,
                actions: [
                  MuButton(
                    label: 'Change',
                    variant: MuButtonVariant.outline,
                    size: MuButtonSize.small,
                    onPressed: () => setState(() => _person = null),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: MuSpacing.space4),
          Text('Role', style: mu.text.label),
          const SizedBox(height: MuSpacing.space2),
          ref
              .watch(execomRolesProvider)
              .when(
                skipLoadingOnReload: true,
                loading: () => const MuDotsLoader(),
                error: (e, _) => Text(
                  ApiException.messageFor(e),
                  style: mu.text.caption.copyWith(color: mu.colors.danger),
                ),
                data: (roles) => Wrap(
                  spacing: MuSpacing.space2,
                  runSpacing: MuSpacing.space2,
                  children: [
                    for (final r in roles)
                      MuFilterChip(
                        label: r,
                        selected: !_creating && _role == r,
                        onTap: () => setState(() {
                          _role = r;
                          _creating = false;
                          _error = null;
                        }),
                      ),
                    MuFilterChip(
                      label: 'New role',
                      icon: LucideIcons.plus,
                      selected: _creating,
                      onTap: () => setState(() {
                        _creating = true;
                        _error = null;
                      }),
                    ),
                  ],
                ),
              ),
          if (_creating) ...[
            const SizedBox(height: MuSpacing.space3),
            MuTextField(
              label: 'New role name',
              controller: _newRole,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              onChanged: (_) {
                if (_error != null) setState(() => _error = null);
              },
            ),
          ],
        ],
        if (_error != null) ...[
          const SizedBox(height: MuSpacing.space3),
          Text(
            _error!,
            style: mu.text.caption.copyWith(color: mu.colors.danger),
          ),
        ],
      ],
    );
  }
}
