import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task.dart';

part 'admin_task_dtos.freezed.dart';
part 'admin_task_dtos.g.dart';

String? _text(Object? value) {
  if (value == null) return null;
  final text = '$value'.trim();
  return text.isEmpty ? null : text;
}

int? _int(Object? value) =>
    value is num ? value.toInt() : int.tryParse('${value ?? ''}');

/// One row of `GET dashboard/task/` (and its `active/` and `inactive/`
/// lists): `TaskListSerializer` in `api/dashboard/task/dash_task_serializer.py`
/// on `dev`. Related records come by name.
@freezed
abstract class AdminTaskRowDto with _$AdminTaskRowDto {
  const factory AdminTaskRowDto({
    required String id,
    String? title,
    String? hashtag,
    bool? active,
    @JsonKey(fromJson: _int) int? karma,
    bool? variableKarma,
    @JsonKey(fromJson: _text) String? ig,
    @JsonKey(fromJson: _text) String? type,
    @JsonKey(fromJson: _text) String? level,
  }) = _AdminTaskRowDto;

  const AdminTaskRowDto._();

  factory AdminTaskRowDto.fromJson(Map<String, dynamic> json) =>
      _$AdminTaskRowDtoFromJson(json);

  AdminTaskRow toDomain() => AdminTaskRow(
    id: id,
    title: _text(title) ?? 'Untitled task',
    hashtag: _text(hashtag) ?? '',
    // The model's default.
    active: active ?? true,
    karma: karma,
    variableKarma: variableKarma ?? false,
    interestGroup: ig,
    type: type,
    level: level,
  );
}

/// `GET dashboard/task/<id>/`: `TaskModifySerializer`, the edit form's
/// shape. It has no `id`, and related records come as ids.
@freezed
abstract class AdminTaskDto with _$AdminTaskDto {
  const factory AdminTaskDto({
    String? title,
    String? hashtag,
    String? description,
    @JsonKey(fromJson: _int) int? karma,
    bool? active,
    bool? variableKarma,
    @JsonKey(fromJson: _int) int? usageCount,
    @JsonKey(fromJson: _text) String? ig,
    @JsonKey(fromJson: _text) String? type,
    @JsonKey(fromJson: _text) String? level,
  }) = _AdminTaskDto;

  const AdminTaskDto._();

  factory AdminTaskDto.fromJson(Map<String, dynamic> json) =>
      _$AdminTaskDtoFromJson(json);

  AdminTask toDomain(String id) => AdminTask(
    id: id,
    title: _text(title) ?? '',
    hashtag: _text(hashtag) ?? '',
    active: active ?? true,
    description: _text(description),
    karma: karma,
    variableKarma: variableKarma ?? false,
    usageCount: usageCount ?? 1,
    interestGroupId: ig,
    typeId: type,
    levelId: level,
  );
}
