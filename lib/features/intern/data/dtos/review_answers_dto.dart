import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';

part 'review_answers_dto.freezed.dart';
part 'review_answers_dto.g.dart';

/// `task_remarks` of a monthly review: the rating and the three answers.
@freezed
abstract class ReviewAnswersDto with _$ReviewAnswersDto {
  const factory ReviewAnswersDto({
    @JsonKey(fromJson: intOrNull) int? rating,
    @JsonKey(fromJson: textOrNull) String? learnings,
    @JsonKey(fromJson: textOrNull) String? challengesFaced,
    @JsonKey(fromJson: textOrNull) String? nextMonthPlan,
  }) = _ReviewAnswersDto;

  const ReviewAnswersDto._();

  factory ReviewAnswersDto.fromJson(Map<String, dynamic> json) =>
      _$ReviewAnswersDtoFromJson(json);

  /// The text the backend makes of them for an intern who writes none
  /// (`_build_review_text`, `monthly_review/serializers.py`).
  String get asText => [
    if (learnings != null) 'Learnings: $learnings',
    if (challengesFaced != null) 'Challenges Faced: $challengesFaced',
    if (nextMonthPlan != null) 'Next Month Plan: $nextMonthPlan',
  ].join('\n\n');
}
