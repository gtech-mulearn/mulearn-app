import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_task.dart';

part 'intern_timesheet.freezed.dart';

/// What the signed-in intern did on one day, as they logged it. It counts at
/// once: nobody approves it.
@freezed
abstract class InternTimesheet with _$InternTimesheet {
  const factory InternTimesheet({
    required String id,

    /// The day it is about, in India.
    required DateTime day,
    required double hours,
    required String description,

    /// The tasks worked on, as they were that day.
    @Default([]) List<TimesheetTask> tasks,
    String? blockers,
    String? endOfDayNote,

    /// Why it was changed last; null when it never was.
    String? editReason,

    /// What the Lead wrote about it.
    String? reviewNote,
    String? reviewedByName,
    DateTime? reviewedAt,

    /// The team it was logged in: also an earlier one. Null for one from
    /// before there were teams.
    InternTeam? team,

    /// Whether that is the team the intern is in now.
    @Default(true) bool isCurrentTeam,
    DateTime? createdAt,
  }) = _InternTimesheet;

  const InternTimesheet._();

  /// How many days after its own a timesheet can still be changed (the
  /// backend's `TIMESHEET_EDIT_GRACE_DAYS`).
  static const editDays = 2;

  /// The last day on which it can be changed.
  DateTime get editableUntil => addDays(day, editDays);

  bool isEditable(DateTime today) => !today.isAfter(editableUntil);
}
