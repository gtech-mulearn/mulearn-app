import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/level_label.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/admin_members/domain/entities/admin_member.dart';
import 'package:mulearn_app/features/admin_members/domain/member_sort.dart';
import 'package:mulearn_app/features/admin_members/presentation/providers/admin_members_providers.dart';

/// Admin workspace: Members. Everyone on μLearn, searched on the server by
/// name, muID, email or phone, newest first or by karma or name. A row opens
/// the member, where an Admin changes their roles.
class AdminMembersScreen extends ConsumerStatefulWidget {
  const AdminMembersScreen({super.key});

  @override
  ConsumerState<AdminMembersScreen> createState() => _AdminMembersScreenState();
}

class _AdminMembersScreenState extends ConsumerState<AdminMembersScreen> {
  final _search = TextEditingController();
  late final _debouncer = SearchDebouncer((q) {
    if (mounted) setState(() => _query = q);
  });
  String _query = '';
  MemberSort _sort = MemberSort.newest;

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final provider = adminMembersControllerProvider(
      search: _query,
      sort: _sort,
    );
    final state = ref.watch(provider);
    return MuWorkspacePage(
      title: 'Members',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space5,
              MuSpacing.space2,
              MuSpacing.space5,
              0,
            ),
            child: MuSearchField(
              controller: _search,
              hint: 'Name, muID, email or phone',
              onChanged: _debouncer.onChanged,
              onSubmitted: _debouncer.submit,
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: MuSpacing.space5,
              vertical: MuSpacing.space3,
            ),
            child: Row(
              children: [
                for (final s in MemberSort.values) ...[
                  MuFilterChip(
                    label: s.label,
                    selected: _sort == s,
                    onTap: () => setState(() => _sort = s),
                  ),
                  const SizedBox(width: MuSpacing.space2),
                ],
              ],
            ),
          ),
          Expanded(
            child: state.when(
              skipError: true,
              skipLoadingOnReload: true,
              loading: () =>
                  const Center(child: MuDotsLoader(label: 'Loading members…')),
              error: (e, _) => ErrorRetryView(
                error: e,
                onRetry: () => ref.invalidate(provider),
              ),
              data: (view) => MuPagedListView<AdminMemberRow>(
                state: view.paged,
                grouped: true,
                onRefresh: () => ref.refresh(provider.future),
                onLoadMore: () => ref.read(provider.notifier).loadMore(),
                padding: const EdgeInsets.fromLTRB(
                  MuSpacing.space5,
                  0,
                  MuSpacing.space5,
                  MuSpacing.space8,
                ),
                header: [
                  if (view.count > 0)
                    Padding(
                      padding: const EdgeInsets.only(bottom: MuSpacing.space2),
                      child: Text(
                        countOf(view.count, 'member'),
                        style: mu.text.caption,
                      ),
                    ),
                ],
                empty: MuStateDisplay(
                  variant: MuStateVariant.noResults,
                  size: MuStateSize.sm,
                  title: 'No members found',
                  description: _query.isEmpty
                      ? null
                      : 'Try another name, muID, email or phone number.',
                ),
                itemBuilder: (context, member, i) => _MemberRow(
                  member: member,
                  last: i == view.paged.items.length - 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MemberRow extends StatelessWidget {
  const _MemberRow({required this.member, required this.last});

  final AdminMemberRow member;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final m = member;
    final karma = m.karma;
    final hint = [
      if (m.muid.isNotEmpty) m.muid,
      if (m.level != null) levelLabel(m.level),
    ].join(' · ');
    return MuFeedRow(
      leading: MuAvatar(
        name: m.displayName,
        size: MuSizes.avatarMd,
        ring: false,
      ),
      subject: m.displayName,
      time: hint.isEmpty ? null : hint,
      trailing: karma == null ? null : MuFeedAmount(muGrouped(karma)),
      trailingLabel: karma == null ? null : '${muGrouped(karma)} karma',
      divider: !last,
      onTap: () =>
          unawaited(context.push(RoutePaths.adminMemberPath(m.id), extra: m)),
    );
  }
}
