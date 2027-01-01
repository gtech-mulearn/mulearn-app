import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/content/mu_workspace.dart';
import 'package:mulearn_app/core/design_system/foundation/mu_day_names.dart';
import 'package:mulearn_app/core/design_system/input/mu_focus_ring.dart';
import 'package:mulearn_app/core/design_system/input/mu_icon_button.dart';
import 'package:mulearn_app/core/design_system/motion/mu_pressable.dart';
import 'package:mulearn_app/core/design_system/theme/mu_theme.dart';
import 'package:mulearn_app/core/design_system/tokens/mu_tokens.g.dart';

/// How a day stands out in a [MuMonthCalendar]. Each look differs in shape
/// too, not in colour alone.
enum MuDayMark {
  /// Nothing to say about it.
  plain,

  /// Done: filled green.
  done,

  /// Can be done now: a cobalt outline.
  open,

  /// Was to be done, and wasn't: a dashed red outline.
  missed,

  /// Nothing is to be done, because it is a day off: a grey line under it.
  off,
}

/// One day of a [MuMonthCalendar]: its look, what a screen reader says after
/// the date ("logged, 7 hours"), and what a tap opens.
typedef MuCalendarDay = ({
  MuDayMark mark,
  String? meaning,
  VoidCallback? onTap,
});

/// A month as a grid of days on a card, weeks starting on Monday: arrows to
/// the months around it, a dot under today, and a [legend] of the looks.
class MuMonthCalendar extends StatelessWidget {
  const MuMonthCalendar({
    required this.month,
    required this.today,
    required this.dayOf,
    required this.onMonth,
    this.first,
    this.last,
    this.legend = const {},
    super.key,
  });

  /// A day of the month to show.
  final DateTime month;
  final DateTime today;

  /// What is known about a day, given its midnight.
  final MuCalendarDay Function(DateTime day) dayOf;

  /// Called with the first day of the month to show instead.
  final ValueChanged<DateTime> onMonth;

  /// A day of the earliest and of the latest month to go to; null is no end.
  final DateTime? first;
  final DateTime? last;

  /// What the looks mean, in the order to show them.
  final Map<MuDayMark, String> legend;

