import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link_stats.dart';
import 'package:mulearn_app/features/short_links/presentation/providers/short_links_providers.dart';
import 'package:mulearn_app/features/short_links/presentation/widgets/copy_short_link.dart';
import 'package:mulearn_app/features/short_links/presentation/widgets/short_link_form_sheet.dart';

/// One short link: where it goes, Copy and Edit (delete is in Edit), and
/// its clicks: totals, the last seven days, and where they came from.
class ShortLinkScreen extends ConsumerWidget {
  const ShortLinkScreen({required this.linkId, super.key});

  final String linkId;

  Future<void> _edit(BuildContext context, ShortLink link) async {
    final result = await ShortLinkFormSheet.show(
      context,
      link: link,
      // The form was swiped away before the delete was done.
      onDeleted: () => _closeDeleted(context),
    );
    if (result == null || !context.mounted) return;
    switch (result.outcome) {
      case ShortLinkFormOutcome.deleted:
        _closeDeleted(context);
      case ShortLinkFormOutcome.saved:
        MuToast.show(
          context,
          message: 'Changes saved',
          type: MuToastType.success,
        );
      case ShortLinkFormOutcome.created:
        break;
    }
  }

  /// The link is gone, so its page closes.
  static void _closeDeleted(BuildContext context) {
    if (!context.mounted) return;
    MuToast.show(
      context,
      message: 'Short link deleted',
      type: MuToastType.success,
    );
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(RoutePaths.adminShortLinks);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = shortLinkStatsProvider(linkId);
    final async = ref.watch(provider);
    final stats = async.value;
    // A change from Edit goes on if its form is swiped away, and a delete
    // then closes this page. Edit waits for it, so that close can't take a
    // form opened meanwhile instead.
    final changing = ref.watch(shortLinkActionsProvider).isLoading;
    return MuWorkspacePage(
      title: 'Short link',
      body: async.when(
        skipError: true,
        skipLoadingOnReload: true,
        loading: () =>
            const Center(child: MuDotsLoader(label: 'Loading clicks…')),
        error: (e, _) => e is ApiException && e.kind == ApiErrorKind.notFound
            ? const SingleChildScrollView(
                child: MuStateDisplay(
                  variant: MuStateVariant.notFound,
                  title: 'Link not found',
                  description: 'It may have been deleted.',
                ),
              )
            : ErrorRetryView(error: e, onRetry: () => ref.invalidate(provider)),
        data: (s) => MuRefresh(
          onRefresh: () => ref.refresh(provider.future),
          child: _StatsBody(stats: s, now: ref.watch(clockProvider)()),
        ),
      ),
      bottom: stats == null
          ? null
          : Row(
              children: [
                Expanded(
                  child: MuButton(
                    label: 'Edit',
                    icon: LucideIcons.pencil,
                    variant: MuButtonVariant.outline,
                    loading: changing,
                    onPressed: () => unawaited(_edit(context, stats.link)),
                  ),
                ),
                const SizedBox(width: MuSpacing.space3),
                Expanded(
                  child: MuButton(
                    label: 'Copy link',
                    icon: LucideIcons.copy,
                    onPressed: () =>
                        unawaited(copyShortLink(context, stats.link.code)),
                  ),
                ),
              ],
            ),
    );
  }
}

class _StatsBody extends StatelessWidget {
  const _StatsBody({required this.stats, required this.now});

  final ShortLinkStats stats;
  final DateTime now;

  /// Bars shown per breakdown; the rest are summed as "Others".
  static const _topBars = 5;

  /// "38%" of [total]; "<1%" for a sliver.
  static String? _share(int n, int total) {
    if (total <= 0) return null;
    final percent = n * 100 / total;
    return percent > 0 && percent < 1 ? '<1%' : '${percent.round()}%';
  }

  /// The top [_topBars] of [tallies] and the rest as "Others"; a click the
  /// backend couldn't place reads as [unknown].
  List<MuBarItem> _bars(
    List<ShortLinkTally> tallies, {
    String unknown = 'Unknown',
  }) {
    final total = stats.totalClicks;
    final others = tallies.skip(_topBars).fold(0, (n, t) => n + t.clicks);
    return [
      for (final t in tallies.take(_topBars))
        (
          label: t.name ?? unknown,
          value: t.clicks,
          icon: null,
          note: _share(t.clicks, total),
        ),
      if (others > 0)
        (
          label: 'Others',
          value: others,
          icon: null,
          note: _share(others, total),
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final link = stats.link;
    final local = now.toLocal();
    final today = DateTime(local.year, local.month, local.day);
    final week = stats.clicksByDay(now);
    final lastWeek = week.fold(0, (n, d) => n + d.clicks);
    final lastMonth = stats.clicksSince(
      DateTime(today.year, today.month, today.day - 29),
    );
    final last = stats.lastClick;
    final people = [
      if (link.createdBy != null) 'Created by ${link.createdBy}',
      if (link.updatedBy != null && link.updatedBy != link.createdBy)
        'last changed by ${link.updatedBy}',
    ].join(' · ');
    // A click with no referrer was typed, scanned or opened from an app.
    final breakdowns = [
      ('Sources', stats.sources, 'Direct or unknown'),
      ('Countries', stats.countries, 'Unknown'),
      ('Regions', stats.regions, 'Unknown'),
      ('Cities', stats.cities, 'Unknown'),
      ('Devices', stats.devices, 'Unknown'),
      ('Platforms', stats.platforms, 'Unknown'),
      ('Browsers', stats.browsers, 'Unknown'),
    ];

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: muListPadding,
      children: [
        Semantics(
          header: true,
          child: Text(
            link.title.isEmpty ? 'Untitled link' : link.title,
            style: mu.text.title2,
          ),
        ),
        const SizedBox(height: MuSpacing.space2),
        Text(link.label, style: mu.text.code.copyWith(color: c.cobaltText)),
        const SizedBox(height: MuSpacing.space1),
        Text(
          'Opens ${link.longUrl}',
          style: mu.text.body.copyWith(color: c.ink2),
        ),
        if (people.isNotEmpty) ...[
          const SizedBox(height: MuSpacing.space2),
          Text(people, style: mu.text.caption),
        ],
        const MuSectionEyebrow('Clicks', top: MuSpacing.space6),
        MuStatGrid(
          tiles: [
            MuStatTile(
              label: 'All time',
              value: formatCount(stats.totalClicks),
            ),
            MuStatTile(label: 'Last 7 days', value: formatCount(lastWeek)),
            MuStatTile(label: 'Last 30 days', value: formatCount(lastMonth)),
            MuStatTile(
              label: 'Last click',
              value: last == null
                  ? 'None yet'
                  : formatAgo(last.toLocal(), local),
            ),
          ],
        ),
        if (stats.totalClicks == 0) ...[
          const SizedBox(height: MuSpacing.space4),
          const MuEmptyLine(
            'No clicks yet. Copy the link and share it to start counting.',
          ),
        ] else ...[
          const MuSectionEyebrow('Last 7 days'),
          if (lastWeek == 0)
            const MuEmptyLine('No clicks in the last 7 days.')
          else
            MuBarList(
              items: [
                for (final d in week)
                  (
                    label: formatDayHeading(d.day, today),
                    value: d.clicks,
                    icon: null,
                    note: null,
                  ),
              ],
            ),
          for (final (label, tallies, unknown) in breakdowns)
            if (tallies.isNotEmpty) ...[
              MuSectionEyebrow(label),
              MuBarList(items: _bars(tallies, unknown: unknown)),
            ],
        ],
      ],
    );
  }
}
