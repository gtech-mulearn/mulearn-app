import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/named_task.dart';

part 'named_task_dto.freezed.dart';
part 'named_task_dto.g.dart';

/// A task that something names: `{task_id, title, status, remark}` inside a
/// timesheet, `{task_id, title, final_status, …}` inside a monthly review, and
/// `{task_id, title, status, …}` in what a new review starts from.
@freezed
abstract class NamedTaskDto with _$NamedTaskDto {
  const factory NamedTaskDto({
    @JsonKey(fromJson: textOrNull) String? taskId,
    @JsonKey(fromJson: textOrNull) String? title,
    @JsonKey(fromJson: textOrNull) String? status,
    @JsonKey(fromJson: textOrNull) String? finalStatus,
    @JsonKey(fromJson: textOrNull) String? remark,
  }) = _NamedTaskDto;

  const NamedTaskDto._();

  factory NamedTaskDto.fromJson(Map<String, dynamic> json) =>
      _$NamedTaskDtoFromJson(json);

  NamedTask toDomain() => NamedTask(
    id: taskId ?? '',
    title: title ?? 'Untitled task',
    status: InternTaskStatus.fromWire(status ?? finalStatus),
    remark: remark,
  );
}
