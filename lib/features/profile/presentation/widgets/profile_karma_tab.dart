import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/profile/domain/entities/karma_distribution_entry.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_log_entry.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_profile.dart';
import 'package:mulearn_app/features/profile/presentation/providers/badges_controller.dart';
import 'package:mulearn_app/features/profile/presentation/providers/public_profile_controller.dart';
import 'package:mulearn_app/features/profile/presentation/providers/user_log_controller.dart';

/// The profile's Karma section: a year of activity, where the karma comes
/// from, the tasks completed, and the ledger. Pass [publicMuid] for someone
/// else's profile.
class ProfileKarmaTab extends ConsumerWidget {
  const ProfileKarmaTab({required this.profile, this.publicMuid, super.key});

  final UserProfile profile;
  final String? publicMuid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logState = publicMuid == null
        ? ref.watch(userLogProvider)
        : ref.watch(publicUserLogProvider(publicMuid!));
    final badges =
        ref
            .watch(badgesProvider(publicMuid ?? profile.muid))
            .value
            ?.completedTasks ??
        const <String>[];
    final hasKarma = profile.karmaDistribution.any((e) => e.karma > 0);

    // A plain column: it lives inside the profile's single scroll.
    return Padding(
      padding: EdgeInsets.fromLTRB(
        MuSpacing.space5,
        MuSpacing.space2,
        MuSpacing.space5,
        MuNavCapsule.clearanceOf(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Card(
            title: 'Activity',
            child: logState.when(
              loading: () => const _HeatmapSkeleton(),
              error: (e, _) =>
                  Text(ApiException.messageFor(e), style: context.mu.text.body),
              data: (entries) => _Heatmap(entries: entries),
            ),
          ),
          if (hasKarma)
            _Card(
              title: 'Where it comes from',
              child: _Distribution(entries: profile.karmaDistribution),
            ),
          if (badges.isNotEmpty)
            _Card(
              title: 'Badges',
              trailing: '${badges.length}',
              child: _Badges(names: badges),
            ),
          _Card(
            title: 'Karma history',
            child: logState.when(
              loading: () => const _LedgerSkeleton(),
              error: (_, _) => const SizedBox.shrink(),
              data: (entries) => entries.isEmpty
                  ? Text(
                      hasKarma
                          // The backend keeps that in a list of its own.
                          ? 'Karma from an internship isn’t listed here.'
                          : 'No karma yet. Finish a task to earn some.',
                      style: context.mu.text.body,
                    )
                  : _Ledger(entries: entries),
            ),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.title, required this.child, this.trailing});

  final String title;
  final String? trailing;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    return Padding(
      padding: const EdgeInsets.only(bottom: MuSpacing.space4),
      child: Container(
        padding: const EdgeInsets.all(MuSpacing.space5),
        decoration: BoxDecoration(
          color: mu.colors.surface,
          borderRadius: BorderRadius.circular(MuRadii.card),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(title, style: mu.text.title3),
                  ),
                ),
                if (trailing != null) Text(trailing!, style: mu.text.caption),
              ],
            ),
            const SizedBox(height: MuSpacing.space3),
            child,
          ],
        ),
      ),
    );
  }
}

/// Karma as a day grid (one column per week, Monday on top), shaded by the
/// day's karma relative to the busiest day shown.
///
/// By default it shows recent weeks: as many whole weeks as fit the card's
/// width, ending this week, so the grid fills the card edge to edge with no
/// horizontal scroll. When the log reaches back past this year, year
/// chips let anyone look at a whole past year, so a quiet year doesn't hide
/// the active ones before it: Recent, the latest years that fit the card on
/// one line, then Older, which opens a list of the rest.
class _Heatmap extends StatefulWidget {
  const _Heatmap({required this.entries});

  final List<UserLogEntry> entries;

  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  static const _gap = 3.0;
  static const _targetCell = 12.0;
  static const _labelH = 14.0;

  /// As many whole weeks as fit [width] (4 to 53), and the cell size that
  /// fills it edge to edge.
  static (int, double) _fit(double width) {
    final weeks = ((width + _gap) / (_targetCell + _gap)).floor().clamp(4, 53);
    return (weeks, (width - (weeks - 1) * _gap) / weeks);
  }

