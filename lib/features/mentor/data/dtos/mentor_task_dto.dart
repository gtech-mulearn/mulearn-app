import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';
import 'package:mulearn_app/features/mentor/domain/entities/task_request_status.dart';

part 'mentor_task_dto.freezed.dart';
part 'mentor_task_dto.g.dart';

String? _text(Object? value) {
  if (value == null) return null;
  final text = '$value'.trim();
  return text.isEmpty ? null : text;
}

int? _int(Object? value) =>
    value is num ? value.toInt() : int.tryParse('${value ?? ''}');

DateTime? _date(Object? value) => DateTime.tryParse('${value ?? ''}')?.toUtc();

/// A row of `GET mentor/tasks/`, and `GET mentor/tasks/<id>/`, which has the
/// same fields (`MentorTaskListSerializer`). The group, type and level come
/// by name.
@freezed
abstract class MentorTaskDto with _$MentorTaskDto {
  const factory MentorTaskDto({
    required String id,
    @JsonKey(fromJson: _text) String? title,
    @JsonKey(fromJson: _text) String? hashtag,
    @JsonKey(fromJson: _text) String? description,
    @JsonKey(fromJson: _int) int? karma,
    @JsonKey(fromJson: _int) int? bonusKarma,
    @JsonKey(fromJson: _date) DateTime? bonusTime,
    bool? variableKarma,
    @JsonKey(fromJson: _int) int? usageCount,
    @JsonKey(fromJson: _text) String? ig,
    @JsonKey(fromJson: _text) String? type,
    @JsonKey(fromJson: _text) String? level,
    @JsonKey(fromJson: _text) String? approvalStatus,
    @JsonKey(fromJson: _text) String? rejectionReason,
    @JsonKey(fromJson: _date) DateTime? createdAt,
    @JsonKey(fromJson: _date) DateTime? reviewedAt,
    bool? active,

    /// `[{id, name, code}]`.
    List<dynamic>? skills,
  }) = _MentorTaskDto;

  const MentorTaskDto._();

  factory MentorTaskDto.fromJson(Map<String, dynamic> json) =>
      _$MentorTaskDtoFromJson(json);

  MentorTask toDomain() => MentorTask(
    id: id,
    title: title ?? 'Untitled task',
    hashtag: hashtag ?? '',
    status: TaskRequestStatus.fromWire(approvalStatus),
    description: description,
    karma: karma,
    bonusKarma: bonusKarma,
    bonusUntil: bonusTime,
    variableKarma: variableKarma ?? false,
    // The model's default.
    usageCount: usageCount ?? 1,
    interestGroup: ig,
    type: type,
    level: level,
    skills: [
      for (final skill in skills ?? const <dynamic>[])
        if (skill case {'id': final String id, 'name': final String name})
          (id: id, name: name),
    ],
    reviewerNote: rejectionReason,
    createdAt: createdAt,
    reviewedAt: reviewedAt,
    active: active ?? false,
  );
}
