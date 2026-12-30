/// The names of days and months in the kit's calendars.
library;

/// Over the columns of a calendar whose weeks start on Monday.
const muWeekdayLetters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

const _weekdays = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

const _months = [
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

/// "Thursday 31 December": a day as a screen reader says it.
String muDayName(DateTime day) =>
    '${_weekdays[day.weekday - 1]} ${day.day} ${_months[day.month - 1]}';

/// "December 2026".
String muMonthName(DateTime month) =>
    '${_months[month.month - 1]} ${month.year}';
