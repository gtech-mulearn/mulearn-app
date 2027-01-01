import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/data/dtos/named_task_dto.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_month.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_status.dart';

part 'review_month_dto.freezed.dart';
part 'review_month_dto.g.dart';

/// What a review starts from (`InternMonthlyReviewPrefillAPI`,
/// `monthly_review/monthly_review_views.py`).
@freezed
abstract class ReviewMonthDto with _$ReviewMonthDto {
  const factory ReviewMonthDto({
    required int year,
    required int month,
    @JsonKey(fromJson: tryParseDay) DateTime? opensOn,
    @JsonKey(fromJson: tryParseDay) DateTime? closesOn,
    @JsonKey(fromJson: isTrue) @Default(false) bool windowOpen,

    /// `{id, status, review_note}`, or null.
    Map<String, dynamic>? existingReview,
    @JsonKey(fromJson: intOrNull) int? leaveDays,
    @JsonKey(fromJson: objectsIn)
    @Default(<Map<String, dynamic>>[])
    List<Map<String, dynamic>> tasks,
  }) = _ReviewMonthDto;

  const ReviewMonthDto._();

  factory ReviewMonthDto.fromJson(Map<String, dynamic> json) =>
      _$ReviewMonthDtoFromJson(json);

  /// Throws a [FormatException] without the days on which it is open.
  ReviewMonth toDomain() => ReviewMonth(
    month: DateTime(year, month),
    opensOn: opensOn ?? (throw const FormatException('It never opens')),
    closesOn: closesOn ?? (throw const FormatException('It never closes')),
    isOpen: windowOpen,
    reviewId: textOrNull(existingReview?['id']),
    status: ReviewStatus.fromWire(textOrNull(existingReview?['status'])),
    reviewNote: textOrNull(existingReview?['review_note']),
    leaveDays: leaveDays ?? 0,
    tasks: [for (final json in tasks) NamedTaskDto.fromJson(json).toDomain()],
  );
}
