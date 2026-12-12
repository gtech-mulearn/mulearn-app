import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_markdown.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/entities/admin_interest_group.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/ig_labels.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/providers/admin_interest_groups_providers.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/widgets/ig_code_badge.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/widgets/ig_status_pill.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/widgets/interest_group_edit_sheet.dart';

/// One Interest Group: its details, an edit sheet, and activate or
/// deactivate. A company's request shows where it is decided (Approvals)
/// instead of a switch.
class AdminInterestGroupScreen extends ConsumerWidget {
  const AdminInterestGroupScreen({required this.id, super.key});

  final String id;

  static const _title = 'Interest group';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = adminInterestGroupProvider(id);
    return ref
        .watch(provider)
        .when(
          skipError: true,
          skipLoadingOnReload: true,
          loading: () => const MuWorkspacePage(
            title: _title,
            body: Center(child: MuDotsLoader(label: 'Loading…')),
          ),
          error: (error, _) => MuWorkspacePage(
            title: _title,
            body: ErrorRetryView(
              error: error,
              onRetry: () => ref.invalidate(provider),
            ),
          ),
          data: (group) => _GroupPage(group: group),
        );
  }
}

class _GroupPage extends ConsumerStatefulWidget {
  const _GroupPage({required this.group});

  final AdminInterestGroup group;

  @override
  ConsumerState<_GroupPage> createState() => _GroupPageState();
}

class _GroupPageState extends ConsumerState<_GroupPage> {
  bool _busy = false;

  AdminInterestGroup get _group => widget.group;

  Future<void> _setActive({required bool active}) async {
    final group = _group;
    if (!active) {
      final sure = await showMuConfirm(
        context,
        title: 'Deactivate ${group.name}?',
        body:
            'Members stay in it, but no one new can join and it no longer '
            'shows in the list members browse. You can activate it again '
            'later.',
        confirmLabel: 'Deactivate',
        destructive: true,
      );
      if (!sure || !mounted) return;
    }
    setState(() => _busy = true);
    try {
      final actions = ref.read(adminInterestGroupActionsProvider.notifier);
      final message = active
          ? await actions.activate(group.id)
          : await actions.deactivate(group.id);
      if (!mounted) return;
      MuToast.show(context, message: message, type: MuToastType.success);
    } on Object catch (e) {
      if (!mounted) return;
      MuToast.show(
        context,
        message: ApiException.messageFor(e),
        type: MuToastType.error,
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Widget? _statusAction() {
    final status = _group.status;
    if (!status.canToggle) return null;
    return status == IgStatus.active
        ? MuButton(
            label: 'Deactivate',
            icon: LucideIcons.powerOff,
            variant: MuButtonVariant.outline,
            block: true,
            loading: _busy,
            onPressed: _busy
                ? null
                : () => unawaited(_setActive(active: false)),
          )
        : MuButton(
            label: 'Activate',
            icon: LucideIcons.power,
            block: true,
            loading: _busy,
            onPressed: _busy ? null : () => unawaited(_setActive(active: true)),
          );
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final group = _group;
    final now = ref.watch(clockProvider)().toLocal();
    final canApprove =
        ref
            .watch(workspaceAccessProvider)
            .value
            ?.adminTools
            .contains(AdminTool.approvals) ??
        false;
    String changed(DateTime? at, String? by) => [
      if (at != null) _when(at.toLocal(), now),
      if (by != null) 'by $by',
    ].join(' ');

    return MuWorkspacePage(
      title: AdminInterestGroupScreen._title,
      action: MuIconButton(
        icon: LucideIcons.pencil,
        tooltip: 'Edit details',
        onPressed: () => unawaited(InterestGroupEditSheet.show(context, group)),
      ),
      bottom: _statusAction(),
      body: MuRefresh(
        onRefresh: () =>
            ref.refresh(adminInterestGroupProvider(group.id).future),
        child: ListView(
          padding: muListPadding,
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            Row(
              children: [
                IgCodeBadge(
                  code: group.code,
                  category: group.category,
                  size: 56,
                ),
                const SizedBox(width: MuSpacing.space4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(group.name, style: mu.text.title2),
                      ),
                      const SizedBox(height: MuSpacing.space1),
                      Text(igSummary(group), style: mu.text.caption),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: MuSpacing.space4),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: IgStatusPill(group.status),
            ),
            if (group.status == IgStatus.requested) ...[
              const SizedBox(height: MuSpacing.space3),
              Text(
                canApprove
                    ? 'A company asked for this group. Approve or reject it '
                          'in Approvals.'
                    : 'A company asked for this group. An Admin decides it '
                          'in Approvals.',
                style: mu.text.body.copyWith(color: mu.colors.ink2),
              ),
              if (canApprove)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: MuButton(
                    label: 'Open Approvals',
                    icon: LucideIcons.inbox,
                    variant: MuButtonVariant.ghost,
                    size: MuButtonSize.small,
                    onPressed: () =>
                        unawaited(context.push(RoutePaths.adminApprovals)),
                  ),
                ),
            ],
            const MuSectionEyebrow('About'),
            if (group.about case final about?)
              MuMarkdown(about)
            else
              const MuEmptyLine('No description yet.'),
            const MuSectionEyebrow('Details'),
            MuSurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Fact('Resource link', group.resource ?? 'Not set'),
                  _Fact('Office hours', group.officeHours ?? 'Not set'),
                  _Fact('Leads', _names(group.leads)),
                  _Fact('Mentors', _names(group.mentors)),
                  if (group.createdAt != null || group.createdBy != null)
                    _Fact('Created', changed(group.createdAt, group.createdBy)),
                  if (group.updatedAt != null || group.updatedBy != null)
                    _Fact(
                      'Last changed',
                      changed(group.updatedAt, group.updatedBy),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// "Asha, Ravi and 3 more", or "None".
  static String _names(List<String> names) {
    const shown = 5;
    if (names.isEmpty) return 'None';
    if (names.length <= shown) return names.join(', ');
    return '${names.take(shown).join(', ')} and ${names.length - shown} more';
  }

  /// "3h ago", "Mon 2 Nov", or "Mon 2 Nov 2025" in another year.
  static String _when(DateTime at, DateTime now) =>
      at.year != now.year && now.difference(at).inDays > 1
      ? '${formatDay(at)} ${at.year}'
      : formatAgo(at, now);
}

/// A label over its value.
class _Fact extends StatelessWidget {
  const _Fact(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: MuSpacing.space2),
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: mu.text.caption),
            const SizedBox(height: 2),
            Text(value, style: mu.text.body),
          ],
        ),
      ),
    );
  }
}