  @override
  State<_Heatmap> createState() => _HeatmapState();
}

class _HeatmapState extends State<_Heatmap> {
  /// The whole year shown, or null for the recent weeks.
  int? _year;

  late Map<DateTime, num> _totals = _dayTotals(widget.entries);

  @override
  void didUpdateWidget(_Heatmap old) {
    super.didUpdateWidget(old);
    if (!identical(old.entries, widget.entries)) {
      _totals = _dayTotals(widget.entries);
    }
  }

  /// Karma per local calendar day.
  static Map<DateTime, num> _dayTotals(List<UserLogEntry> entries) {
    final totals = <DateTime, num>{};
    for (final e in entries) {
      final d = DateTime.tryParse(e.createdDate)?.toLocal();
      if (d == null) continue;
      final day = DateTime(d.year, d.month, d.day);
      totals.update(day, (v) => v + e.karma, ifAbsent: () => e.karma);
    }
    return totals;
  }

  /// The Monday of [day]'s week, at midnight. Built from the date rather
  /// than by subtracting a Duration, which lands an hour off midnight (on
  /// the wrong day) across a daylight-saving change.
  static DateTime _mondayOf(DateTime day) =>
      DateTime(day.year, day.month, day.day - (day.weekday - 1));

  /// Whole calendar days from [from] to [to], whatever the time zone does
  /// in between (local time can make a day 23 or 25 hours).
  static int _daysBetween(DateTime from, DateTime to) => DateTime.utc(
    to.year,
    to.month,
    to.day,
  ).difference(DateTime.utc(from.year, from.month, from.day)).inDays;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Years with karma, newest first. The chips only show when one of them
    // is before this year: otherwise the recent weeks already cover it all.
    // A year after this one (a phone clock behind the server's at New Year)
    // has no days to show yet, so it gets no chip.
    final years = {
      for (final e in _totals.entries)
        if (e.value > 0 && e.key.year <= today.year) e.key.year,
    }.toList()..sort((a, b) => b.compareTo(a));
    final showYears = years.any((y) => y < today.year);
    final year = showYears && years.contains(_year) ? _year : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showYears) ...[
          _YearChips(
            years: years,
            selected: year,
            onSelect: (y) => setState(() => _year = y),
          ),
          const SizedBox(height: MuSpacing.space3),
        ],
        if (year == null)
          LayoutBuilder(
            builder: (context, box) {
              final width = box.maxWidth;
              final (weeks, cell) = _Heatmap._fit(width);
              final monday = _mondayOf(today);
              final first = DateTime(
                monday.year,
                monday.month,
                monday.day - (weeks - 1) * 7,
              );
              final monthsShown = (weeks * 7 / 30.4).round();
              return _grid(
                context,
                first: first,
                weeks: weeks,
                cell: cell,
                shows: (day) => !day.isAfter(today),
                caption: 'karma in the last $monthsShown months',
              );
            },
          )
        else
          _yearGrid(context, year, today),
        const SizedBox(height: MuSpacing.space3),
        _legend(mu),
      ],
    );
  }

  /// All of [year], Jan 1 to Dec 31 (to today for this year), at the usual
  /// cell size, scrolling sideways.
  Widget _yearGrid(BuildContext context, int year, DateTime today) {
    final start = DateTime(year);
    final dec31 = DateTime(year, 12, 31);
    final end = dec31.isAfter(today) ? today : dec31;
    final first = _mondayOf(start);
    final weeks = _daysBetween(first, _mondayOf(end)) ~/ 7 + 1;
    return SingleChildScrollView(
      key: ValueKey(year),
      scrollDirection: Axis.horizontal,
      child: _grid(
        context,
        first: first,
        weeks: weeks,
        cell: _Heatmap._targetCell,
        shows: (day) => day.year == year && !day.isAfter(end),
        caption: 'karma in $year',
      ),
    );
  }

  /// The total for the days that [shows] keeps, then [weeks] columns of
  /// days from the Monday [first], with month labels over them.
  Widget _grid(
    BuildContext context, {
    required DateTime first,
    required int weeks,
    required double cell,
    required bool Function(DateTime day) shows,
    required String caption,
  }) {
    const gap = _Heatmap._gap;
    final mu = context.mu;
    final c = mu.colors;
    final scale = _scale(c);
    final width = weeks * cell + (weeks - 1) * gap;
    final columns = [
      for (var w = 0; w < weeks; w++)
        [
          // Built from the date, not by adding days, so a daylight-saving
          // change can't shift a day off midnight.
          for (var d = 0; d < 7; d++)
            DateTime(first.year, first.month, first.day + w * 7 + d),
        ],
    ];
    final last = columns.last.last;
    final inRange = _totals.entries.where(
      (e) => !e.key.isBefore(first) && !e.key.isAfter(last) && shows(e.key),
    );
    final busiest = inRange.fold<num>(0, (a, e) => e.value > a ? e.value : a);
    final total = inRange.fold<num>(0, (a, e) => a + e.value);
    int bucket(num v) =>
        (v <= 0 || busiest <= 0) ? 0 : ((v / busiest) * 4).ceil().clamp(1, 4);

    // Month labels sit over the first week that starts in that month,
    // counting only the days shown (a year's first week can start in
    // December); a label is skipped when it would collide with the
    // previous one.
    int? monthOf(List<DateTime> week) {
      for (final day in week) {
        if (shows(day)) return day.month;
      }
      return null;
    }

    final labels = <Widget>[];
    var lastEnd = -100.0;
    int? previous;
    for (var i = 0; i < columns.length; i++) {
      final m = monthOf(columns[i]);
      if (m == null || m == previous) continue;
      previous = m;
      final x = i * (cell + gap);
      if (x < lastEnd + 4 || x > width - 22) continue;
      labels.add(
        Positioned(
          left: x,
          top: 0,
          child: Text(
            _Heatmap._months[m - 1],
            style: mu.text.caption.copyWith(fontSize: 10),
          ),
        ),
      );
      lastEnd = x + 24;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: muGrouped(total.round()),
                style: mu.text.numeral.copyWith(
                  fontSize: 22,
                  color: c.voltText,
                ),
              ),
              TextSpan(
                text: '  $caption',
                style: mu.text.label.copyWith(color: c.ink2),
              ),
            ],
          ),
        ),
        const SizedBox(height: MuSpacing.space3),
        ExcludeSemantics(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: _Heatmap._labelH,
                width: width,
                child: Stack(clipBehavior: Clip.none, children: labels),
              ),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var w = 0; w < columns.length; w++)
                    Padding(
                      padding: EdgeInsets.only(
                        right: w == columns.length - 1 ? 0 : gap,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (var d = 0; d < 7; d++)
                            Padding(
                              padding: EdgeInsets.only(
                                bottom: d == 6 ? 0 : gap,
                              ),
                              child: Container(
                                width: cell,
                                height: cell,
                                decoration: BoxDecoration(
                                  color: shows(columns[w][d])
                                      ? scale[bucket(
                                          _totals[columns[w][d]] ?? 0,
                                        )]
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(cell / 4),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// No karma, then four steps up to the busiest day.
  static List<Color> _scale(MuPalette c) => [
    c.surfaceSunk,
    for (final t in const [0.3, 0.55, 0.8, 1.0])
      Color.lerp(c.surfaceSunk, c.cobalt, t)!,
  ];

  Widget _legend(MuTheme mu) => Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      Text('Less', style: mu.text.caption),
      const SizedBox(width: 6),
      for (final color in _scale(mu.colors))
        Container(
          width: 11,
          height: 11,
          margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
      const SizedBox(width: 6),
      Text('More', style: mu.text.caption),
    ],
  );
}

/// The Activity card while the log loads: the total, the day grid and its
/// legend as skeleton blocks, as tall as the heatmap that replaces them.
/// The ledger while the log loads: three rows sketched at a row's real
/// height (the zap disc, the task and when, the amount), so the card
/// holds its shape.
class _LedgerSkeleton extends StatelessWidget {
  const _LedgerSkeleton();

  /// How much of its line each row's task name takes.
  static const _names = [0.7, 0.5, 0.6];

  /// A line of [type]: its size times its line height.
  static double _line(MuTypeSpec type) => type.size * type.height;

  @override
  Widget build(BuildContext context) {
    final c = context.mu.colors;
    return Column(
      children: [
        for (var i = 0; i < _names.length; i++) ...[
          if (i > 0) Divider(color: c.line, height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: MuSpacing.space3),
            child: Row(
              children: [
                const MuSkeletonBox(
                  width: 36,
                  height: 36,
                  radius: MuRadii.round,
                ),
                const SizedBox(width: MuSpacing.space3),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: _line(MuTypeTokens.bodyStrong),
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: FractionallySizedBox(
                            widthFactor: _names[i],
                            child: const MuSkeletonBox(height: 12),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: _line(MuTypeTokens.caption),
                        child: const Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: MuSkeletonBox(width: 56, height: 10),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: MuSpacing.space2),
                const MuSkeletonBox(width: 40, height: 12),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _HeatmapSkeleton extends StatelessWidget {
  const _HeatmapSkeleton();

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final (_, cell) = _Heatmap._fit(box.maxWidth);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const MuSkeletonBox(width: 200, height: 22),
          // The month labels' row stays blank.
          const SizedBox(height: MuSpacing.space3 + _Heatmap._labelH + 4),
          MuSkeletonBox(height: 7 * cell + 6 * _Heatmap._gap),
          const SizedBox(height: MuSpacing.space3),
          const Align(
            alignment: AlignmentDirectional.centerEnd,
            child: MuSkeletonBox(width: 140),
          ),
        ],
      );
    },
  );
}

/// Where the karma comes from, as bars scaled to the largest. Every event has
/// a row of its own, so a long list starts with its largest rows.
class _Distribution extends StatefulWidget {
  const _Distribution({required this.entries});

  final List<KarmaDistributionEntry> entries;

  @override
  State<_Distribution> createState() => _DistributionState();
}

class _DistributionState extends State<_Distribution> {
  static const _atFirst = 8;

  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final rows = widget.entries.where((e) => e.karma > 0).toList()
      ..sort((a, b) => b.karma.compareTo(a.karma));
    final max = rows.first.karma;
    return Column(
      children: [
        for (final e in _all ? rows : rows.take(_atFirst))
          Padding(
            padding: const EdgeInsets.only(bottom: MuSpacing.space3),
            child: Semantics(
              label: '${e.source}, ${muGrouped(e.karma.round())} karma',
              excludeSemantics: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(e.source, style: mu.text.label)),
                      Text(
                        muGrouped(e.karma.round()),
                        style: mu.text.code.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(MuRadii.round),
                    child: SizedBox(
                      height: 8,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          ColoredBox(color: c.surfaceSunk),
                          FractionallySizedBox(
                            // Grow from the start edge (the default centres the bar).
                            alignment: AlignmentDirectional.centerStart,
                            widthFactor: (e.karma / max).clamp(0.02, 1.0),
                            child: ColoredBox(color: c.cobalt),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (!_all && rows.length > _atFirst)
          MuButton(
            label: 'Show all ${rows.length}',
            variant: MuButtonVariant.ghost,
            onPressed: () => setState(() => _all = true),
          ),
      ],
    );
  }
}

/// Completed tasks as success pills; the first dozen, then a count.
class _Badges extends StatelessWidget {
  const _Badges({required this.names});

  final List<String> names;

  @override
  Widget build(BuildContext context) {
    const shown = 12;
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final n in names.take(shown))
          MuPill(n, tone: MuPillTone.success, icon: LucideIcons.check),
        if (names.length > shown) MuPill('+${names.length - shown} more'),
      ],
    );
  }
}

/// Every karma change, newest first, as people say the time. A long-time
/// learner has thousands, all in one response (the endpoint isn't paged),
/// so they come [_pageSize] to a page and Newer and Older step through them,
/// and the history doesn't grow into an endless scroll under the heatmap
/// (#237). The pager sits above the rows, so a new page starts right under
/// it, and a shorter page keeps the height of the tallest before it: the
/// history ends the profile's one scroll, and on a phone scrolled to its end
/// a page that shrank would pull the scroll back and move the pager.
class _Ledger extends StatefulWidget {
  const _Ledger({required this.entries});

  final List<UserLogEntry> entries;

  @override
  State<_Ledger> createState() => _LedgerState();
}

class _LedgerState extends State<_Ledger> {
  static const _pageSize = 10;
  late List<UserLogEntry> _sorted = _newestFirst(widget.entries);
  int _page = 0;

  /// The rows of the page on screen, measured when the page turns.
  final _rows = GlobalKey();

  /// The tallest page shown so far, the least any page is given.
  double _minRowsHeight = 0;

  /// Turns [by] pages, keeping the height of the page being left if it's the
  /// tallest yet.
  void _turn(int by) => setState(() {
    final height = _rows.currentContext?.size?.height ?? 0;
    if (height > _minRowsHeight) _minRowsHeight = height;
    _page += by;
  });

  static List<UserLogEntry> _newestFirst(List<UserLogEntry> entries) =>
      [...entries]..sort((a, b) => b.createdDate.compareTo(a.createdDate));

  int get _pages => (_sorted.length + _pageSize - 1) ~/ _pageSize;

  @override
  void didUpdateWidget(_Ledger oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.entries, widget.entries)) {
      _sorted = _newestFirst(widget.entries);
      _minRowsHeight = 0;
      // A refresh can leave fewer pages; stay on one that exists.
      if (_page >= _pages) _page = _pages == 0 ? 0 : _pages - 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final now = DateTime.now();
    final sorted = _sorted;
    final start = _page * _pageSize;
    final end = start + _pageSize < sorted.length
        ? start + _pageSize
        : sorted.length;
    return Column(
      children: [
        if (_pages > 1) ...[
          Row(
            children: [
              MuButton(
                label: 'Newer',
                variant: MuButtonVariant.ghost,
                size: MuButtonSize.small,
                onPressed: _page == 0 ? null : () => _turn(-1),
              ),
              Expanded(
                child: Semantics(
                  label:
                      'Entries ${start + 1} to $end of ${sorted.length}, '
                      'newest first',
                  excludeSemantics: true,
                  child: Text(
                    '${muGrouped(start + 1)}–${muGrouped(end)} of '
                    '${muGrouped(sorted.length)}',
                    textAlign: TextAlign.center,
                    style: mu.text.caption,
                  ),
                ),
              ),
              MuButton(
                label: 'Older',
                variant: MuButtonVariant.ghost,
                size: MuButtonSize.small,
                onPressed: _page >= _pages - 1 ? null : () => _turn(1),
              ),
            ],
          ),
          const SizedBox(height: MuSpacing.space2),
          Divider(color: c.line, height: 1),
        ],
        ConstrainedBox(
          constraints: BoxConstraints(minHeight: _minRowsHeight),
          child: Column(
            key: _rows,
            children: [
              for (var i = start; i < end; i++) ...[
                if (i > start) Divider(color: c.line, height: 1),
                Builder(
                  builder: (context) {
                    final e = sorted[i];
                    final negative = e.karma < 0;
                    final when = DateTime.tryParse(e.createdDate)?.toLocal();
                    final amount =
                        '${negative ? '−' : '+'}${muGrouped(e.karma.abs().round())}';
                    return Semantics(
                      label:
                          '${e.taskName}, $amount karma${when == null ? '' : ', ${formatAgo(when, now)}'}',
                      excludeSemantics: true,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: MuSpacing.space3,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: negative ? c.dangerTint : c.volt,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                LucideIcons.zap,
                                size: MuSizes.iconSm,
                                color: negative ? c.danger : c.onVolt,
                              ),
                            ),
                            const SizedBox(width: MuSpacing.space3),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(e.taskName, style: mu.text.bodyStrong),
                                  if (when != null)
                                    Text(
                                      formatAgo(when, now),
                                      style: mu.text.caption,
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(width: MuSpacing.space2),
                            Text(
                              amount,
                              style: mu.text.code.copyWith(
                                fontWeight: FontWeight.w700,
                                color: negative ? c.danger : c.voltText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Recent, then the latest [years] that fit the card's width on one line,
/// then Older (opening a list of the rest) when some don't fit. Wraps rather
/// than spilling past the card if even that doesn't fit, at a large text
/// size.
class _YearChips extends StatelessWidget {
  const _YearChips({
    required this.years,
    required this.selected,
    required this.onSelect,
  });

  /// Years with karma, newest first.
  final List<int> years;

  /// The year shown, or null for Recent.
  final int? selected;

  final ValueChanged<int?> onSelect;

  static const _gap = MuSpacing.space2;

  /// Up to this many years get their own chip on a wide screen.
  static const _maxShown = 3;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final scaler = MediaQuery.textScalerOf(context);

    // A chip's width: its label, 14 a side and the border (MuFilterChip).
    double chip(String label, {bool icon = false}) {
      final text = TextPainter(
        text: TextSpan(text: label, style: mu.text.label),
        textScaler: scaler,
        maxLines: 1,
        textDirection: TextDirection.ltr,
      )..layout();
      final width = text.width + 28 + 3 + (icon ? MuSizes.iconSm + 6 : 0);
      text.dispose();
      return width;
    }

    return LayoutBuilder(
      builder: (context, box) {
        // Recent and the first [k] years, side by side.
        final widths = [for (final y in years) chip('$y')];
        double row(int k) =>
            chip('Recent') +
            widths.take(k).fold(0.0, (sum, w) => sum + _gap + w);
        final older = _gap + chip('Older', icon: true);

        // Every year when they all fit with no Older chip; otherwise as many
        // as fit with Older after them.
        var shown = 0;
        if (years.length <= _maxShown && row(years.length) <= box.maxWidth) {
          shown = years.length;
        } else {
          final most = years.length - 1 < _maxShown
              ? years.length - 1
              : _maxShown;
          for (var k = most; k > 0; k--) {
            if (row(k) + older <= box.maxWidth) {
              shown = k;
              break;
            }
          }
        }
        // Always one year of its own when there are any, so the chips say
        // what they're for; a narrow card wraps.
        if (shown == 0 && years.isNotEmpty) shown = 1;
        final rest = years.sublist(shown);
        final pickedOlder = selected != null && rest.contains(selected);

        return Wrap(
          spacing: _gap,
          runSpacing: _gap,
          children: [
            MuFilterChip(
              label: 'Recent',
              selected: selected == null,
              onTap: () => onSelect(null),
            ),
            for (final y in years.take(shown))
              MuFilterChip(
                label: '$y',
                selected: selected == y,
                onTap: () => onSelect(y),
              ),
            if (rest.isNotEmpty)
              MuFilterChip(
                label: pickedOlder ? '$selected' : 'Older',
                icon: LucideIcons.chevronDown,
                selected: pickedOlder,
                onTap: () async {
                  final picked = await showMuSheet<int>(
                    context,
                    builder: (_) =>
                        _OlderYearsSheet(years: rest, selected: selected),
                  );
                  if (picked != null) onSelect(picked);
                },
              ),
          ],
        );
      },
    );
  }
}

/// The years that didn't get a chip, newest first; a tap shows that year.
class _OlderYearsSheet extends StatelessWidget {
  const _OlderYearsSheet({required this.years, required this.selected});

  final List<int> years;
  final int? selected;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.6,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space5,
              0,
              MuSpacing.space5,
              MuSpacing.space3,
            ),
            child: Semantics(
              header: true,
              child: Text('Older years', style: mu.text.title2),
            ),
          ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final y in years)
                  Semantics(
                    button: true,
                    selected: y == selected,
                    label: 'Karma in $y',
                    // excludeSemantics drops the InkWell's tap, so a screen
                    // reader picks the year through this one.
                    onTap: () => Navigator.of(context).pop(y),
                    excludeSemantics: true,
                    child: InkWell(
                      onTap: () => Navigator.of(context).pop(y),
                      child: Container(
                        constraints: const BoxConstraints(minHeight: 52),
                        padding: const EdgeInsets.symmetric(
                          horizontal: MuSpacing.space5,
                        ),
                        decoration: BoxDecoration(
                          border: Border(bottom: BorderSide(color: c.line)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                '$y',
                                style: y == selected
                                    ? mu.text.bodyStrong
                                    : mu.text.body,
                              ),
                            ),
                            if (y == selected)
                              Icon(
                                LucideIcons.check,
                                size: MuSizes.iconMd,
                                color: c.cobaltText,
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
