import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_complexity.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_rating.dart';

part 'task_appraisal.freezed.dart';

/// What the Appraiser decided about a task, and how its karma came out.
@freezed
abstract class TaskAppraisal with _$TaskAppraisal {
  const factory TaskAppraisal({
    required int karma,
    TaskRating? rating,

    /// The Appraiser may set another one than the Lead did.
    TaskComplexity? complexity,
    @Default(0) int daysLate,

    /// How many percent were taken off for that. None if the reason for the
    /// delay was accepted.
    @Default(0) int lateCut,

    /// Why the Appraiser changed what the Lead suggested, if they did.
    String? adjustmentReason,
    DateTime? appraisedAt,
  }) = _TaskAppraisal;
}
