import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_day_state.dart';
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

/// What the intern can log now, or why there is nothing to log. [readOnly] is
/// why they can't add anything at all, if they can't.
String timesheetStanding(TimesheetDays days, {required String? readOnly}) =>
    switch (days.prefill) {
      TimesheetPrefill(onLeave: true) => _nothingOnLeave,
      TimesheetPrefill(:final refusal?) when days.open.isNotEmpty =>
        '$refusal You can still log your last day.',
      TimesheetPrefill(:final refusal?) =>
        '${readOnly ?? refusal} You can’t log days now.',
      _ => switch ((_recent(days, days.today), _recent(days, days.yesterday))) {
        (TimesheetDayState.open, TimesheetDayState.open) =>
          'You can log today and yesterday.',
        (TimesheetDayState.open, _) => 'You can log today.',
        (TimesheetDayState.logged, TimesheetDayState.open) =>
          'Today is logged. You can still log yesterday.',
        (TimesheetDayState.logged, TimesheetDayState.logged) =>
          'Today and yesterday are logged.',
        (TimesheetDayState.logged, _) => 'Today is logged.',
        (_, TimesheetDayState.open) =>
          'You’re on leave today. You can still log yesterday.',
        _ => _nothingOnLeave,
      },
    };

const _nothingOnLeave = 'You’re on approved leave, so there’s nothing to log.';

/// What the workspace's home says about [days]. Null when nothing is to be
/// logged today. Weekends count when they are logged, but nobody has to.
String? timesheetDueLabel(TimesheetDays days) =>
    days.today.weekday <= DateTime.friday && days.open.contains(days.today)
    ? 'Log today'
    : null;

/// How [day], today or yesterday, stands.
TimesheetDayState _recent(TimesheetDays days, DateTime day) =>
    days.stateOf(day, isLogged: days.logged.contains(day));
