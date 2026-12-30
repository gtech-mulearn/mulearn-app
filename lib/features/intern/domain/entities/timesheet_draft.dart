import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_text.dart';

part 'timesheet_draft.freezed.dart';

/// A new timesheet, to be saved for [day].
@freezed
abstract class TimesheetDraft with _$TimesheetDraft {
  const factory TimesheetDraft({
    required DateTime day,
    required TimesheetText text,
    @Default([]) List<TimesheetTask> tasks,
  }) = _TimesheetDraft;

  const TimesheetDraft._();

  /// The backend's names of the fields besides those of [TimesheetText].
  static const dayField = 'entry_date';
  static const tasksField = 'task';

  /// Whether [sheet] is this draft, saved: the backend took it, but its
  /// answer got lost on the way.
  bool isSavedAs(InternTimesheet sheet) =>
      sheet.day == day &&
      text.changedFrom(TimesheetText.of(sheet)).isEmpty &&
      _ids(sheet.tasks) == _ids(tasks);

  static String _ids(List<TimesheetTask> tasks) =>
      ([for (final task in tasks) task.id]..sort()).join(' ');
}
