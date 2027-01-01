import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/utils/date_format.dart';

/// Times read the way people say them (user, 2026-11-13: "think about all
/// these little things like an apple ux engineer").
void main() {
  test('every month has its name', () {
    expect(
      [
        for (var month = 1; month <= 12; month++)
          formatMonth(DateTime(2026, month)),
      ],
      [
        for (final name in const [
          'January',
          'February',
          'March',
          'April',
          'May',
          'June',
          'July',
          'August',
          'September',
          'October',
          'November',
          'December',
        ])
          '$name 2026',
      ],
    );
  });

  final now = DateTime(2026, 11, 13, 9);

  test('day headings say Today, Tomorrow and Yesterday', () {
    expect(formatDayHeading(DateTime(2026, 11, 13, 23, 30), now), 'Today');
    expect(formatDayHeading(DateTime(2026, 11, 14), now), 'Tomorrow');
    expect(formatDayHeading(DateTime(2026, 11, 12, 8), now), 'Yesterday');
    expect(formatDayHeading(DateTime(2026, 11, 20), now), 'Fri 20 Nov');
  });

  test('a day half a year away or more reads with its year', () {
    String near(int days) =>
        formatDayNear(DateTime(now.year, now.month, now.day + days), now);

    expect(near(0), 'Today');
    expect(near(1), 'Tomorrow');
    expect(near(-1), 'Yesterday');
    expect(near(60), 'Tue 12 Jan');
    expect(near(-180), 'Sun 17 May');
    expect(near(-181), '16 May 2026');
    expect(near(181), '13 May 2027');
  });

  test('until when something is wanted, near and far', () {
    final today = DateTime(2026, 12, 30);
    for (final (day, label) in [
      (DateTime(2026, 12, 30), 'Due today'),
      (DateTime(2026, 12, 31), 'Due tomorrow'),
      (DateTime(2026, 12, 29), 'Was due yesterday'),
      (DateTime(2027), 'Due Fri 1 Jan'),
      (DateTime(2026, 12, 28), 'Was due Mon 28 Dec'),
      (DateTime(2025, 12, 28), 'Was due 28 Dec 2025'),
      (DateTime(2027, 9), 'Due 1 Sep 2027'),
    ]) {
      expect(formatDue(day, today), label);
    }
  });

  test('a month reads with its year', () {
    expect(formatMonth(DateTime(2026, 11, 13)), 'November 2026');
    expect(formatMonth(DateTime(2027)), 'January 2027');
    expect(formatMonth(DateTime(2026, 12, 31)), 'December 2026');
  });

  group('formatWhen', () {
    String when(
      DateTime starts, {
      Duration length = const Duration(hours: 1),
      DateTime? at,
    }) => formatWhen(starts: starts, ends: starts.add(length), now: at ?? now);

    test('soon, live and ended', () {
      expect(when(DateTime(2026, 11, 13, 9, 30)), 'Starts in 30 min');
      expect(when(DateTime(2026, 11, 13, 9, 0, 30)), 'Starts in 1 min');
      expect(when(DateTime(2026, 11, 13, 8, 30)), 'Live now');
      expect(when(DateTime(2026, 11, 13, 7)), 'Ended · Today');
    });

    test('later today, tomorrow and further out', () {
      expect(when(DateTime(2026, 11, 13, 18)), 'Today · 6:00 PM');
      expect(when(DateTime(2026, 11, 14, 18)), 'Tomorrow · 6:00 PM');
      expect(when(DateTime(2026, 11, 20, 18)), 'Fri 20 Nov · 6:00 PM');
    });
  });

  test('a time range reads on one line', () {
    expect(
      formatRange(DateTime(2026, 11, 20, 18), DateTime(2026, 11, 20, 19, 30)),
      'Fri 20 Nov · 6:00 PM – 7:30 PM',
    );
    expect(
      formatRange(DateTime(2026, 11, 20, 23), DateTime(2026, 11, 21, 1)),
      'Fri 20 Nov · 11:00 PM – Sat 21 Nov · 1:00 AM',
    );
  });

  test('a date that may be from another year carries the year', () {
    expect(formatDate(DateTime(2025, 3, 7, 9)), '7 Mar 2025');
    expect(
      formatDateTime(DateTime(2025, 3, 7, 18, 5)),
      'Fri 7 Mar 2025 · 6:05 PM',
    );
    expect(formatFullDay(DateTime(2025, 3, 7, 18, 5)), 'Fri 7 Mar 2025');
  });

  test('a range of days says what they share once', () {
    String days(DateTime first, DateTime last) => formatDays(first, last);
    expect(days(DateTime(2026, 12, 21), DateTime(2026, 12, 21)), '21 Dec 2026');
    expect(
      days(DateTime(2027, 1, 11), DateTime(2027, 1, 12)),
      '11–12 Jan 2027',
    );
    expect(
      days(DateTime(2026, 11, 28), DateTime(2026, 12, 2)),
      '28 Nov – 2 Dec 2026',
    );
    expect(
      days(DateTime(2026, 12, 28), DateTime(2027, 1, 3)),
      '28 Dec 2026 – 3 Jan 2027',
    );
    // The same month of another year is not the same month.
    expect(
      days(DateTime(2026, 1, 3), DateTime(2027, 1, 4)),
      '3 Jan 2026 – 4 Jan 2027',
    );
  });
}
