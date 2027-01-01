import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_team_dto.dart';
import 'package:mulearn_app/features/intern/data/dtos/task_appraisal_dto.dart';
import 'package:mulearn_app/features/intern/domain/entities/appraisal_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_complexity.dart';

part 'intern_task_dto.freezed.dart';
part 'intern_task_dto.g.dart';

/// A task as the intern gets it (`InternTaskSerializer`,
/// `tasks/serializers.py`).
///
/// `is_locked` is left out on purpose: it is about what the Lead can still
/// change, and stays true after they sent a task back to the intern.
@freezed
abstract class InternTaskDto with _$InternTaskDto {
  const factory InternTaskDto({
    required String id,
    @JsonKey(fromJson: textOrNull) String? title,
    @JsonKey(fromJson: textOrNull) String? description,
    @JsonKey(fromJson: textOrNull) String? acceptanceCriteria,
    @JsonKey(fromJson: textOrNull) String? hashtag,
    @JsonKey(fromJson: textOrNull) String? category,
    @JsonKey(fromJson: textOrNull) String? complexity,
    @JsonKey(fromJson: textOrNull) String? status,
    @JsonKey(fromJson: tryParseDay) DateTime? deadline,
    InternTeamDto? team,
    @JsonKey(fromJson: textOrNull) String? remark,
    @JsonKey(fromJson: textOrNull) String? createdByName,
    @JsonKey(fromJson: instantOrNull) DateTime? createdAt,
    @JsonKey(fromJson: instantOrNull) DateTime? updatedAt,
    @JsonKey(fromJson: textOrNull) String? outputLink,
    @JsonKey(fromJson: instantOrNull) DateTime? submittedAt,
    @JsonKey(fromJson: intOrNull) int? daysLate,
    @JsonKey(fromJson: textOrNull) String? lateReason,

    /// ACCEPTED or NOT_ACCEPTED.
    @JsonKey(fromJson: textOrNull) String? lateReasonStatus,
    @JsonKey(fromJson: isTrue) @Default(false) bool lateReasonRequired,
    @JsonKey(fromJson: isTrue) @Default(false) bool isVerified,
    @JsonKey(fromJson: textOrNull) String? appraisalStatus,
    @JsonKey(fromJson: intOrNull) int? pendingKarma,
    @JsonKey(fromJson: intOrNull) int? karmaAwarded,
    TaskAppraisalDto? appraisal,
  }) = _InternTaskDto;

  const InternTaskDto._();

  factory InternTaskDto.fromJson(Map<String, dynamic> json) =>
      _$InternTaskDtoFromJson(json);

  InternTask toDomain() => InternTask(
    id: id,
    title: title ?? 'Untitled task',
    description: description,
    acceptanceCriteria: acceptanceCriteria,
    hashtag: hashtag,
    category: category,
    complexity: TaskComplexity.fromWire(complexity),
    status: InternTaskStatus.fromWire(status),
    deadline: deadline,
    team: team?.toDomain(),
    remark: remark,
    createdByName: createdByName,
    createdAt: createdAt,
    updatedAt: updatedAt,
    outputLink: outputLink,
    submittedAt: submittedAt,
    daysLate: daysLate ?? 0,
    lateReason: lateReason,
    lateReasonAccepted: switch (lateReasonStatus) {
      'ACCEPTED' => true,
      'NOT_ACCEPTED' => false,
      _ => null,
    },
    lateReasonRequired: lateReasonRequired,
    isVerified: isVerified,
    appraisalStatus: appraisalStatus == null
        ? null
        // One the app doesn't know is an appraisal under way, too.
        : AppraisalStatus.fromWire(appraisalStatus) ?? AppraisalStatus.pending,
    pendingKarma: pendingKarma,
    karmaAwarded: karmaAwarded ?? 0,
    appraisal: appraisal?.toDomain(),
  );
}
