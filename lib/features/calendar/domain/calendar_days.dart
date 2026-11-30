/// The days from [from] up to (not including) [to] on which something from
/// [start] to [end] is on, in local dates. An end at midnight does not take
/// that day, and a missing or earlier end means the start day only.
List<DateTime> calendarDays(
  DateTime start,
  DateTime? end, {
  required DateTime from,
  required DateTime to,
}) {
  DateTime day(DateTime d) => DateTime(d.year, d.month, d.day);
  final first = day(start);
  final last = end == null || !end.isAfter(start)
      ? first
      : day(end.subtract(const Duration(microseconds: 1)));
  return [
    // Stepped by calendar date, so a clock change can't skip or repeat one.
    for (
      var d = first.isBefore(from) ? day(from) : first;
      !d.isAfter(last) && d.isBefore(to);
      d = DateTime(d.year, d.month, d.day + 1)
    )
      d,
  ];
}
