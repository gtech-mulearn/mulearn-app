import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_task.dart';

part 'timesheet_task_dto.freezed.dart';
part 'timesheet_task_dto.g.dart';

/// A task inside a timesheet: `{task_id, title, status, remark}`, as they
/// were that day.
@freezed
abstract class TimesheetTaskDto with _$TimesheetTaskDto {
  const factory TimesheetTaskDto({
    @JsonKey(fromJson: textOrNull) String? taskId,
    @JsonKey(fromJson: textOrNull) String? title,
    @JsonKey(fromJson: textOrNull) String? status,
    @JsonKey(fromJson: textOrNull) String? remark,
  }) = _TimesheetTaskDto;

  const TimesheetTaskDto._();

  factory TimesheetTaskDto.fromJson(Map<String, dynamic> json) =>
      _$TimesheetTaskDtoFromJson(json);

  TimesheetTask toDomain() => TimesheetTask(
    id: taskId ?? '',
    title: title ?? 'Untitled task',
    status: InternTaskStatus.fromWire(status),
    remark: remark,
  );
}
