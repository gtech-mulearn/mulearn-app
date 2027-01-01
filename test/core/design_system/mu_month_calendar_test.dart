import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/design_system/foundation/mu_day_names.dart';

// Thursday 31 December 2026.
final _today = DateTime(2026, 12, 31, 9, 30);

MuCalendarDay _plain(DateTime day) =>
    (mark: MuDayMark.plain, meaning: null, onTap: null);

const _legend = {
  MuDayMark.done: 'Logged',
  MuDayMark.open: 'Can be logged',
  MuDayMark.missed: 'Missed',
  MuDayMark.off: 'On leave',
};

Future<void> _pump(
  WidgetTester tester, {
  DateTime? month,
  MuCalendarDay Function(DateTime day) dayOf = _plain,
  ValueChanged<DateTime>? onMonth,
  DateTime? first,
  DateTime? last,
  Map<MuDayMark, String> legend = const {},
  MuTheme? theme,
  double width = 328,
  double textScale = 1,
}) => tester.pumpWidget(
  MaterialApp(
    theme: ThemeData(extensions: [theme ?? MuTheme.light()]),
    home: MediaQuery(
      data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Center(
            child: SizedBox(
              width: width,
              child: MuMonthCalendar(
                month: month ?? _today,
                today: _today,
                dayOf: dayOf,
                onMonth: onMonth ?? (_) {},
                first: first,
                last: last,
                legend: legend,
              ),
            ),
          ),
        ),
      ),
    ),
  ),
);

/// The column (0 is Monday) and the week (0 is the first) [day] is shown in.
(int, int) _place(WidgetTester tester, int day) {
  final card = tester.getRect(find.byType(MuSurfaceCard)).deflate(12);
  final center = tester.getCenter(find.text('$day'));
  final first = tester.getCenter(find.text('1'));
  final column = ((center.dx - card.left) / (card.width / 7)).floor();
  final height = tester.getCenter(find.text('15')).dy;
  final week = (height - tester.getCenter(find.text('8')).dy).abs();
  return (column, ((center.dy - first.dy) / week).round());
}

