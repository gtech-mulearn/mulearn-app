import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/error_log/domain/entities/error_log_entry.dart';
import 'package:mulearn_app/features/error_log/presentation/providers/error_log_providers.dart';
import 'package:mulearn_app/features/error_log/presentation/widgets/error_log_entry_sheet.dart';
import 'package:mulearn_app/features/error_log/presentation/widgets/error_log_row.dart';

/// "0.42%" of all members; "<0.01%" for a sliver.
String formatShare(double percent) {
  if (percent <= 0) return '0%';
  if (percent < 0.01) return '<0.01%';
  if (percent < 1) return '${percent.toStringAsFixed(2)}%';
  if (percent < 10) return '${percent.toStringAsFixed(1)}%';
  return '${percent.round()}%';
}

/// Admin workspace: Error log. Recent backend errors, the most recent
/// first, under a small summary; each opens with everything the log says
/// about it. Read-only: nothing here clears, patches or downloads the log.
class ErrorLogScreen extends ConsumerStatefulWidget {
  const ErrorLogScreen({super.key});

  @override
  ConsumerState<ErrorLogScreen> createState() => _ErrorLogScreenState();
}

class _ErrorLogScreenState extends ConsumerState<ErrorLogScreen> {
  /// Rows built at first and added by each "Show more". The whole log is
  /// already on the phone (mulearnbackend#3516); this keeps the list short.
  static const _step = 50;

  int _shown = _step;

  Future<void> _refresh() {
    ref.invalidate(errorLogSummaryProvider);
    return ref.refresh(errorLogEntriesProvider.future);
  }

  void _retry() {
    ref
      ..invalidate(errorLogEntriesProvider)
      ..invalidate(errorLogSummaryProvider);
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(errorLogEntriesProvider);
    return MuWorkspacePage(
      title: 'Error log',
      body: async.when(
        skipError: true,
        skipLoadingOnReload: true,
        loading: () =>
            const Center(child: MuDotsLoader(label: 'Loading the error log…')),
        error: (e, _) => ErrorRetryView(error: e, onRetry: _retry),
        data: (entries) =>
            MuRefresh(onRefresh: _refresh, child: _body(context, entries)),
      ),
    );
  }

  Widget _body(BuildContext context, List<ErrorLogEntry> entries) {
    final mu = context.mu;
    final now = ref.watch(clockProvider)().toLocal();
    final shown = math.min(_shown, entries.length);
    return CustomScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        SliverPadding(
          padding: muListPadding,
          sliver: SliverMainAxisGroup(
            slivers: [
              SliverToBoxAdapter(
                child: _Summary(entries: entries, now: now),
              ),
              const SliverToBoxAdapter(
                child: MuSectionEyebrow('Most recent first'),
              ),
              if (entries.isEmpty)
                const SliverToBoxAdapter(
                  child: MuStateDisplay(
                    variant: MuStateVariant.noResults,
                    size: MuStateSize.sm,
                    title: 'No errors logged',
                    description: "The backend's error log is empty.",
                  ),
                )
              else
                SliverList.builder(
                  itemCount: shown,
                  itemBuilder: (context, i) => MuFeedGroupSlice(
                    first: i == 0,
                    last: i == shown - 1,
                    child: ErrorLogRow(
                      entry: entries[i],
                      now: now,
                      divider: i < shown - 1,
                      onOpen: () => unawaited(
                        ErrorLogEntrySheet.show(context, entries[i]),
                      ),
                    ),
                  ),
                ),
              if (entries.isNotEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(top: MuSpacing.space4),
                    child: Column(
                      children: [
                        Text(
                          shown < entries.length
                              ? 'Showing ${formatCount(shown)} of '
                                    '${countOf(entries.length, 'error')}'
                              : 'All ${countOf(entries.length, 'error')}',
                          style: mu.text.caption,
                          textAlign: TextAlign.center,
                        ),
                        if (shown < entries.length) ...[
                          const SizedBox(height: MuSpacing.space3),
                          MuButton(
                            label: 'Show more',
                            variant: MuButtonVariant.outline,
                            onPressed: () =>
                                setState(() => _shown = shown + _step),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The log at a glance: when the last error happened, how many in the
/// past day, how many different ones, and the share of members affected
/// (once the backend's figures arrive; left out if they fail).
class _Summary extends ConsumerWidget {
  const _Summary({required this.entries, required this.now});

  final List<ErrorLogEntry> entries;

  /// The time now, local.
  final DateTime now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final affected = ref.watch(errorLogSummaryProvider).value?.affectedPercent;
    final last = entries.isEmpty ? null : entries.first.lastSeen;
    final dayAgo = now.toUtc().subtract(const Duration(hours: 24));
    var lastDay = 0;
    for (final e in entries) {
      for (final t in e.occurrences) {
        if (t.isBefore(dayAgo)) break;
        lastDay++;
      }
    }
    return MuStatGrid(
      tiles: [
        MuStatTile(
          label: 'Last error',
          value: last == null ? 'None' : formatAgo(last.toLocal(), now),
        ),
        MuStatTile(label: 'Last 24 hours', value: formatCount(lastDay)),
        MuStatTile(
          label: 'Different errors',
          value: formatCount(entries.length),
        ),
        if (affected != null)
          MuStatTile(label: 'Members affected', value: formatShare(affected)),
      ],
    );
  }
}
