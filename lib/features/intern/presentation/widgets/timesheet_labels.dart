import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_days.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_prefill.dart';

/// "8 hours", "1 hour", "7.5 hours".
String hoursLabel(double hours) =>
    '${formatDecimal(hours)} ${hours == 1 ? 'hour' : 'hours'}';

/// "Today, Wed 30 Dec", "Yesterday, Tue 29 Dec", "Mon 28 Dec".
String timesheetDayLabel(DateTime day, DateTime today) =>
    switch (daysBetween(day, today)) {
      0 => 'Today, ${formatDay(day)}',
      1 => 'Yesterday, ${formatDay(day)}',
      _ => formatDay(day),
    };

/// What the intern can log now, or why there is nothing to log. [canWork] is
/// whether their internship is active.
String timesheetStanding(TimesheetDays days, {required bool canWork}) =>
    switch (days.prefill) {
      TimesheetPrefill(onLeave: true) =>
        'You’re on approved leave, so there’s nothing to log.',
      TimesheetPrefill(:final refusal?) when days.open.isNotEmpty =>
        '$refusal You can still log your last day.',
      TimesheetPrefill(refusal: _?, lastDay: null) when !canWork =>
        'Your internship isn’t active, so you can’t log new days.',
      TimesheetPrefill(:final refusal?) => refusal,
      _ => switch ((
        today: days.open.contains(days.today),
        yesterday: days.open.contains(days.yesterday),
      )) {
        (today: true, yesterday: true) => 'You can log today and yesterday.',
        (today: true, yesterday: false) => 'You can log today.',
        (today: false, yesterday: true) =>
          'Today is logged. You can still log yesterday.',
        (today: false, yesterday: false) => 'Today and yesterday are logged.',
      },
    };
