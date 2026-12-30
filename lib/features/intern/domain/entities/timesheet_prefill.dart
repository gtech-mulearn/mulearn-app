import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_task_choice.dart';

part 'timesheet_prefill.freezed.dart';

/// What the backend has ready for a new timesheet, or why there can be none.
@freezed
abstract class TimesheetPrefill with _$TimesheetPrefill {
  const factory TimesheetPrefill({
    /// The open and handed-in tasks that are due this week, the first due
    /// first.
    @Default([]) List<TimesheetTaskChoice> tasks,

    /// On approved leave there is nothing to log, not even yesterday.
    @Default(false) bool onLeave,

    /// Why the intern can't log anything, in the backend's words: their
    /// internship ended, hasn't started or isn't active.
    String? refusal,

    /// The last day of an internship that ended.
    DateTime? lastDay,
  }) = _TimesheetPrefill;

  const TimesheetPrefill._();

  /// Whether [day], today or yesterday, can be logged. The last day of an
  /// internship can be, on the day after it.
  bool allows(DateTime day) => !onLeave && (refusal == null || day == lastDay);
}
