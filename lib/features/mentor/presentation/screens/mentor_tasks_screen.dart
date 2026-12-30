import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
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

class _MentorTasksScreenState extends ConsumerState<MentorTasksScreen> {
  final _search = TextEditingController();
  late final _debouncer = SearchDebouncer((query) {
    if (mounted) setState(() => _filter = _filter.copyWith(search: query));
  });
  MentorTaskFilter _filter = const MentorTaskFilter();

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  /// Opens [task]'s page, which loads it fresh. If it changed or is gone
  /// meanwhile, the row is out of date. Only then: a reload starts at the
  /// first page again.
  Future<void> _open(MentorTask task) async {
    final page = ref.listenManual(mentorTaskProvider(task.id), (_, _) {});
    await context.push(RoutePaths.mentorTaskPath(task.id));
    final now = page.read();
    page.close();
    if (!mounted) return;
    final gone = switch (now.error) {
      ApiException(kind: ApiErrorKind.notFound) => true,
      _ => false,
    };
    if (gone || (now.value ?? task) != task) {
      ref.read(mentorTaskActionsProvider.notifier).reloadLists();
    }
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final provider = mentorTasksControllerProvider(_filter);
    return MuWorkspacePage(
      title: 'Task requests',
      bottom: MuButton(
        label: 'New task request',
        icon: LucideIcons.plus,
        block: true,
        onPressed: () => unawaited(context.push(RoutePaths.mentorTaskNew)),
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
                for (final status in [
                  null,
                  TaskRequestStatus.pending,
                  TaskRequestStatus.changesRequested,
                  TaskRequestStatus.rejected,
                  TaskRequestStatus.approved,
                ]) ...[
                  if (status != null) const SizedBox(width: MuSpacing.space2),
                  MuFilterChip(
                    label: status == null
                        ? 'All'
                        : taskRequestStatusLabel(status),
                    selected: _filter.status == status,
                    onTap: () => setState(
                      () => _filter = _filter.copyWith(status: status),
                    ),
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
                  data: (view) => MuPagedListView<MentorTask>(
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
                      divider: i < view.paged.items.length - 1,
                      onTap: () => unawaited(_open(task)),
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
