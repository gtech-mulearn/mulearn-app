/// Calendar days: a date without a time, kept as midnight on the phone's
/// clock. The backend sends and takes them as "2026-12-31".
library;

/// India is always 5 hours 30 minutes ahead of UTC, without summer time.
const _aheadOfUtc = Duration(hours: 5, minutes: 30);

/// The day it is in India at [instant], wherever the phone is. The
/// backend's rules about days (timesheets, leave, review windows) go by
/// India's clock.
DateTime indiaDay(DateTime instant) {
  final there = instant.toUtc().add(_aheadOfUtc);
  return DateTime(there.year, there.month, there.day);
}

/// [day] moved by [days]. Adding hours instead would miss midnight on the
/// night the clocks change.
DateTime addDays(DateTime day, int days) =>
    DateTime(day.year, day.month, day.day + days);

/// The 1st of the month [day] is in.
DateTime firstOfMonth(DateTime day) => DateTime(day.year, day.month);

/// How many days [to] is after [from]; negative when it is before.
int daysBetween(DateTime from, DateTime to) => DateTime.utc(
  to.year,
  to.month,
  to.day,
).difference(DateTime.utc(from.year, from.month, from.day)).inDays;

/// "2026-12-31".
String isoDay(DateTime day) => [
  '${day.year}'.padLeft(4, '0'),
  '${day.month}'.padLeft(2, '0'),
  '${day.day}'.padLeft(2, '0'),
].join('-');

final _iso = RegExp(r'^(\d{4})-(\d{2})-(\d{2})(?:$|[T ])');

/// A day the backend sent, with or without a time after it. If that time
/// has a zone, it is the day it was in India then. Null when it is missing or
/// no real date.
DateTime? tryParseDay(Object? value) {
  final text = '${value ?? ''}';
  final parts = _iso.firstMatch(text);
  if (parts == null) return null;
  final [year, month, day] = [
    for (final i in [1, 2, 3]) int.parse(parts[i]!),
  ];
  final date = DateTime(year, month, day);
  // DateTime turns 31 February into 3 March.
  if (date.month != month || date.day != day) return null;
  final instant = DateTime.tryParse(text);
  // Any zone is read as UTC, no zone as the phone's own.
  return instant != null && instant.isUtc ? indiaDay(instant) : date;
}
