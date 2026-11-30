import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/calendar/domain/entities/calendar_entry.dart';
import 'package:mulearn_app/features/calendar/domain/entities/calendar_entry_kind.dart';
import 'package:mulearn_app/features/calendar/presentation/providers/calendar_controller.dart';
import 'package:mulearn_app/features/calendar/presentation/screens/calendar_screen.dart';

/// An event shows on every day it runs, not only the day it starts.
void main() {
  final monday = muWeekStart(DateTime.now());

  /// Local noon-ish times, [from] and [to] days after this week's first day.
  CalendarEntry event(String title, int from, int to, {int endHour = 17}) =>
      CalendarEntry(
        id: title,
        title: title,
        start: monday
            .add(Duration(days: from, hours: 10))
            .toUtc()
            .toIso8601String(),
        end: monday
            .add(Duration(days: to, hours: endHour))
            .toUtc()
            .toIso8601String(),
        status: 'published',
        kind: CalendarEntryKind.values.first,
      );

  Future<void> pump(WidgetTester tester, List<CalendarEntry> entries) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          calendarEntriesProvider.overrideWith((ref, args) async => entries),
        ],
        child: MaterialApp(
          theme: MuThemeData.light(),
          home: const CalendarScreen(),
        ),
      ),
    );
    await settle(tester);
  }

  Future<void> selectDay(WidgetTester tester, int offset) async {
    final day = monday.add(Duration(days: offset)).day;
    await tester.tap(
      find.descendant(
        of: find.byType(MuDateStrip),
        matching: find.text('$day'),
      ),
    );
    await settle(tester);
  }

  testWidgets('a three-day event is on each of its days', (tester) async {
    await pump(tester, [event('Hack days', 1, 3)]);

    for (final offset in [1, 2, 3]) {
      await selectDay(tester, offset);
      expect(find.text('Hack days'), findsOneWidget, reason: 'day $offset');
    }
    await selectDay(tester, 4);
    expect(find.text('Hack days'), findsNothing);
  });

  testWidgets('one that began last week shows this week', (tester) async {
    await pump(tester, [event('Long sprint', -3, 1)]);

    await selectDay(tester, 0);
    expect(find.text('Long sprint'), findsOneWidget);
  });

  testWidgets('ending at midnight does not take the next day', (tester) async {
    await pump(tester, [event('Late jam', 1, 2, endHour: 0)]);

    await selectDay(tester, 2);
    expect(find.text('Late jam'), findsNothing);
  });
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}
