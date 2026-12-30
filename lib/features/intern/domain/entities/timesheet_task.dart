import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';

part 'timesheet_task.freezed.dart';

/// A task as a timesheet names it: how far it was that day, and what the
/// intern wrote about it.
@freezed
abstract class TimesheetTask with _$TimesheetTask {
  const factory TimesheetTask({
    required String id,
    required String title,

    /// Null for one the app doesn't know.
    InternTaskStatus? status,
    String? remark,
  }) = _TimesheetTask;
}
