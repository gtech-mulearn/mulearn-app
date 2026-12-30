import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/missing_item.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/reload_in_workspace.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_filter.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_tasks_providers.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_task_labels.dart';

/// The tasks the intern's Leads assigned to them, newest first, from every
/// team they were in: a search, a chip per status, and where each task is. A
/// row opens the task.
class InternTasksScreen extends ConsumerStatefulWidget {
  const InternTasksScreen({super.key});

  @override
  ConsumerState<InternTasksScreen> createState() => _InternTasksScreenState();
}

class _InternTasksScreenState extends ConsumerState<InternTasksScreen>
    with HidesOutdated<InternTasksScreen> {
  /// The chips after "All", what needs work first.
  static const _statuses = [
    InternTaskStatus.overdue,
    InternTaskStatus.inProgress,
    InternTaskStatus.notStarted,
    InternTaskStatus.onHold,
    InternTaskStatus.waitingForReview,
    InternTaskStatus.completed,
  ];

  final _search = TextEditingController();
  late final _debouncer = SearchDebouncer((query) {
    if (!mounted) return;
    setState(
      () => _filter = query.isEmpty
          ? const InternTaskFilter.all()
          : InternTaskFilter.matching(query),
    );
  });
  InternTaskFilter _filter = const InternTaskFilter.all();

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  /// Shows the tasks with [status], or all. The backend can't search among
  /// them, so a search ends here.
  void _show(InternTaskStatus? status) {
    _search.clear();
    _debouncer.reset();
    setState(
      () => _filter = status == null
          ? const InternTaskFilter.all()
          : InternTaskFilter.withStatus(status),
    );
  }

  /// Opens [task]'s page, which loads it fresh. If it changed there or
  /// meanwhile, or is gone, its row says so afterwards.
  Future<void> _open(InternTask task) async {
    final before = ref.read(internTasksControllerProvider(_filter));
    final page = ref.listenManual(
      internTaskControllerProvider(task.id),
      (_, _) {},
    );
    await context.push<void>(RoutePaths.internTaskPath(task.id));
    if (!mounted) return;
    final now = page.read();
    page.close();
    final provider = internTasksControllerProvider(_filter);
    final list = ref.read(provider.notifier);
    if (now.isMissing) {
      list.removeRow(task.id);
    } else if (now.isLoading || now.hasError) {
      // What it is now isn't known. After a change the list loads again, too:
      // the old rows would show the task as it was before.
      return hideIfReloaded(provider, since: before);
    } else if (now.value case final newer? when newer != task) {
      list.replaceRow(newer);
    } else {
      return;
    }
    // It may belong in other lists than before. After a change they load
    // again already.
    if (!ref.read(provider).isLoading) {
      ref.invalidate(internTasksControllerProvider);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = internTasksControllerProvider(_filter);
    final status = switch (_filter) {
      InternTasksWithStatus(:final status) => status,
      _ => null,
    };
    Future<void> reload() => reloadInWorkspace(ref, () {
      ref.invalidate(internOverviewProvider);
      return ref.refresh(provider.future);
    });
    final today = ref.watch(indiaTodayProvider);
    final team = ref.watch(internOverviewProvider).value?.team?.id;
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
              hint: 'Search tasks',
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
                MuFilterChip(
                  label: 'All',
                  selected: status == null,
                  onTap: () => _show(null),
                ),
                for (final each in _statuses) ...[
                  const SizedBox(width: MuSpacing.space2),
                  MuFilterChip(
                    label: taskStatusLabel(each),
                    selected: status == each,
                    onTap: () => _show(each),
                  ),
                ],
              ],
            ),
          ),
          Expanded(
            child: watchUpToDate(provider).when(
              skipError: true,
              skipLoadingOnReload: true,
              loading: () =>
                  const Center(child: MuDotsLoader(label: 'Loading tasks…')),
              error: (error, _) => ErrorRetryView(
                error: error,
                onRetry: () => reload().ignore(),
              ),
              data: (view) {
                final tasks = view.paged.items;
                return MuPagedListView<InternTask>(
                  // Another list starts at its top.
                  key: ValueKey(_filter),
                  state: view.paged,
                  grouped: true,
                  padding: const EdgeInsets.fromLTRB(
                    MuSpacing.space5,
                    0,
                    MuSpacing.space5,
                    MuSpacing.space8,
                  ),
                  onRefresh: reload,
                  onLoadMore: () => ref.read(provider.notifier).loadMore(),
                  header: [
                    // For a status the backend counts titles with the
                    // word in them, too.
                    if (tasks.isNotEmpty && status == null)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: MuSpacing.space2,
                        ),
                        child: Text(
                          countOf(view.count, 'task'),
                          style: context.mu.text.caption,
                        ),
                      ),
                  ],
                  empty: _filter is AllInternTasks
                      ? const MuStateDisplay(
                          variant: MuStateVariant.noTasks,
                          size: MuStateSize.sm,
                          title: 'No tasks yet',
                          description:
                              'The tasks your Lead assigns to you show up '
                              'here.',
                        )
                      : const MuStateDisplay(
                          variant: MuStateVariant.noResults,
                          size: MuStateSize.sm,
                          title: 'No tasks match',
                          description: 'Try another search or filter.',
                        ),
                  itemBuilder: (context, task, i) => _TaskRow(
                    task: task,
                    today: today,
                    // Said only when it isn't the team they are in now.
                    showTeam: team != null && task.team?.id != team,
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
    required this.today,
    required this.showTeam,
    required this.divider,
    required this.onTap,
  });

  final InternTask task;
  final DateTime today;
  final bool showTeam;
  final bool divider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final state = task.state;
    final look = taskStateLook(state);
    final karma = task.karmaAwarded;
    return MuFeedRow(
      leading: MuFeedIcon(look.icon, tone: look.tone),
      subject: task.title,
      time: [
        if (state != null) taskStateLabel(state),
        // Only the first submission has to be in time.
        if (task.deadline case final deadline?
            when task.isOpen && task.submittedAt == null)
          taskDueLabel(deadline, today),
        if (showTeam) ?task.team?.name,
      ].join(' · '),
      trailing: karma > 0 ? MuFeedAmount('+${formatCount(karma)}') : null,
      trailingLabel: karma > 0 ? countOf(karma, 'karma', 'karma') : null,
      divider: divider,
      onTap: onTap,
    );
  }
}
