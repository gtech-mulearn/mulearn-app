import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/named_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_text.dart';

part 'timesheet_draft.freezed.dart';

/// A new timesheet, to be saved for [day].
@freezed
abstract class TimesheetDraft with _$TimesheetDraft {
  const factory TimesheetDraft({
    required DateTime day,
    required TimesheetText text,
    @Default([]) List<NamedTask> tasks,
  }) = _TimesheetDraft;

  const TimesheetDraft._();

  /// The backend's names of the fields besides those of [TimesheetText].
  static const dayField = 'entry_date';
  static const tasksField = 'task';

  /// Whether [sheet] is this draft, saved: the backend took it, but its
  /// answer got lost on the way.
  bool isSavedAs(InternTimesheet sheet) {
    final (named, stored) = (_said(tasks), _said(sheet.tasks));
    return sheet.day == day &&
        text.changedFrom(TimesheetText.of(sheet)).isEmpty &&
        named.length == stored.length &&
        named.containsAll(stored);
  }

  /// What [tasks] say, whatever their order. The backend keeps the title a
  /// task had.
  static Set<(String, InternTaskStatus?, String)> _said(
    List<NamedTask> tasks,
  ) => {
    for (final task in tasks) (task.id, task.status, task.remark?.trim() ?? ''),
  };
}
