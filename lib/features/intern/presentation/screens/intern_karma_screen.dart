import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/missing_item.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/reload_in_workspace.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_state.dart';
import 'package:mulearn_app/features/intern/domain/entities/karma_entry.dart';
import 'package:mulearn_app/features/intern/domain/entities/karma_source.dart';
import 'package:mulearn_app/features/intern/domain/entities/pending_karma.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_karma_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_tasks_providers.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/status_look.dart';

/// Where the intern's karma came from: how much it is, the tasks an Appraiser
/// still has to look at, and what counted so far, newest first.
class InternKarmaScreen extends ConsumerStatefulWidget {
  const InternKarmaScreen({super.key});

  @override
  ConsumerState<InternKarmaScreen> createState() => _InternKarmaScreenState();
}

class _InternKarmaScreenState extends ConsumerState<InternKarmaScreen>
    with HidesOutdated<InternKarmaScreen> {
  @override
  void initState() {
    super.initState();
    // Someone often comes here for karma that has just come in, for example
    // from a notification. What another page loaded before that, such as the
    // home its total, is without it.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!ref.read(internOverviewProvider).isLoading) {
        ref.invalidate(internOverviewProvider);
      }
      if (!ref.read(newestKarmaProvider).isLoading) {
        ref.invalidate(newestKarmaProvider);
      }
      _hideOld();
    });
  }

  /// Shows the total and the history only once they have loaded again.
  void _hideOld() {
    hideOutdated(internOverviewProvider);
    hideOutdated(internKarmaControllerProvider);
  }

  Future<void> _reload() async {
    final before = ref.read(internOverviewProvider);
    await reloadInWorkspace(ref, () {
      ref
        // It has the total.
        ..invalidate(internOverviewProvider)
        ..invalidate(newestKarmaProvider);
      return ref.read(internKarmaControllerProvider.future);
    });
    // The rows are newer than a total that hasn't come with them.
    if (mounted) hideIfReloaded(internOverviewProvider, since: before);
  }

  /// Opens a task that waits for its karma. If it doesn't any more, this page
  /// says so, too.
  Future<void> _openTask(PendingKarma pending) async {
    final task = ref.listenManual(
      internTaskControllerProvider(pending.taskId),
      (_, _) {},
    );
    await context.push<void>(RoutePaths.internTaskPath(pending.taskId));
    if (!mounted) return;
    final now = task.read();
    task.close();
    final waits = switch (now.value?.state) {
      InternTaskState.waitingForAppraisal || null => !now.isMissing,
      _ => false,
    };
    if (waits) return;
    _reload().ignore();
    _hideOld();
  }

  @override
  Widget build(BuildContext context) {
    final provider = internKarmaControllerProvider;
    final today = ref.watch(indiaTodayProvider);
    final total = watchUpToDate(internOverviewProvider).value?.karma;
    final pending = ref.watch(newestKarmaProvider).value?.pending ?? const [];
    return MuWorkspacePage(
      title: 'Karma history',
      body: watchUpToDate(provider).when(
        skipError: true,
        skipLoadingOnReload: true,
        loading: () =>
            const Center(child: MuDotsLoader(label: 'Loading your karma…')),
        error: (error, _) =>
            ErrorRetryView(error: error, onRetry: () => _reload().ignore()),
        data: (view) => MuPagedListView<KarmaEntry>(
          state: view.paged,
          grouped: true,
          onRefresh: _reload,
          onLoadMore: () => ref.read(provider.notifier).loadMore(),
          header: [
            // Not over "No karma yet".
            if (total != null && total > 0)
              Padding(
                padding: const EdgeInsets.only(bottom: MuSpacing.space3),
                child: Text(
                  '${formatCount(total)} karma from your internship',
                  style: context.mu.text.bodyStrong,
                ),
              ),
            if (pending.isNotEmpty) ...[
              const MuSectionEyebrow('Waiting for appraisal'),
              _Pending(pending, today: today, onOpen: _openTask),
              const MuSectionEyebrow('So far'),
            ],
          ],
          empty: const MuStateDisplay(
            variant: MuStateVariant.noResults,
            size: MuStateSize.sm,
            title: 'No karma yet',
            description:
                'You earn it when an Appraiser approves one of your '
                'tasks, and when a monthly review is approved.',
          ),
          itemBuilder: (context, entry, i) => _EntryRow(
            entry,
            today: today,
            divider: i < view.paged.items.length - 1,
          ),
        ),
      ),
    );
  }
}

/// The tasks whose karma isn't decided yet, and about how much each brings.
class _Pending extends StatelessWidget {
  const _Pending(this.tasks, {required this.today, required this.onOpen});

  final List<PendingKarma> tasks;
  final DateTime today;
  final Future<void> Function(PendingKarma task) onOpen;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      MuFeedGroup(
        children: [
          for (final (i, task) in tasks.indexed)
            MuFeedRow(
              leading: MuFeedIcon(waitingLook.icon, tone: waitingLook.tone),
              subject: task.title,
              time: switch (task.submittedAt) {
                final at? => 'Submitted ${formatDate(indiaDay(at))}',
                null => null,
              },
              trailing: switch (task.karma) {
                final karma? => MuFeedAmount('~${formatCount(karma)}'),
                null => null,
              },
              trailingLabel: switch (task.karma) {
                final karma? => 'about ${countOf(karma, 'karma', 'karma')}',
                null => null,
              },
              divider: i < tasks.length - 1,
              onTap: () => unawaited(onOpen(task)),
            ),
        ],
      ),
      const SizedBox(height: MuSpacing.space2),
      Text(
        'About how much each task brings if the Appraiser agrees.',
        style: context.mu.text.caption,
      ),
    ],
  );
}

class _EntryRow extends StatelessWidget {
  const _EntryRow(this.entry, {required this.today, required this.divider});

  final KarmaEntry entry;
  final DateTime today;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final KarmaEntry(:karma, :source) = entry;
    return MuFeedRow(
      leading: MuFeedIcon(switch (source) {
        KarmaSource.task => LucideIcons.listChecks,
        KarmaSource.timesheet => LucideIcons.clipboardCheck,
        KarmaSource.monthlyReview => LucideIcons.lineChart,
        null => LucideIcons.zap,
      }, tone: karma > 0 ? MuFeedTone.karma : MuFeedTone.neutral),
      subject: entry.title,
      time: [
        // For the others it is always the same.
        if (source == KarmaSource.task) ?entry.hashtag,
        if (entry.at case final at?) formatDayNear(indiaDay(at), today),
      ].join(' · '),
      trailing: karma > 0
          ? MuFeedAmount('+${formatCount(karma)}')
          : Text(formatCount(karma), style: context.mu.text.caption),
      trailingLabel: countOf(karma, 'karma', 'karma'),
      divider: divider,
    );
  }
}
