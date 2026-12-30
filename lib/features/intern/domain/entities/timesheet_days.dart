import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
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

    /// The day the intern was added to their first team; null when it isn't
    /// known.
    DateTime? addedOn,
  }) = _TimesheetDays;

  const TimesheetDays._();

  DateTime get yesterday => addDays(today, -1);

  /// The days that can be logged now, the latest first.
  List<DateTime> get open => [
    for (final day in [today, yesterday])
      if (!logged.contains(day) && (prefill?.allows(day) ?? true)) day,
  ];

  /// How [day] stands, of any month; [isLogged] is whether it has a
  /// timesheet.
  TimesheetDayState stateOf(DateTime day, {required bool isLogged}) {
    if (isLogged) return TimesheetDayState.logged;
    if (open.contains(day)) return TimesheetDayState.open;
    return _isMissed(day) ? TimesheetDayState.missed : TimesheetDayState.none;
  }

  bool _isMissed(DateTime day) {
    final first = addedOn;
    if (first == null || day.isBefore(first)) return false;
    if (!day.isBefore(today) || day.weekday > DateTime.friday) return false;
    // Without a last day it isn't known since when nothing is expected.
    return switch (prefill) {
      TimesheetPrefill(refusal: _?, lastDay: final last?) => !day.isAfter(last),
      TimesheetPrefill(refusal: _?) => false,
      _ => true,
    };
  }
}
