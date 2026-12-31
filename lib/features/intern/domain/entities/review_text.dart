import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/features/intern/domain/entities/month_rating.dart';
import 'package:mulearn_app/features/intern/domain/entities/monthly_review.dart';

part 'review_text.freezed.dart';

/// What the intern says in a monthly review, as it was typed. The backend
/// adds the month, the team, the tasks and the leave.
@freezed
abstract class ReviewText with _$ReviewText {
  const factory ReviewText({
    MonthRating? rating,
    @Default('') String learnings,
    @Default('') String challenges,
    @Default('') String nextMonthPlan,
    @Default('') String ownWords,
    @Default('') String blockers,
    @Default('') String suggestions,
  }) = _ReviewText;

  const ReviewText._();

  /// What [review] says.
  factory ReviewText.of(MonthlyReview review) => ReviewText(
    rating: review.rating,
    learnings: review.learnings ?? '',
    challenges: review.challenges ?? '',
    nextMonthPlan: review.nextMonthPlan ?? '',
    ownWords: review.ownWords ?? '',
    blockers: review.blockers ?? '',
    suggestions: review.suggestions ?? '',
  );

  /// The backend's limits: of the intern's own words, and of each of the
  /// others.
  static const ownWordsMax = 5000;
  static const answerMax = 2000;

  /// The backend's names of the fields, which [problems] uses.
  static const ratingField = 'rating';
  static const learningsField = 'learnings';
  static const challengesField = 'challenges_faced';
  static const nextMonthPlanField = 'next_month_plan';
  static const ownWordsField = 'monthly_review';
  static const blockersField = 'blockers';
  static const suggestionsField = 'suggestions';

  /// The fields that make a review: one of them has to say something.
  static const aboutTheMonth = {
    learningsField,
    challengesField,
    nextMonthPlanField,
    ownWordsField,
  };

  /// Without the spaces around what was typed.
  ReviewText get trimmed => ReviewText(
    rating: rating,
    learnings: learnings.trim(),
    challenges: challenges.trim(),
    nextMonthPlan: nextMonthPlan.trim(),
    ownWords: ownWords.trim(),
    blockers: blockers.trim(),
    suggestions: suggestions.trim(),
  );

  /// What is wrong, by field. The backend checks the same.
  Map<String, String> get problems {
    final text = trimmed;
    final says = [
      text.learnings,
      text.challenges,
      text.nextMonthPlan,
      text.ownWords,
    ].any((part) => part.isNotEmpty);
    return {
      learningsField: ?_tooLong(text.learnings),
      challengesField: ?_tooLong(text.challenges),
      nextMonthPlanField: ?_tooLong(text.nextMonthPlan),
      if (!says)
        ownWordsField:
            'Write about your month, here or in one of the three '
            'fields above.',
      ownWordsField: ?_tooLong(text.ownWords, ownWordsMax),
      blockersField: ?_tooLong(text.blockers),
      suggestionsField: ?_tooLong(text.suggestions),
    };
  }

  static String? _tooLong(String text, [int max = answerMax]) =>
      text.runes.length > max
      ? 'Use at most ${formatCount(max)} characters.'
      : null;

  /// Whether [review] says the same.
  bool isIn(MonthlyReview review) => ReviewText.of(review) == trimmed;
}
