import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_appraisal.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_complexity.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_rating.dart';

part 'task_appraisal_dto.freezed.dart';
part 'task_appraisal_dto.g.dart';

/// `appraisal` of an intern's task (`tasks/karma_fields.py`): only once the
/// Appraiser approved it.
@freezed
abstract class TaskAppraisalDto with _$TaskAppraisalDto {
  const factory TaskAppraisalDto({
    @JsonKey(fromJson: intOrNull) int? karma,
    @JsonKey(fromJson: textOrNull) String? rating,
    @JsonKey(fromJson: textOrNull) String? complexity,
    @JsonKey(fromJson: intOrNull) int? daysLate,
    @JsonKey(fromJson: intOrNull) int? lateCut,
    @JsonKey(fromJson: isTrue) @Default(false) bool isAdjusted,
    @JsonKey(fromJson: textOrNull) String? adjustmentReason,
    @JsonKey(fromJson: instantOrNull) DateTime? appraisedAt,
  }) = _TaskAppraisalDto;

  const TaskAppraisalDto._();

  factory TaskAppraisalDto.fromJson(Map<String, dynamic> json) =>
      _$TaskAppraisalDtoFromJson(json);

  TaskAppraisal toDomain() => TaskAppraisal(
    karma: karma ?? 0,
    rating: TaskRating.fromWire(rating),
    complexity: TaskComplexity.fromWire(complexity),
    daysLate: daysLate ?? 0,
    lateCut: lateCut ?? 0,
    adjustmentReason: isAdjusted ? adjustmentReason : null,
    appraisedAt: appraisedAt,
  );
}
