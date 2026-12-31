import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_team_dto.dart';
import 'package:mulearn_app/features/intern/data/dtos/named_task_dto.dart';
import 'package:mulearn_app/features/intern/data/dtos/review_answers_dto.dart';
import 'package:mulearn_app/features/intern/domain/entities/month_rating.dart';
import 'package:mulearn_app/features/intern/domain/entities/monthly_review.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_status.dart';

part 'monthly_review_dto.freezed.dart';
part 'monthly_review_dto.g.dart';

/// A monthly review as the intern gets it
/// (`InternMonthlyReviewHistorySerializer`, `monthly_review/serializers.py`).
@freezed
abstract class MonthlyReviewDto with _$MonthlyReviewDto {
  const factory MonthlyReviewDto({
    required String id,
    required int year,
    required int month,
    @JsonKey(fromJson: textOrNull) String? monthlyReview,

    /// A stored object, or null.
    ReviewAnswersDto? taskRemarks,
    @JsonKey(fromJson: textOrNull) String? blockers,
    @JsonKey(fromJson: textOrNull) String? suggestions,
    String? status,
    @JsonKey(fromJson: textOrNull) String? reviewNote,
    @JsonKey(fromJson: personName) String? reviewedBy,
    @JsonKey(fromJson: instantOrNull) DateTime? reviewedAt,
    InternTeamDto? team,
    @JsonKey(fromJson: intOrNull) int? leaveDays,

    /// A stored list, or null.
    @JsonKey(fromJson: objectsIn)
    @Default(<Map<String, dynamic>>[])
    List<Map<String, dynamic>> tasksCompleted,
    @JsonKey(fromJson: instantOrNull) DateTime? createdAt,
    @JsonKey(fromJson: instantOrNull) DateTime? updatedAt,
  }) = _MonthlyReviewDto;

  const MonthlyReviewDto._();

  factory MonthlyReviewDto.fromJson(Map<String, dynamic> json) =>
      _$MonthlyReviewDtoFromJson(json);

  MonthlyReview toDomain() => MonthlyReview(
    id: id,
    month: DateTime(year, month),
    rating: MonthRating.fromWire(taskRemarks?.rating),
    learnings: taskRemarks?.learnings,
    challenges: taskRemarks?.challengesFaced,
    nextMonthPlan: taskRemarks?.nextMonthPlan,
    // The answers are shown as such: not once more as a text.
    ownWords: monthlyReview == taskRemarks?.asText ? null : monthlyReview,
    blockers: blockers,
    suggestions: suggestions,
    status: ReviewStatus.fromWire(status),
    reviewNote: reviewNote,
    reviewedByName: reviewedBy,
    reviewedAt: reviewedAt,
    team: team?.toDomain(),
    leaveDays: leaveDays ?? 0,
    tasks: [
      for (final json in tasksCompleted) NamedTaskDto.fromJson(json).toDomain(),
    ],
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}
