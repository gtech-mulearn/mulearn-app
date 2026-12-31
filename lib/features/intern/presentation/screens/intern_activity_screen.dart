import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/merged_pages.dart';
import 'package:mulearn_app/core/session/reload_in_workspace.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/filter_chips.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/core/widgets/opens_rows.dart';
import 'package:mulearn_app/features/intern/domain/entities/activity_kind.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_activity.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_activity_providers.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/activity_row.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/hides_changed.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/opens_activity.dart';

/// What the intern logged, sent and submitted, newest first, with a chip for
/// each kind. A row opens the timesheet, review or task it is about.
class InternActivityScreen extends ConsumerStatefulWidget {
  const InternActivityScreen({super.key});

  @override
  ConsumerState<InternActivityScreen> createState() =>
      _InternActivityScreenState();
}

class _InternActivityScreenState extends ConsumerState<InternActivityScreen>
    with
        HidesOutdated<InternActivityScreen>,
        HidesChanged<InternActivityScreen>,
        OpensRows<InternActivityScreen>,
        OpensActivity<InternActivityScreen> {
  /// Null is everything.
  ActivityKind? _kind;

  @override
  List<Shown> get changing => [internActivityControllerProvider(_kind)];

  void _show(ActivityKind? kind) {
    setState(() => _kind = kind);
    hideChanged();
  }

  @override
  Widget build(BuildContext context) {
    final provider = internActivityControllerProvider(_kind);
    final activity = watchUpToDate(provider);
    final today = ref.watch(indiaTodayProvider);
    Future<void> reload() =>
        reloadInWorkspace(ref, () => ref.read(provider.notifier).reload());
    return MuWorkspacePage(
      title: 'Activity',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FilterChips<ActivityKind>(
            values: ActivityKind.values,
            labelOf: _labelOf,
            selected: _kind,
            onSelected: _show,
          ),
          Expanded(
            child: activity.when(
              skipError: true,
              skipLoadingOnReload: true,
              loading: () => const Center(
                child: MuDotsLoader(label: 'Loading your activity…'),
              ),
              error: (error, _) => ErrorRetryView(
                error: error,
                onRetry: () => reload().ignore(),
              ),
              data: (merged) {
                final rows = merged.rows.heldUpBy(activity);
                return MuPagedListView<InternActivity>(
                  // Another list starts at its top.
                  key: ValueKey(_kind),
                  state: rows,
                  grouped: true,
                  onRefresh: reload,
                  onLoadMore: () => ref.read(provider.notifier).loadMore(),
                  empty: _Nothing(_kind),
                  itemBuilder: (context, activity, i) => ActivityRow(
                    activity,
                    today: today,
                    divider: i < rows.items.length - 1,
                    onTap: () =>
                        unawaited(openActivity(activity, list: () => provider)),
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

String _labelOf(ActivityKind kind) => switch (kind) {
  ActivityKind.timesheet => 'Timesheets',
  ActivityKind.review => 'Reviews',
  ActivityKind.task => 'Tasks',
};

/// The list when there is nothing of its [kind].
class _Nothing extends StatelessWidget {
  const _Nothing(this.kind);

  final ActivityKind? kind;

  @override
  Widget build(BuildContext context) {
    final (title, what) = switch (kind) {
      null => (
        'Nothing here yet',
        'The days you log, the reviews you send and the tasks you submit',
      ),
      ActivityKind.timesheet => ('No timesheets yet', 'The days you log'),
      ActivityKind.review => ('No reviews yet', 'The reviews you send'),
      ActivityKind.task => ('No submitted tasks yet', 'The tasks you submit'),
    };
    return MuStateDisplay(
      variant: MuStateVariant.noResults,
      size: MuStateSize.sm,
      title: title,
      description: '$what show up here.',
    );
  }
}
