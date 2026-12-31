import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/reload_in_workspace.dart';
import 'package:mulearn_app/core/session/session_providers.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/utils/showing_retry.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/hub_group.dart';
import 'package:mulearn_app/core/widgets/hub_section.dart';
import 'package:mulearn_app/core/widgets/hub_title.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/opens_rows.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_activity.dart';
import 'package:mulearn_app/features/intern/domain/entities/ranked_intern.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_activity_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_leaderboard_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_tasks_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reviews_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheets_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/why_read_only.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/activity_row.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_standing.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_task_labels.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/opens_activity.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/rank_entry.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/review_labels.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/timesheet_labels.dart';

/// The program's handbook, the dashboard's link.
final _playbook = Uri.parse('https://mulearn.org/r/internplaybook');

/// The intern workspace's home: where you stand, what there is to do, the way
/// to each page, and the latest of what you did and of the leaderboard.
/// Loads on open and on pull-to-refresh.
class InternHomeScreen extends ConsumerStatefulWidget {
  const InternHomeScreen({super.key});

  @override
  ConsumerState<InternHomeScreen> createState() => _InternHomeScreenState();
}

class _InternHomeScreenState extends ConsumerState<InternHomeScreen>
    with
        HidesOutdated<InternHomeScreen>,
        OpensRows<InternHomeScreen>,
        OpensActivity<InternHomeScreen> {
  static final _activity = internActivityControllerProvider(null);

  /// What says that there is something to do.
  static final List<ProviderListenable<AsyncValue<Object?>>> _toDo = [
    timesheetDaysProvider,
    reviewMonthProvider,
    allInternTasksProvider,
  ];

  /// Goes to another page with [open], until that has closed. What was logged,
  /// sent or submitted meanwhile isn't to be done any more, also when
  /// [changing], where it shows, can't be loaded again.
  Future<void> _visit(
    Future<void> Function() open, {
    required List<ProviderListenable<AsyncValue<Object?>>> changing,
  }) async {
    final before = [for (final each in changing) ref.read(each)];
    await open();
    if (!mounted) return;
    for (final (i, each) in changing.indexed) {
      hideIfReloaded(each, since: before[i]);
    }
  }

  void _open(String path) => unawaited(
    _visit(() => context.push<void>(path), changing: [..._toDo, _activity]),
  );

  void _openActivity(InternActivity activity) => unawaited(
    // This looks after the activity itself.
    _visit(
      () => openActivity(activity, list: () => _activity),
      changing: _toDo,
    ),
  );

  Future<void> _reload() => reloadInWorkspace(ref, () {
    ref.read(timesheetActionsProvider.notifier).reload();
    ref.read(reviewActionsProvider.notifier).reload();
    ref
      ..invalidate(internOverviewProvider)
      ..invalidate(internTasksControllerProvider)
      ..invalidate(internRankProvider)
      ..invalidate(internLeaderboardControllerProvider);
    return Future.wait<void>([
      ref.read(internOverviewProvider.future),
      ref.read(internRankProvider.future),
      ref.read(timesheetDaysProvider.future),
      ref.read(reviewMonthProvider.future),
      ref.read(_activity.notifier).whenLoaded(),
      ref.read(topInternsProvider.future),
    ]);
  });

  @override
  Widget build(BuildContext context) {
    final today = ref.watch(indiaTodayProvider);
    final canWork = ref.watch(whyReadOnlyProvider) == null;
    final timesheetsDue = switch (watchUpToDate(timesheetDaysProvider).value) {
      final days? => timesheetDueLabel(days),
      _ => null,
    };
    final tasksDue = switch (watchUpToDate(allInternTasksProvider).value) {
      final tasks? when canWork => tasksDueLabel(tasks.paged.items, today),
      _ => null,
    };
    final reviewDue = switch (watchUpToDate(reviewMonthProvider).value) {
      final month? when canWork => reviewDueLabel(month, today),
      _ => null,
    };
    void retry() => _reload().ignore();
    return MuWorkspacePage(
      body: MuRefresh(
        onRefresh: _reload,
        child: ListView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: muListPadding,
          children: [
            const HubTitle('Intern workspace'),
            const SizedBox(height: MuSpacing.space3),
            InternStanding(onRetry: retry),
            HubGroup(
              'Your work',
              rows: [
                (
                  icon: LucideIcons.clipboardCheck,
                  tone: MuFeedTone.event,
                  title: 'Timesheets',
                  caption: 'What you did each day',
                  status: timesheetsDue,
                  urgent: false,
                  onTap: () => _open(RoutePaths.internTimesheets),
                ),
                (
                  icon: LucideIcons.listChecks,
                  tone: MuFeedTone.event,
                  title: 'Tasks',
                  caption: 'What your Lead assigned to you',
                  status: tasksDue,
                  urgent: tasksDue != null,
                  onTap: () => _open(RoutePaths.internTasks),
                ),
                (
                  icon: LucideIcons.lineChart,
                  tone: MuFeedTone.event,
                  title: 'Monthly review',
                  caption: 'Look back at your month',
                  status: reviewDue,
                  // There are only a few days for it.
                  urgent: reviewDue != null,
                  onTap: () => _open(RoutePaths.internReviews),
                ),
                (
                  icon: LucideIcons.calendarOff,
                  tone: MuFeedTone.event,
                  title: 'Leave',
                  caption: 'Ask for days off',
                  status: null,
                  urgent: false,
                  onTap: () => _open(RoutePaths.internLeaves),
                ),
              ],
            ),
            HubGroup(
              'Your internship',
              rows: [
                (
                  icon: LucideIcons.users,
                  tone: MuFeedTone.event,
                  title: 'Team',
                  caption: 'Who you work with',
                  status: null,
                  urgent: false,
                  onTap: () => _open(RoutePaths.internTeam),
                ),
                (
                  icon: LucideIcons.zap,
                  tone: MuFeedTone.karma,
                  title: 'Karma history',
                  caption: 'What brought you karma',
                  status: null,
                  urgent: false,
                  onTap: () => _open(RoutePaths.internKarma),
                ),
                (
                  icon: LucideIcons.bookOpen,
                  tone: MuFeedTone.neutral,
                  title: 'Playbook',
                  caption: 'Guides and tips, in your browser',
                  status: null,
                  urgent: false,
                  onTap: () => ref.read(openExternalProvider)(_playbook),
                ),
              ],
            ),
            HubSection(
              'Recent activity',
              action: 'All activity',
              onAction: () => _open(RoutePaths.internActivity),
              value: watchUpToDate(_activity),
              onRetry: retry,
              builder: (activity) => _LatestActivity(
                activity.loaded,
                today: today,
                onOpen: _openActivity,
              ),
            ),
            HubSection(
              'Top interns',
              action: 'Full board',
              onAction: () => _open(RoutePaths.internLeaderboard),
              value: ref.watch(topInternsProvider).showingRetry,
              onRetry: retry,
              builder: _TopInterns.new,
            ),
          ],
        ),
      ),
    );
  }
}

