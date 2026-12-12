import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task_filter.dart';
import 'package:mulearn_app/features/admin_tasks/presentation/providers/admin_tasks_providers.dart';
import 'package:mulearn_app/features/admin_tasks/presentation/task_labels.dart';

/// Admin workspace: every task, newest first, with a search (title,
/// hashtag, interest group and more), All / Active / Inactive, and who made
/// it. A row opens the task, where it is edited, activated or deactivated.
class AdminTasksScreen extends ConsumerStatefulWidget {
  const AdminTasksScreen({super.key});

  @override
  ConsumerState<AdminTasksScreen> createState() => _AdminTasksScreenState();
}

class _AdminTasksScreenState extends ConsumerState<AdminTasksScreen> {
  final _search = TextEditingController();
  late final _debouncer = SearchDebouncer((query) {
    if (mounted) setState(() => _filter = _filter.copyWith(search: query));
  });
  AdminTaskFilter _filter = const AdminTaskFilter();

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  void _setSource(TaskSource source) => setState(
    () => _filter = _filter.copyWith(
      // Tapping the chosen one again shows every source.
      source: _filter.source == source ? null : source,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final provider = adminTasksControllerProvider(_filter);
    return MuWorkspacePage(
      title: 'Tasks',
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
              hint: 'Search title, hashtag or IG',
              onChanged: _debouncer.onChanged,
              onSubmitted: _debouncer.submit,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space5,
              MuSpacing.space3,
              MuSpacing.space5,
              0,
            ),
            child: MuSegmented<TaskStatusFilter>(
              values: TaskStatusFilter.values,
              selected: _filter.status,
              label: taskStatusLabel,
              onChanged: (status) =>
                  setState(() => _filter = _filter.copyWith(status: status)),
            ),
          ),
          // Four chips: built all at once so each is reachable.
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space5,
              MuSpacing.space3,
              MuSpacing.space5,
              MuSpacing.space2,
            ),
            child: Row(
              children: [
                for (final source in TaskSource.values) ...[
                  if (source != TaskSource.values.first)
                    const SizedBox(width: MuSpacing.space2),
                  MuFilterChip(
                    label: taskSourceLabel(source),
                    selected: _filter.source == source,
                    onTap: () => _setSource(source),
                  ),
                ],
              ],
            ),
          ),
          Expanded(
            child: ref
                .watch(provider)
                .when(
                  skipError: true,
                  skipLoadingOnReload: true,
                  loading: () => const Center(
                    child: MuDotsLoader(label: 'Loading tasks…'),
                  ),
                  error: (error, _) => ErrorRetryView(
                    error: error,
                    onRetry: () => ref.invalidate(provider),
                  ),
                  data: (view) => MuPagedListView<AdminTaskRow>(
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
                          padding: const EdgeInsets.only(top: MuSpacing.space2),
                          child: Text(
                            countOf(view.count, 'task'),
                            style: mu.text.caption,
                          ),
                        ),
                    ],
                    empty: _filter.isEmpty
                        ? const MuStateDisplay(
                            variant: MuStateVariant.noTasks,
                            size: MuStateSize.sm,
                            title: 'No tasks yet',
                            description:
                                'Tasks show up here once they are created.',
                          )
                        : const MuStateDisplay(
                            variant: MuStateVariant.noResults,
                            size: MuStateSize.sm,
                            title: 'No tasks match',
                            description: 'Try another search or filter.',
                          ),
                    itemBuilder: (context, task, i) => _TaskRow(
                      task: task,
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

class _TaskRow extends StatelessWidget {
  const _TaskRow({required this.task, required this.divider});

  final AdminTaskRow task;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final karma = task.karma;
    return MuFeedRow(
      leading: task.active
          ? const MuFeedIcon(LucideIcons.hash, tone: MuFeedTone.event)
          : const MuFeedIcon(LucideIcons.pauseCircle),
      subject: task.title,
      time: taskRowSummary(task),
      trailing: karma == null ? null : MuFeedAmount('+${formatCount(karma)}'),
      trailingLabel: karma == null ? null : countOf(karma, 'karma', 'karma'),
      divider: divider,
      onTap: () => unawaited(context.push(RoutePaths.adminTaskPath(task.id))),
    );
  }
}