void main() {
  group('the grid', () {
    testWidgets('starts on Monday and ends with the month', (tester) async {
      await _pump(tester);
      expect(find.text('December 2026'), findsOneWidget);
      final letters = tester
          .widgetList<Text>(find.byType(Text))
          .map((text) => text.data)
          .toList();
      expect(letters.sublist(1, 8), ['M', 'T', 'W', 'T', 'F', 'S', 'S']);

      // The 1st is a Tuesday.
      expect(_place(tester, 1), (1, 0));
      expect(_place(tester, 6), (6, 0));
      expect(_place(tester, 7), (0, 1));
      expect(_place(tester, 31), (3, 4));
      expect(find.text('32'), findsNothing);
      expect(find.text('0'), findsNothing);
    });

    testWidgets('has as many weeks as the month needs', (tester) async {
      // Monday the 1st, 28 days: four full weeks.
      await _pump(tester, month: DateTime(2027, 2, 10));
      expect(_place(tester, 1), (0, 0));
      expect(_place(tester, 28), (6, 3));
      expect(find.text('29'), findsNothing);

      // Sunday the 1st, 30 days: six.
      await _pump(tester, month: DateTime(2026, 11, 30));
      expect(_place(tester, 1), (6, 0));
      expect(_place(tester, 2), (0, 1));
      expect(_place(tester, 30), (0, 5));

      // A leap day.
      await _pump(tester, month: DateTime(2028, 2));
      expect(find.text('29'), findsOneWidget);
    });

    // Also in the months the clocks change in, where the test runs in a zone
    // that does that.
    testWidgets('asks about each day of a month once, by its midnight', (
      tester,
    ) async {
      for (var month = 1; month <= 12; month++) {
        final asked = <DateTime>[];
        await _pump(
          tester,
          month: DateTime(2026, month),
          dayOf: (day) {
            asked.add(day);
            return _plain(day);
          },
        );
        expect(asked, [
          for (var day = 1; day <= DateTime(2026, month + 1, 0).day; day++)
            DateTime(2026, month, day),
        ]);
      }
    });
  });

  group('a day', () {
    testWidgets('says its date, that it is today, and what it means', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await _pump(
        tester,
        dayOf: (day) => (
          mark: day.day == 28 ? MuDayMark.done : MuDayMark.plain,
          meaning: switch (day.day) {
            28 => 'logged, 7 hours',
            31 => 'can be logged',
            _ => null,
          },
          onTap: day.day == 28 ? () {} : null,
        ),
      );
      expect(
        tester.getSemantics(
          find.bySemanticsLabel('Monday 28 December, logged, 7 hours'),
        ),
        isSemantics(isButton: true, hasTapAction: true),
      );
      expect(
        tester.getSemantics(
          find.bySemanticsLabel('Thursday 31 December, today, can be logged'),
        ),
        isSemantics(isButton: false, hasTapAction: false),
      );
      expect(find.bySemanticsLabel('Tuesday 1 December'), findsOneWidget);
      // The letters over the columns would only repeat it.
      expect(find.bySemanticsLabel('M'), findsNothing);
      handle.dispose();
    });

    testWidgets('is today only in its own month', (tester) async {
      final handle = tester.ensureSemantics();
      await _pump(tester);
      expect(find.bySemanticsLabel(RegExp('today')), findsOneWidget);
      for (final other in [
        DateTime(2027),
        DateTime(2026, 10),
        DateTime(2025, 12),
      ]) {
        await _pump(tester, month: other);
        expect(find.bySemanticsLabel(RegExp('today')), findsNothing);
      }
      handle.dispose();
    });

    testWidgets('with something to open opens it, the others do nothing', (
      tester,
    ) async {
      final opened = <int>[];
      await _pump(
        tester,
        dayOf: (day) => (
          mark: MuDayMark.plain,
          meaning: null,
          onTap: day.day == 28 || day.day == 29
              ? () => opened.add(day.day)
              : null,
        ),
      );
      await tester.tap(find.text('28'));
      await tester.tap(find.text('30'), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(opened, [28]);

      // By a screen reader's double tap and from a keyboard as well.
      final handle = tester.ensureSemantics();
      await tester.pump();
      tester.semantics.tap(find.semantics.byLabel('Tuesday 29 December'));
      expect(opened, [28, 29]);
      handle.dispose();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      expect(opened, [28, 29, 28]);
    });

    testWidgets('is big enough for a finger on a small phone', (tester) async {
      await _pump(
        tester,
        width: 288,
        dayOf: (day) => (mark: MuDayMark.done, meaning: null, onTap: () {}),
      );
      final size = tester.getSize(
        find.ancestor(of: find.text('17'), matching: find.byType(Expanded)),
      );
      expect(size.height, greaterThanOrEqualTo(48));
      expect(size.width, greaterThanOrEqualTo(37));
    });

    for (final (name, theme) in [
      ('light', MuTheme.light()),
      ('dark', MuTheme.dark()),
    ]) {
      testWidgets('$name: each look has a shape of its own', (tester) async {
        final c = theme.colors;
        await _pump(
          tester,
          theme: theme,
          dayOf: (day) => (
            mark: switch (day.day) {
              28 => MuDayMark.done,
              30 => MuDayMark.open,
              25 => MuDayMark.missed,
              24 => MuDayMark.off,
              _ => MuDayMark.plain,
            },
            meaning: null,
            onTap: null,
          ),
        );
        Finder shape(int day) => find
            .ancestor(of: find.text('$day'), matching: find.byType(CustomPaint))
            .first;
        TextStyle look(int day) =>
            tester.widget<Text>(find.text('$day')).style!;
        Color? number(int day) => look(day).color;
        for (final day in [25, 28, 30, 31]) {
          expect(look(day).fontWeight, FontWeight.w700, reason: '$day');
        }
        for (final day in [3, 24]) {
          expect(look(day).fontWeight, FontWeight.w400, reason: '$day');
        }

        expect(
          shape(28),
          paints
            ..rrect(color: c.successTint, style: PaintingStyle.fill)
            ..rrect(
              color: c.success,
              style: PaintingStyle.stroke,
              strokeWidth: 1,
            ),
        );
        expect(number(28), c.success);
        expect(
          shape(30),
          paints..rrect(
            color: c.cobalt,
            style: PaintingStyle.stroke,
            strokeWidth: 2,
          ),
        );
        expect(number(30), c.cobaltText);
        // Dashes: many short lines, no whole outline.
        expect(
          shape(25),
          paints
            ..path(color: c.danger, style: PaintingStyle.stroke)
            ..path(color: c.danger)
            ..path(color: c.danger),
        );
        expect(shape(25), isNot(paints..rrect()));
        expect(number(25), c.danger);
        expect(shape(3), isNot(paints..rrect()));
        expect(shape(3), isNot(paints..path()));
        expect(shape(3), isNot(paints..line()));
        expect(number(3), c.ink2);
        // A line under the number, which stays as it is.
        expect(shape(24), paints..line(color: c.ink3, strokeWidth: 2));
        expect(shape(24), isNot(paints..rrect()));
        expect(number(24), c.ink2);
        // Today is told by its colour, weight and dot.
        expect(number(31), c.ink);
        expect(
          find.descendant(
            of: find.byType(MuMonthCalendar),
            matching: find.byWidgetPredicate(
              (w) =>
                  w is Container &&
                  w.decoration ==
                      BoxDecoration(color: c.ink, shape: BoxShape.circle),
            ),
          ),
          findsOneWidget,
        );
      });
    }
  });

  testWidgets('a day is painted again once it looks different', (tester) async {
    Future<CustomPainter> look(MuDayMark mark, {MuTheme? theme}) async {
      await _pump(
        tester,
        theme: theme,
        dayOf: (_) => (mark: mark, meaning: null, onTap: null),
      );
      await tester.pumpAndSettle();
      return tester
          .widget<CustomPaint>(
            find
                .ancestor(
                  of: find.text('24'),
                  matching: find.byType(CustomPaint),
                )
                .first,
          )
          .painter!;
    }

    final off = await look(MuDayMark.off);
    expect((await look(MuDayMark.off)).shouldRepaint(off), isFalse);
    // These two only differ in their shape.
    expect((await look(MuDayMark.plain)).shouldRepaint(off), isTrue);
    final dark = await look(MuDayMark.off, theme: MuTheme.dark());
    expect(dark.shouldRepaint(off), isTrue);
  });

  group('the arrows', () {
    testWidgets('go to the months around it, over the end of a year', (
      tester,
    ) async {
      final asked = <DateTime>[];
      await _pump(tester, onMonth: asked.add);
      await tester.tap(find.byTooltip('Next month'));
      await tester.tap(find.byTooltip('Previous month'));
      expect(asked, [DateTime(2027), DateTime(2026, 11)]);
    });

    testWidgets('stop at the first and the last month', (tester) async {
      final asked = <DateTime>[];
      bool enabled(String tooltip) =>
          tester
              .widget<MuIconButton>(
                find.widgetWithIcon(
                  MuIconButton,
                  tester
                      .widget<Icon>(
                        find.descendant(
                          of: find.byTooltip(tooltip),
                          matching: find.byType(Icon),
                        ),
                      )
                      .icon!,
                ),
              )
              .onPressed !=
          null;

      // Any day of a month stands for it.
      await _pump(
        tester,
        month: DateTime(2026, 12, 31),
        first: DateTime(2026, 11, 30),
        last: DateTime(2026, 12),
        onMonth: asked.add,
      );
      expect(enabled('Previous month'), isTrue);
      expect(enabled('Next month'), isFalse);
      await tester.tap(find.byTooltip('Next month'), warnIfMissed: false);
      expect(asked, isEmpty);

      await _pump(
        tester,
        month: DateTime(2026, 11),
        first: DateTime(2026, 11, 30),
        last: DateTime(2026, 12),
        onMonth: asked.add,
      );
      expect(enabled('Previous month'), isFalse);
      expect(enabled('Next month'), isTrue);
    });

    testWidgets('lead over New Year when the ends are beyond it', (
      tester,
    ) async {
      final asked = <DateTime>[];
      await _pump(
        tester,
        month: DateTime(2026, 12),
        first: DateTime(2026, 12),
        last: DateTime(2027),
        onMonth: asked.add,
      );
      await tester.tap(find.byTooltip('Next month'));
      await _pump(
        tester,
        month: DateTime(2027),
        first: DateTime(2026, 11),
        last: DateTime(2027),
        onMonth: asked.add,
      );
      await tester.tap(find.byTooltip('Previous month'));
      expect(asked, [DateTime(2027), DateTime(2026, 12)]);
    });

    testWidgets('in a list, it is read from the title to the legend', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: [MuTheme.light()]),
          home: Scaffold(
            body: ListView(
              children: [
                MuMonthCalendar(
                  month: _today,
                  today: _today,
                  dayOf: _plain,
                  onMonth: (_) {},
                  legend: _legend,
                ),
              ],
            ),
          ),
        ),
      );
      final read = [
        for (final node in tester.semantics.simulatedAccessibilityTraversal())
          '${node.tooltip}${node.label}',
      ];
      expect(read.take(4), [
        'Previous month',
        'December 2026',
        'Next month',
        'Tuesday 1 December',
      ]);
      expect(read.last, _legend.values.join('\n'));
      handle.dispose();
    });

    testWidgets('and a screen reader hears which month it is now', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await _pump(tester, legend: _legend);
      expect(
        tester.getSemantics(find.text('December 2026')),
        isSemantics(label: 'December 2026', isHeader: true, isLiveRegion: true),
      );
      handle.dispose();
    });
  });

  testWidgets('the legend says what the looks mean, in its order', (
    tester,
  ) async {
    await _pump(tester);
    expect(find.text('Logged'), findsNothing);

    await _pump(tester, legend: _legend);
    double left(String text) => tester.getTopLeft(find.text(text)).dx;
    expect(left('Logged'), lessThan(left('Can be logged')));
    expect(find.text('Missed'), findsOneWidget);
    final c = MuTheme.light().colors;
    Finder shape(String text) => find
        .descendant(
          of: find
              .ancestor(of: find.text(text), matching: find.byType(Row))
              .first,
          matching: find.byType(CustomPaint),
        )
        .first;
    expect(shape('Logged'), paints..rrect(color: c.successTint));
    expect(shape('On leave'), paints..line(color: c.ink3));
  });

  testWidgets('today can be a day off, too', (tester) async {
    final c = MuTheme.light().colors;
    await _pump(
      tester,
      dayOf: (day) => (mark: MuDayMark.off, meaning: null, onTap: null),
    );
    final style = tester.widget<Text>(find.text('31')).style!;
    expect(style.color, c.ink);
    expect(style.fontWeight, FontWeight.w700);
  });

  testWidgets('today has its dot whatever it is, in the same colour', (
    tester,
  ) async {
    final c = MuTheme.light().colors;
    for (final (mark, color) in [
      (MuDayMark.done, c.success),
      (MuDayMark.open, c.cobaltText),
      (MuDayMark.missed, c.danger),
      (MuDayMark.off, c.ink),
      (MuDayMark.plain, c.ink),
    ]) {
      await _pump(
        tester,
        dayOf: (day) => (mark: mark, meaning: null, onTap: null),
      );
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is Container &&
              widget.decoration ==
                  BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        findsOneWidget,
        reason: mark.name,
      );
    }
  });

  testWidgets('fits with large text, down to a small phone', (tester) async {
    for (final width in [288.0, 328.0]) {
      await _pump(
        tester,
        width: width,
        textScale: 2,
        legend: _legend,
        month: DateTime(2026, 11),
      );
      expect(tester.takeException(), isNull, reason: '$width');
      // Each number in one line, inside the ring of its cell.
      final line = tester.getSize(find.text('1')).height;
      for (var day = 2; day <= 30; day++) {
        final number = find.text('$day');
        expect(tester.getSize(number).height, line, reason: '$day at $width');
        expect(
          tester.getRect(number).width,
          lessThan((width - 24) / 7 - 4 - 2 * 2),
          reason: '$day at $width',
        );
      }
    }
  });

  test('a day and a month by name', () {
    expect(muDayName(DateTime(2026, 12, 31)), 'Thursday 31 December');
    expect(muDayName(DateTime(2027, 1, 3, 23)), 'Sunday 3 January');
    expect(muMonthName(DateTime(2026, 2, 28)), 'February 2026');
  });
}
