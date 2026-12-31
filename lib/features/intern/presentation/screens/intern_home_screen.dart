import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/reload_in_workspace.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/utils/showing_retry.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/hub_group.dart';
import 'package:mulearn_app/core/widgets/hub_title.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_overview.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_status.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reviews_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheets_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/why_read_only.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_status_pill.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/review_labels.dart';

/// The program's handbook, the dashboard's link.
final _playbook = Uri.parse('https://mulearn.org/r/internplaybook');

/// The intern workspace's home: where you stand (status, team, karma), then
/// the rest of the workspace in groups ([HubGroup]). Loads on open and on
/// pull-to-refresh.
class InternHomeScreen extends ConsumerStatefulWidget {
  const InternHomeScreen({super.key});

  @override
  ConsumerState<InternHomeScreen> createState() => _InternHomeScreenState();
}

class _InternHomeScreenState extends ConsumerState<InternHomeScreen>
    with HidesOutdated<InternHomeScreen> {
  /// Opens a page of the workspace. What was logged or sent there isn't to be
  /// done any more, also when that can't be loaded again.
  Future<void> _open(String path) async {
    final days = ref.read(timesheetDaysProvider);
    final month = ref.read(reviewMonthProvider);
    await context.push<void>(path);
    if (!mounted) return;
    hideIfReloaded(timesheetDaysProvider, since: days);
    hideIfReloaded(reviewMonthProvider, since: month);
  }

  Future<void> _reload() => reloadInWorkspace(ref, () {
    ref.read(timesheetActionsProvider.notifier).reload();
    ref.read(reviewActionsProvider.notifier).reload();
    return ref.refresh(internOverviewProvider.future);
  });

  @override
  Widget build(BuildContext context) {
    final days = watchUpToDate(timesheetDaysProvider).value;
    // Weekends count when they are logged, but nobody has to.
    final logToday =
        days != null &&
        days.today.weekday <= DateTime.friday &&
        days.open.contains(days.today);
    final readOnly = ref.watch(whyReadOnlyProvider);
    final reviewDue = switch (watchUpToDate(reviewMonthProvider).value) {
      final month? when readOnly == null => reviewDueLabel(
        month,
        ref.watch(indiaTodayProvider),
      ),
      _ => null,
    };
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
            ref
                .watch(internOverviewProvider)
                .showingRetry
                .when(
                  skipError: true,
                  skipLoadingOnReload: true,
                  loading: () => const SizedBox(
                    height: 96,
                    child: Center(child: MuDotsLoader()),
                  ),
                  error: (e, _) => MuRetryLine(
                    ApiException.messageFor(e),
                    onRetry: () => _reload().ignore(),
                  ),
                  data: (overview) => overview == null
                      ? const _NoTeamCard()
                      : _Standing(overview, readOnly: readOnly),
                ),
            HubGroup(
              'Your work',
              rows: [
                (
                  icon: LucideIcons.clipboardCheck,
                  tone: MuFeedTone.event,
                  title: 'Timesheets',
                  caption: 'What you did each day',
                  status: logToday ? 'Log today' : null,
                  urgent: false,
                  onTap: () => unawaited(_open(RoutePaths.internTimesheets)),
                ),
                (
                  icon: LucideIcons.listChecks,
                  tone: MuFeedTone.event,
                  title: 'Tasks',
                  caption: 'What your Lead assigned to you',
                  status: null,
                  urgent: false,
                  onTap: () => unawaited(_open(RoutePaths.internTasks)),
                ),
                (
                  icon: LucideIcons.lineChart,
                  tone: MuFeedTone.event,
                  title: 'Monthly review',
                  caption: 'Look back at your month',
                  status: reviewDue,
                  // There are only a few days for it.
                  urgent: reviewDue != null,
                  onTap: () => unawaited(_open(RoutePaths.internReviews)),
                ),
                (
                  icon: LucideIcons.calendarOff,
                  tone: MuFeedTone.event,
                  title: 'Leave',
                  caption: 'Ask for days off',
                  status: null,
                  urgent: false,
                  onTap: () => unawaited(_open(RoutePaths.internLeaves)),
                ),
              ],
            ),
            HubGroup(
              'Progress',
              rows: [
                (
                  icon: LucideIcons.activity,
                  tone: MuFeedTone.event,
                  title: 'Activity',
                  caption: 'What you logged, sent and submitted',
                  status: null,
                  urgent: false,
                  onTap: () => unawaited(_open(RoutePaths.internActivity)),
                ),
                (
                  icon: LucideIcons.zap,
                  tone: MuFeedTone.karma,
                  title: 'Karma history',
                  caption: 'What brought you karma',
                  status: null,
                  urgent: false,
                  onTap: () => unawaited(_open(RoutePaths.internKarma)),
                ),
              ],
            ),
            HubGroup(
              'People',
              rows: [
                (
                  icon: LucideIcons.users,
                  tone: MuFeedTone.event,
                  title: 'Team',
                  caption: 'Who you work with',
                  status: null,
                  urgent: false,
                  onTap: () => unawaited(_open(RoutePaths.internTeam)),
                ),
                (
                  icon: LucideIcons.trophy,
                  tone: MuFeedTone.karma,
                  title: 'Leaderboard',
                  caption: 'Where interns stand by karma',
                  status: null,
                  urgent: false,
                  onTap: () => unawaited(_open(RoutePaths.internLeaderboard)),
                ),
              ],
            ),
            HubGroup(
              'Help',
              rows: [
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
          ],
        ),
      ),
    );
  }
}

/// The status and team, what an unusual status means, and the totals.
class _Standing extends StatelessWidget {
  const _Standing(this.overview, {required this.readOnly});

  final InternOverview overview;

  /// Why the intern can't add or change anything now, if they can't.
  final String? readOnly;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    // From the day they are added the backend calls an intern active, also
    // before the internship starts.
    final statusHolds =
        readOnly == null || overview.status == InternStatus.inactive;
    final status = statusHolds ? overview.status : null;
    final meaning =
        readOnly ??
        switch (status) {
          InternStatus.atRisk => 'Your Lead has flagged you as at risk.',
          InternStatus.onLeave => 'You’re on approved leave.',
          _ => null,
        };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: MuSpacing.space2,
          runSpacing: MuSpacing.space1,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (status != null) InternStatusPill(status),
            if (overview.team case final team?)
              Text(team.name, style: mu.text.bodyStrong),
          ],
        ),
        if (meaning != null) ...[
          const SizedBox(height: MuSpacing.space2),
          Text(meaning, style: mu.text.body.copyWith(color: mu.colors.ink2)),
        ],
        if (overview.addedOn case final since? when statusHolds) ...[
          const SizedBox(height: MuSpacing.space1),
          Text('Intern since ${formatMonth(since)}', style: mu.text.caption),
        ],
        const SizedBox(height: MuSpacing.space4),
        MuStatGrid(
          tiles: [
            MuStatTile(
              label: 'Intern karma',
              value: formatCount(overview.karma),
            ),
            MuStatTile(
              label: 'Tasks completed',
              value: formatCount(overview.completedTasks),
            ),
          ],
        ),
      ],
    );
  }
}

/// For someone who was given the role without being added to a team.
class _NoTeamCard extends StatelessWidget {
  const _NoTeamCard();

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    return MuSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('You’re not in an intern team yet', style: mu.text.title3),
          const SizedBox(height: MuSpacing.space1),
          Text(
            'Ask a Lead or an admin to add you. Your team, tasks and karma '
            'show up here after that.',
            style: mu.text.body.copyWith(color: mu.colors.ink2),
          ),
        ],
      ),
    );
  }
}
