import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';

part 'named_task.freezed.dart';

/// A task as a timesheet or a monthly review names it: how far it was then,
/// and in a timesheet also what the intern wrote about it.
@freezed
abstract class NamedTask with _$NamedTask {
  const factory NamedTask({
    required String id,
    required String title,

    /// Null for one the app doesn't know.
    InternTaskStatus? status,
    String? remark,
  }) = _NamedTask;
}
