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
import 'package:mulearn_app/core/widgets/filter_chips.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/core/widgets/opens_rows.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_filter.dart';
import 'package:mulearn_app/features/mentor/domain/entities/task_request_status.dart';
import 'package:mulearn_app/features/mentor/presentation/providers/mentor_tasks_providers.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/task_request_labels.dart';

/// The tasks a mentor proposed for their interest groups, newest first: a
/// search, a chip per status, and where each task's review is. A row opens
/// the task.
class MentorTasksScreen extends ConsumerStatefulWidget {
  const MentorTasksScreen({super.key});

  @override
  ConsumerState<MentorTasksScreen> createState() => _MentorTasksScreenState();
}

class _MentorTasksScreenState extends ConsumerState<MentorTasksScreen>
    with HidesOutdated<MentorTasksScreen>, OpensRows<MentorTasksScreen> {
  /// The chips after "All".
  static const _statuses = [
    TaskRequestStatus.pending,
    TaskRequestStatus.changesRequested,
    TaskRequestStatus.rejected,
    TaskRequestStatus.approved,
  ];

  final _search = TextEditingController();
  late final _debouncer = SearchDebouncer((query) {
    if (mounted) setState(() => _filter = _filter.copyWith(search: query));
  });
  MentorTaskFilter _filter = const MentorTaskFilter();

  /// How many tasks were proposed from here. After each, the list starts at
  /// the top again.
  int _proposed = 0;

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  /// Opens the form for a new task. Once it is sent, the list shows it: the
  /// newest of the tasks that await approval.
  Future<void> _propose() async {
    final sent = await context.push<bool>(RoutePaths.mentorTaskNew) ?? false;
    if (!sent || !mounted) return;
    _search.clear();
    _debouncer.reset();
    const waiting = TaskRequestStatus.pending;
    setState(() {
      _filter = MentorTaskFilter(
        status: _filter.status == waiting ? waiting : null,
      );
      _proposed++;
    });
    // It has just begun to load again.
    hideOutdated(mentorTasksControllerProvider(_filter));
  }

  Future<void> _open(MentorTask task) => openRow(
    task,
    path: RoutePaths.mentorTaskPath(task.id),
    item: mentorTaskProvider(task.id),
    list: () => mentorTasksControllerProvider(_filter),
    rows: () => ref.read(mentorTasksControllerProvider(_filter).notifier),
    reload: () => ref.read(mentorTaskActionsProvider.notifier).reloadLists(),
  );

  @override
  Widget build(BuildContext context) {
    final provider = mentorTasksControllerProvider(_filter);
    return MuWorkspacePage(
      title: 'Task requests',
      bottom: MuButton(
        label: 'New task request',
        icon: LucideIcons.plus,
        block: true,
        onPressed: () => unawaited(_propose()),
      ),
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
          FilterChips<TaskRequestStatus>(
            values: _statuses,
            labelOf: taskRequestStatusLabel,
            selected: _filter.status,
            onSelected: (status) =>
                setState(() => _filter = _filter.copyWith(status: status)),
          ),
          Expanded(
            child: watchUpToDate(provider).when(
              skipError: true,
              skipLoadingOnReload: true,
              loading: () =>
                  const Center(child: MuDotsLoader(label: 'Loading tasks…')),
              error: (error, _) => ErrorRetryView(
                error: error,
                onRetry: () => ref.invalidate(provider),
              ),
              data: (view) {
                final tasks = view.paged.items;
                return MuPagedListView<MentorTask>(
                  // Another list starts at its top.
                  key: ValueKey((_filter, _proposed)),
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
                    if (tasks.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: MuSpacing.space2),
                        child: Text(
                          countOf(view.count, 'task'),
                          style: context.mu.text.caption,
                        ),
                      ),
                  ],
                  empty: _filter.isEmpty
                      ? const MuStateDisplay(
                          variant: MuStateVariant.noTasks,
                          size: MuStateSize.sm,
                          title: 'No task requests yet',
                          description:
                              'Tasks you propose for your interest groups '
                              'show up here. An admin approves each one '
                              'before learners see it.',
                        )
                      : const MuStateDisplay(
                          variant: MuStateVariant.noResults,
                          size: MuStateSize.sm,
                          title: 'No tasks match',
                          description: 'Try another search or filter.',
                        ),
                  itemBuilder: (context, task, i) => _TaskRow(
                    task: task,
                    divider: i < tasks.length - 1,
                    onTap: () => unawaited(_open(task)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  const _TaskRow({
    required this.task,
    required this.divider,
    required this.onTap,
  });

  final MentorTask task;
  final bool divider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final look = taskRequestLook(task);
    final karma = task.karma;
    return MuFeedRow(
      leading: MuFeedIcon(look.icon, tone: look.tone),
      subject: task.title,
      time: [
        taskRequestLabel(task),
        task.hashtag,
        task.interestGroup ?? '',
      ].where((part) => part.isNotEmpty).join(' · '),
      trailing: karma == null ? null : MuFeedAmount('+${formatCount(karma)}'),
      trailingLabel: karma == null ? null : countOf(karma, 'karma', 'karma'),
      divider: divider,
      onTap: onTap,
    );
  }
}