  static DateTime _monthOf(DateTime day, [int plus = 0]) =>
      DateTime(day.year, day.month + plus);

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final shown = _monthOf(month);
    final hasPrevious = first == null || shown.isAfter(_monthOf(first!));
    final hasNext = last == null || shown.isBefore(_monthOf(last!));
    // Before the 1st, for the weekdays of the month before.
    final blanks = shown.weekday - 1;
    final days = DateTime(shown.year, shown.month + 1, 0).day;
    return MuSurfaceCard(
      padding: const EdgeInsets.all(MuSpacing.space3),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              MuIconButton(
                icon: LucideIcons.chevronLeft,
                tooltip: 'Previous month',
                variant: MuIconButtonVariant.sunk,
                onPressed: hasPrevious
                    ? () => onMonth(_monthOf(shown, -1))
                    : null,
              ),
              Expanded(
                child: Semantics(
                  // By itself, between the arrows.
                  container: true,
                  header: true,
                  // The arrows change it; say so.
                  liveRegion: true,
                  child: Text(
                    muMonthName(shown),
                    textAlign: TextAlign.center,
                    style: mu.text.title3,
                  ),
                ),
              ),
              MuIconButton(
                icon: LucideIcons.chevronRight,
                tooltip: 'Next month',
                variant: MuIconButtonVariant.sunk,
                onPressed: hasNext ? () => onMonth(_monthOf(shown, 1)) : null,
              ),
            ],
          ),
          const SizedBox(height: MuSpacing.space2),
          // Every day says its weekday.
          ExcludeSemantics(
            child: Row(
              children: [
                for (final letter in muWeekdayLetters)
                  Expanded(
                    child: Text(
                      letter,
                      textAlign: TextAlign.center,
                      style: mu.text.caption,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: MuSpacing.space1),
          for (var monday = 1 - blanks; monday <= days; monday += 7)
            Row(
              children: [
                for (var day = monday; day < monday + 7; day++)
                  Expanded(
                    child: day < 1 || day > days
                        ? const SizedBox.shrink()
                        : _day(DateTime(shown.year, shown.month, day)),
                  ),
              ],
            ),
          if (legend.isNotEmpty) ...[
            const SizedBox(height: MuSpacing.space2),
            Semantics(
              // After the days, not in front of them.
              container: true,
              child: Wrap(
                spacing: MuSpacing.space4,
                runSpacing: MuSpacing.space1,
                children: [
                  for (final MapEntry(key: mark, value: meaning)
                      in legend.entries)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _DayShape(mark: mark, size: 14, radius: 5),
                        const SizedBox(width: MuSpacing.space1 + 2),
                        Flexible(child: Text(meaning, style: mu.text.caption)),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _day(DateTime day) => _Day(
    day: day,
    isToday: day == DateTime(today.year, today.month, today.day),
    about: dayOf(day),
  );
}

class _Day extends StatelessWidget {
  const _Day({required this.day, required this.isToday, required this.about});

  final DateTime day;
  final bool isToday;
  final MuCalendarDay about;

  static const _radius = 14.0;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final (:mark, :meaning, :onTap) = about;
    final color = switch (mark) {
      MuDayMark.done => c.success,
      MuDayMark.open => c.cobaltText,
      MuDayMark.missed => c.danger,
      MuDayMark.off || MuDayMark.plain => isToday ? c.ink : c.ink2,
    };
    final stands = switch (mark) {
      MuDayMark.done || MuDayMark.open || MuDayMark.missed => true,
      MuDayMark.off || MuDayMark.plain => isToday,
    };
    final cell = Padding(
      // Belongs to the day, so a finger can land between two.
      padding: const EdgeInsets.all(2),
      child: _DayShape(
        mark: mark,
        radius: _radius,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: MuSizes.touchMin - 4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                // Large text on a small phone: smaller, not a digit a line.
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '${day.day}',
                    style: mu.text.body.copyWith(
                      height: 1.2,
                      color: color,
                      fontWeight: stands ? FontWeight.w700 : FontWeight.w400,
                    ),
                  ),
                ),
              ),
              if (isToday)
                Container(
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    return Semantics(
      container: true,
      button: onTap != null,
      label: [muDayName(day), if (isToday) 'today', ?meaning].join(', '),
      onTap: onTap,
      excludeSemantics: true,
      child: onTap == null
          ? cell
          : MuPressable(
              onTap: onTap,
              pressedScale: 0.92,
              child: MuFocusRing(
                onActivate: onTap,
                inside: true,
                radius: _radius,
                child: cell,
              ),
            ),
    );
  }
}

/// The look of [mark], around a day's number or by itself in the legend.
class _DayShape extends StatelessWidget {
  const _DayShape({
    required this.mark,
    required this.radius,
    this.size,
    this.child,
  });

  final MuDayMark mark;
  final double radius;
  final double? size;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final c = context.mu.colors;
    return CustomPaint(
      painter: _ShapePainter(
        mark: mark,
        fill: c.successTint,
        line: switch (mark) {
          // Its fill is too light to tell from the card by itself.
          MuDayMark.done => c.success,
          MuDayMark.open => c.cobalt,
          MuDayMark.missed => c.danger,
          MuDayMark.off || MuDayMark.plain => c.ink3,
        },
        radius: radius,
      ),
      child: size == null ? child : SizedBox.square(dimension: size),
    );
  }
}

class _ShapePainter extends CustomPainter {
  const _ShapePainter({
    required this.mark,
    required this.fill,
    required this.line,
    required this.radius,
  });

  final MuDayMark mark;
  final Color fill;
  final Color line;
  final double radius;

  static const _dash = 3.0;

  @override
  void paint(Canvas canvas, Size size) {
    final shape = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    Paint pen(double width) => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..color = line;
    // Inside the day, so two next to each other don't touch.
    RRect edge(double width) => shape.deflate(width / 2);
    switch (mark) {
      case MuDayMark.plain:
        break;
      case MuDayMark.done:
        canvas
          ..drawRRect(shape, Paint()..color = fill)
          ..drawRRect(edge(1), pen(1));
      case MuDayMark.open:
        canvas.drawRRect(edge(2), pen(2));
      case MuDayMark.missed:
        for (final part in (Path()..addRRect(edge(1))).computeMetrics()) {
          for (var at = 0.0; at < part.length; at += 2 * _dash) {
            canvas.drawPath(part.extractPath(at, at + _dash), pen(1));
          }
        }
      case MuDayMark.off:
        final y = size.height - 4;
        canvas.drawLine(
          Offset(size.width * 0.2, y),
          Offset(size.width * 0.8, y),
          pen(2)..strokeCap = StrokeCap.round,
        );
    }
  }

  @override
  bool shouldRepaint(_ShapePainter old) =>
      old.mark != mark ||
      old.fill != fill ||
      old.line != line ||
      old.radius != radius;
}
