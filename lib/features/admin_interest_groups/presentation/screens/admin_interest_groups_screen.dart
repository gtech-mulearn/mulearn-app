import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/entities/admin_interest_group.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/ig_labels.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/providers/admin_interest_groups_providers.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/widgets/ig_code_badge.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/widgets/ig_status_pill.dart';

/// Admin workspace: every Interest Group, any status, by name, with a
/// search. A row opens the group, where it is edited, activated or
/// deactivated.
class AdminInterestGroupsScreen extends ConsumerStatefulWidget {
  const AdminInterestGroupsScreen({super.key});

  @override
  ConsumerState<AdminInterestGroupsScreen> createState() =>
      _AdminInterestGroupsScreenState();
}

class _AdminInterestGroupsScreenState
    extends ConsumerState<AdminInterestGroupsScreen> {
  final _search = TextEditingController();
  late final _debouncer = SearchDebouncer((query) {
    if (mounted) setState(() => _query = query);
  });
  String _query = '';

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final provider = adminInterestGroupsControllerProvider(_query);
    return MuWorkspacePage(
      title: 'Interest groups',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space5,
              MuSpacing.space2,
              MuSpacing.space5,
              MuSpacing.space3,
            ),
            child: MuSearchField(
              controller: _search,
              hint: 'Search by name',
              onChanged: _debouncer.onChanged,
              onSubmitted: _debouncer.submit,
            ),
          ),
          Expanded(
            child: ref
                .watch(provider)
                .when(
                  skipError: true,
                  skipLoadingOnReload: true,
                  loading: () => const Center(
                    child: MuDotsLoader(label: 'Loading interest groups…'),
                  ),
                  error: (error, _) => ErrorRetryView(
                    error: error,
                    onRetry: () => ref.invalidate(provider),
                  ),
                  data: (view) => MuPagedListView<AdminInterestGroup>(
                    state: view.paged,
                    grouped: true,
                    padding: const EdgeInsets.fromLTRB(
                      MuSpacing.space5,
                      0,
                      MuSpacing.space5,
                      MuSpacing.space8,
                    ),
                    onRefresh: () => ref.refresh(provider.future),
                    onLoadMore: () => ref.read(provider.notifier).loadMore(),
                    header: [
                      if (view.paged.items.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(
                            bottom: MuSpacing.space2,
                          ),
                          child: Text(
                            countOf(view.count, 'interest group'),
                            style: mu.text.caption,
                          ),
                        ),
                    ],
                    empty: _query.isEmpty
                        ? const MuStateDisplay(
                            variant: MuStateVariant.noResults,
                            size: MuStateSize.sm,
                            title: 'No interest groups yet',
                            description:
                                'Interest groups show up here once they '
                                'are created.',
                          )
                        : const MuStateDisplay(
                            variant: MuStateVariant.noResults,
                            size: MuStateSize.sm,
                            title: 'No interest groups match',
                            description: 'Try another name.',
                          ),
                    itemBuilder: (context, group, i) => _GroupRow(
                      group: group,
                      divider: i < view.paged.items.length - 1,
                    ),
                  ),
                ),
          ),
        ],
      ),
    );
  }
}

class _GroupRow extends StatelessWidget {
  const _GroupRow({required this.group, required this.divider});

  final AdminInterestGroup group;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final active = group.status == IgStatus.active;
    return MuFeedRow(
      leading: IgCodeBadge(code: group.code, category: group.category),
      subject: group.name,
      time: igSummary(group),
      // Active is the usual state; only the others are called out.
      trailing: active ? null : IgStatusPill(group.status),
      trailingLabel: igStatusLabel(group.status),
      divider: divider,
      onTap: () =>
          unawaited(context.push(RoutePaths.adminInterestGroupPath(group.id))),
    );
  }
}
