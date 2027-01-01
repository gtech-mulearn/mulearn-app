import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';

/// Days as the backend counts them, whatever the phone's clock says.
void main() {
  final lastOfYear = DateTime(2026, 12, 31);

  test('the day turns at midnight in India, not in UTC', () {
    expect(
      indiaDay(DateTime.utc(2026, 12, 30, 18, 29, 59)),
      DateTime(2026, 12, 30),
    );
    expect(indiaDay(DateTime.utc(2026, 12, 30, 18, 30)), lastOfYear);
    expect(indiaDay(DateTime.utc(2026, 12, 31, 18, 29)), lastOfYear);
    expect(indiaDay(DateTime.utc(2026, 12, 31, 18, 30)), DateTime(2027));
  });

  test("an instant on the phone's clock is the same day", () {
    for (final hour in [14, 20]) {
      final instant = DateTime.utc(2026, 12, 30, hour);
      expect(indiaDay(instant.toLocal()), indiaDay(instant));
    }
  });

  test('adding days crosses months, years and leap days', () {
    expect(addDays(lastOfYear, 1), DateTime(2027));
    expect(addDays(DateTime(2027), -1), lastOfYear);
    expect(addDays(DateTime(2028, 2, 28), 2), DateTime(2028, 3));
    expect(addDays(lastOfYear, 0), lastOfYear);
  });

  test('a day that was moved is midnight, whatever the time was', () {
    expect(addDays(DateTime(2026, 12, 31, 14, 30), 1), DateTime(2027));
  });

  test('the first of a day’s month', () {
    expect(firstOfMonth(DateTime(2026, 12, 31, 14)), DateTime(2026, 12));
    expect(firstOfMonth(DateTime(2027)), DateTime(2027));
  });

  // Only a phone in such a zone can get these wrong: run with
  // TZ=America/New_York or TZ=Europe/London.
  test('days count across a night the clocks change', () {
    for (final (month, day) in [(3, 8), (3, 29), (10, 25), (11, 1)]) {
      final before = DateTime(2026, month, day);
      final after = DateTime(2026, month, day + 1);
      expect(daysBetween(before, after), 1, reason: '$before');
      expect(daysBetween(after, before), -1, reason: '$before');
      expect(addDays(before, 1), after, reason: '$before');
      expect(addDays(after, -1), before, reason: '$before');
    }
  });

  test('days between count whole days, either way', () {
    expect(daysBetween(DateTime(2026, 12, 30, 23, 59), lastOfYear), 1);
    expect(daysBetween(lastOfYear, DateTime(2026, 12, 29)), -2);
    expect(daysBetween(lastOfYear, DateTime(2026, 12, 31, 23)), 0);
  });

  test('a day is sent with leading zeros', () {
    expect(isoDay(lastOfYear), '2026-12-31');
    expect(isoDay(DateTime(2027, 1, 5)), '2027-01-05');
  });

  test('a day the backend sent, with or without a time', () {
    expect(tryParseDay('2026-12-31'), lastOfYear);
    expect(tryParseDay('2026-12-31T23:45:00'), lastOfYear);
    expect(tryParseDay('2026-12-31 23:45:00'), lastOfYear);
  });

  test('an instant the backend sent is the day it was in India', () {
    expect(tryParseDay('2026-12-30T20:00:00Z'), lastOfYear);
    expect(tryParseDay('2026-12-31T18:29:59.5Z'), lastOfYear);
    expect(tryParseDay('2026-12-31T00:00:00+05:30'), lastOfYear);
    expect(tryParseDay('2026-02-30T20:00:00Z'), isNull);
  });

  test('what is no day is null', () {
    for (final value in [
      null,
      '',
      'tomorrow',
      '2026-13-01',
      '2026-02-30',
      '2026-1-5',
      '2026-12-311',
      'on 2026-12-31',
      20261231,
    ]) {
      expect(tryParseDay(value), isNull, reason: '$value');
    }
  });

  test('a day sent and read again is the same day', () {
    for (var i = 0; i < 800; i++) {
      final day = addDays(DateTime(2026), i);
      expect(tryParseDay(isoDay(day)), day);
    }
  });
}
