import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/features/team/domain/entities/push_stats.dart';
import 'package:mulearn_app/features/team/presentation/providers/push_stats_provider.dart';
import 'package:mulearn_app/features/team/presentation/push_stats_labels.dart';

/// The periods Delivery can show, in days.
const List<int> kPushStatsPeriods = [7, 14, 30];

/// Push campaigns' Delivery view: how many people and phones pushes can
/// reach now, then for the chosen period how many pushes of each kind were
/// sent and opened, why the rest weren't, and how each copy version of a
/// reminder did. The backend gives totals per
/// period, not per day. Updates on pull-to-refresh; nothing polls.
class DeliveryStatsView extends ConsumerWidget {
  const DeliveryStatsView({
    required this.days,
    required this.onDaysChanged,
    super.key,
  });

  /// One of [kPushStatsPeriods].
  final int days;
  final ValueChanged<int> onDaysChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = pushStatsProvider(days);
    final async = ref.watch(provider);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            MuSpacing.space5,
            MuSpacing.space2,
            MuSpacing.space5,
            MuSpacing.space2,
          ),
          child: MuSegmented<int>(
            values: kPushStatsPeriods,
            selected: days,
            label: (d) => '$d days',
            onChanged: onDaysChanged,
          ),
        ),
        Expanded(
          child: async.when(
            skipError: true,
            loading: () => const Center(child: MuDotsLoader()),
            error: (error, _) => ErrorRetryView(
              error: error,
              onRetry: () => ref.invalidate(provider),
            ),
            data: (stats) => MuRefresh(
              onRefresh: () => ref.refresh(provider.future),
              child: _Stats(stats),
            ),
          ),
        ),
      ],
    );
  }
}

class _Stats extends StatelessWidget {
  const _Stats(this.stats);

  final PushStats stats;

  @override
  Widget build(BuildContext context) {
    final lines = stats.groupedLines();
    final versions = stats.sortedVersions();
    return ListView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: muListPadding,
      children: [
        MuStatGrid(
          tiles: [
            MuStatTile(
              label: 'Reachable people',
              value: formatCount(stats.users),
            ),
            MuStatTile(
              label: 'Active phones',
              value: formatCount(stats.devices),
            ),
          ],
        ),
        MuSectionEyebrow('Sent in the last ${stats.days} days'),
        if (lines.isEmpty)
          MuEmptyLine('No pushes in the last ${stats.days} days.')
        else
          MuBarList(
            items: [
              for (final l in lines)
                (
                  label: pushKindLabel(l),
                  value: l.sent,
                  icon: null,
                  note: pushLineNote(l),
                ),
            ],
          ),
        if (versions.isNotEmpty) ...[
          const MuSectionEyebrow('Copy versions'),
          MuBarList(
            items: [
              for (final v in versions)
                (
                  label: pushVersionLabel(v),
                  value: v.sent,
                  icon: null,
                  note: pushVersionNote(v),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
