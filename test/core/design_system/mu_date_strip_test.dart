import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

Widget _host(Widget child) => MaterialApp(
  home: Scaffold(
    body: Center(child: SizedBox(width: 340, child: child)),
  ),
);

void main() {
  test('weeks start on Monday', () {
    expect(
      muWeekStart(DateTime(2026, 11, 15)),
      DateTime(2026, 11, 9),
    ); // Sunday → Monday before
    expect(muWeekStart(DateTime(2026, 11, 9, 18)), DateTime(2026, 11, 9));
  });

  testWidgets('announces each day with what is on it, and picks a day', (
    tester,
  ) async {
    DateTime? picked;
    final thu = DateTime(2026, 11, 12);
    await tester.pumpWidget(
      _host(
        MuDateStrip(
          selected: thu,
          counts: {thu: 2},
          onSelect: (d) => picked = d,
        ),
      ),
    );
    expect(
      find.bySemanticsLabel(RegExp(r'^Thursday 12 November.*2 items$')),
      findsOneWidget,
    );
    expect(find.text('Thu'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel(RegExp('^Friday 13 November')));
    expect(picked, DateTime(2026, 11, 13));
  });

  testWidgets('dark: the selected day has an ink-2 outline', (tester) async {
    final mu = MuTheme.dark();
    final thu = DateTime(2026, 11, 12);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(extensions: [mu]),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 340,
              child: MuDateStrip(selected: thu, onSelect: (_) {}),
            ),
          ),
        ),
      ),
    );
    BoxDecoration day(String weekday) =>
        tester
                .widget<AnimatedContainer>(
                  find.ancestor(
                    of: find.text(weekday),
                    matching: find.byType(AnimatedContainer),
                  ),
                )
                .decoration!
            as BoxDecoration;
    expect(day('Thu').color, mu.colors.night);
    expect(day('Thu').border, Border.all(color: mu.colors.ink2, width: 1.5));
    expect(day('Fri').border, Border.all(color: mu.colors.lineStrong));
  });

  testWidgets('swiping moves a week and reports its Monday', (tester) async {
    DateTime? week;
    await tester.pumpWidget(
      _host(
        MuDateStrip(
          selected: DateTime(2026, 11, 12),
          onSelect: (_) {},
          onWeekChanged: (w) => week = w,
        ),
      ),
    );
    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1500);
    await tester.pumpAndSettle();
    expect(week, DateTime(2026, 11, 16));
  });
}