/// The first few of [activity], or what will be here.
class _LatestActivity extends StatelessWidget {
  const _LatestActivity(
    this.activity, {
    required this.today,
    required this.onOpen,
  });

  final List<InternActivity> activity;
  final DateTime today;
  final void Function(InternActivity activity) onOpen;

  static const _count = 5;

  @override
  Widget build(BuildContext context) {
    final latest = activity.take(_count).toList();
    if (latest.isEmpty) {
      return const MuEmptyLine('What you log, send and submit shows up here.');
    }
    return MuFeedGroup(
      children: [
        for (final (i, each) in latest.indexed)
          ActivityRow(
            each,
            today: today,
            divider: i < latest.length - 1,
            onTap: () => onOpen(each),
          ),
      ],
    );
  }
}

/// The board's first places. Each opens the person's profile.
class _TopInterns extends ConsumerWidget {
  const _TopInterns(this.interns);

  final List<RankedIntern> interns;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (interns.isEmpty) {
      return const MuEmptyLine('No one is on the board yet.');
    }
    final me = ref.watch(currentUserProvider).value?.muid;
    return MuFeedGroup(
      children: [
        for (final intern in interns)
          MuRankRow(
            rank: intern.rank,
            entry: rankEntryOf(intern),
            maxKarma: interns.first.karma,
            isMe: intern.muid == me,
            onTap: () => unawaited(
              context.push<void>(RoutePaths.publicProfilePath(intern.muid)),
            ),
          ),
      ],
    );
  }
}
