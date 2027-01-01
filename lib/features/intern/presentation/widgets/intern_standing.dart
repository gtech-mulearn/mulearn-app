import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/showing_retry.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_overview.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_status.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_leaderboard_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/why_read_only.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_status_pill.dart';

/// Where the intern stands, on top of the workspace's home: their status and
/// team, why they can only read if that is so, and their totals.
class InternStanding extends ConsumerWidget {
  const InternStanding({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Semantics(
    container: true,
    // In a list, the texts would be read as one otherwise, before the status.
    explicitChildNodes: true,
    child: ref
        .watch(internOverviewProvider)
        .showingRetry
        .when(
          skipError: true,
          skipLoadingOnReload: true,
          loading: () =>
              const SizedBox(height: 96, child: Center(child: MuDotsLoader())),
          error: (error, _) =>
              MuRetryLine(ApiException.messageFor(error), onRetry: onRetry),
          data: (overview) => overview == null
              ? const _NoTeam()
              : _Standing(overview, readOnly: ref.watch(whyReadOnlyProvider)),
        ),
  );
}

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
          InternStatus.atRisk => 'You’ve been flagged as at risk.',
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
            const _RankTile(),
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

/// The intern's place among all interns: a dash while it isn't known, and
/// for someone who has none.
class _RankTile extends ConsumerWidget {
  const _RankTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rank = ref.watch(internRankProvider).value?.rank;
    return MuStatTile(
      label: 'Rank',
      value: rank == null ? '–' : '#${formatCount(rank)}',
    );
  }
}

/// For someone who was given the role without being added to a team.
class _NoTeam extends StatelessWidget {
  const _NoTeam();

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
