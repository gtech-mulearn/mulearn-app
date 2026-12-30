/// Short local date and time labels, e.g. "Fri 20 Nov · 6:00 PM". The app
/// has no intl dependency; these cover the workspace screens.
library;

import 'package:mulearn_app/core/utils/calendar_day.dart';

const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _months = [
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

/// "6:00 PM".
String formatTime(DateTime t) {
  final hour = t.hour % 12 == 0 ? 12 : t.hour % 12;
  return '$hour:${t.minute.toString().padLeft(2, '0')} ${t.hour < 12 ? 'AM' : 'PM'}';
}

/// "Fri 20 Nov".
String formatDay(DateTime t) =>
    '${_weekdays[t.weekday - 1]} ${t.day} ${_months[t.month - 1]}';

/// "Fri 20 Nov · 6:00 PM".
String formatDayTime(DateTime t) => '${formatDay(t)} · ${formatTime(t)}';

/// "20 Nov 2025": a date that may be from another year.
String formatDate(DateTime t) => '${t.day} ${_months[t.month - 1]} ${t.year}';

/// "Fri 20 Nov 2025".
String formatFullDay(DateTime t) => '${formatDay(t)} ${t.year}';

/// The days from [first] to [last], what they share said once: "20 Nov 2025",
/// "20–22 Nov 2025", "28 Nov – 2 Dec 2025", "28 Dec 2025 – 3 Jan 2026".
String formatDays(DateTime first, DateTime last) {
  final end = formatDate(last);
  if (daysBetween(first, last) == 0) return end;
  if (first.year != last.year) return '${formatDate(first)} – $end';
  if (first.month == last.month) return '${first.day}–$end';
  return '${first.day} ${_months[first.month - 1]} – $end';
}

const _monthNames = [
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
];

/// "November 2025".
String formatMonth(DateTime t) => '${_monthNames[t.month - 1]} ${t.year}';

/// "Fri 20 Nov 2025 · 6:00 PM".
String formatDateTime(DateTime t) => '${formatFullDay(t)} · ${formatTime(t)}';

/// "Today", "Tomorrow", "Yesterday", else "Fri 20 Nov" (both local).
String formatDayHeading(DateTime day, DateTime today) =>
    switch (daysBetween(today, day)) {
      0 => 'Today',
      1 => 'Tomorrow',
      -1 => 'Yesterday',
      _ => formatDay(day),
    };

/// [formatDayHeading], with the year from half a year away on: "20 Nov
/// 2025".
String formatDayNear(DateTime day, DateTime today) =>
    daysBetween(today, day).abs() > 180
    ? formatDate(day)
    : formatDayHeading(day, today);

/// Until when something is wanted: "Due today", "Due Fri 2 Jan", "Was due
/// yesterday".
String formatDue(DateTime day, DateTime today) {
  final days = daysBetween(today, day);
  final near = switch (days) {
    0 => 'today',
    1 => 'tomorrow',
    -1 => 'yesterday',
    _ => formatDayNear(day, today),
  };
  return days < 0 ? 'Was due $near' : 'Due $near';
}

/// When something happens, as people say it: "Starts in 30 min",
/// "Live now", "Today · 6:00 PM", "Tomorrow · 6:00 PM", "Fri 20 Nov ·
/// 6:00 PM", "Ended · Today". All arguments are local.
String formatWhen({
  required DateTime starts,
  required DateTime ends,
  required DateTime now,
}) {
  if (!now.isBefore(ends)) return 'Ended · ${formatDayHeading(starts, now)}';
  if (!now.isBefore(starts)) return 'Live now';
  final minutes = (starts.difference(now).inSeconds / 60).ceil();
  if (minutes < 60) return 'Starts in $minutes min';
  return '${formatDayHeading(starts, now)} · ${formatTime(starts)}';
}

/// How long ago, as people say it: "Just now", "5 min ago", "3h ago"
/// (same day), "Yesterday", else "Mon 2 Nov". Both local.
String formatAgo(DateTime t, DateTime now) {
  final d = now.difference(t);
  if (d.inMinutes < 1) return 'Just now';
  if (d.inMinutes < 60) return '${d.inMinutes} min ago';
  return switch (daysBetween(t, now)) {
    0 => '${d.inHours}h ago',
    1 => 'Yesterday',
    _ => formatDay(t),
  };
}

/// "Fri 20 Nov · 6:00 PM – 7:30 PM"; the end's day is repeated only when it
/// differs.
String formatRange(DateTime starts, DateTime ends) =>
    daysBetween(starts, ends) == 0
    ? '${formatDayTime(starts)} – ${formatTime(ends)}'
    : '${formatDayTime(starts)} – ${formatDayTime(ends)}';
