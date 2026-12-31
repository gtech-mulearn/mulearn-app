import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_day_state.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_prefill.dart';

part 'timesheet_days.freezed.dart';

/// Where the intern stands with their daily timesheets. The backend takes one
/// for today and for yesterday, nothing older.
@freezed
abstract class TimesheetDays with _$TimesheetDays {
  const factory TimesheetDays({
    /// The day it is in India.
    required DateTime today,

    /// The logged days of the month it is today, and of the one it was
    /// yesterday.
    required Set<DateTime> logged,

    /// Null while it isn't known: then the backend decides what can be
    /// logged.
    TimesheetPrefill? prefill,

    /// The intern's approved leave; null while it isn't known.
    List<InternLeave>? leave,

    /// The day the intern was added to their first team; null when it isn't
    /// known.
    DateTime? addedOn,
  }) = _TimesheetDays;

  const TimesheetDays._();

  DateTime get yesterday => addDays(today, -1);

  /// The days to log now, the latest first.
  List<DateTime> get open => [
    for (final day in [today, yesterday])
      if (!logged.contains(day) &&
          leaveOn(day) == null &&
          (prefill?.allows(day) ?? true))
        day,
  ];

  /// The months, by their first day, with the days that can be logged on
  /// [today].
  static Set<DateTime> openMonths(DateTime today) => {
    firstOfMonth(today),
    firstOfMonth(addDays(today, -1)),
  };

  /// Whether the intern still has to log today. Weekends count when they are
  /// logged, but nobody has to. Not while it isn't known what can be logged.
  bool get isTodayDue =>
      prefill != null &&
      today.weekday <= DateTime.friday &&
      open.contains(today);

  /// The approved leave [day] is part of.
  InternLeave? leaveOn(DateTime day) =>
      leave?.where((leave) => leave.givesOff(day)).firstOrNull;

  /// How [day] stands, of any month; [isLogged] is whether it has a
  /// timesheet.
  TimesheetDayState stateOf(DateTime day, {required bool isLogged}) {
    if (isLogged) return TimesheetDayState.logged;
    if (open.contains(day)) return TimesheetDayState.open;
    if (leaveOn(day) != null) return TimesheetDayState.onLeave;
    return _isMissed(day) ? TimesheetDayState.missed : TimesheetDayState.none;
  }

  bool _isMissed(DateTime day) {
    final first = addedOn;
    if (first == null || day.isBefore(first)) return false;
    // It can have been leave.
    if (leave == null) return false;
    if (!day.isBefore(today) || day.weekday > DateTime.friday) return false;
    // Without a last day it isn't known since when nothing is expected.
    return switch (prefill) {
      TimesheetPrefill(refusal: _?, lastDay: final last?) => !day.isAfter(last),
      TimesheetPrefill(refusal: _?) => false,
      _ => true,
    };
  }
}
