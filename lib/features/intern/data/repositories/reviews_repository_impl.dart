import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/features/intern/data/datasources/reviews_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/data/dtos/monthly_review_dto.dart';
import 'package:mulearn_app/features/intern/data/dtos/review_month_dto.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_calls.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/monthly_review.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_month.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_text.dart';
import 'package:mulearn_app/features/intern/domain/repositories/reviews_repository.dart';

class ReviewsRepositoryImpl implements ReviewsRepository {
  const ReviewsRepositoryImpl(this._remote);

  final ReviewsRemoteDataSource _remote;

  @override
  Future<ReviewMonth> month() => internCall(
    () async =>
        ReviewMonthDto.fromJson(await _remote.fetchPrefill()).toDomain(),
  );

  @override
  Future<InternPage<MonthlyReview>> list({required int pageIndex}) =>
      internCall(
        () async => internPage(
          // The latest month comes first by itself, and there is one review
          // a month: rows can't move between pages.
          await _remote.fetchPage(PageIndexPaging.query(pageIndex)),
          (json) => MonthlyReviewDto.fromJson(json).toDomain(),
          what: 'monthly review',
        ),
      );

  @override
  Future<MonthlyReview> get(String id) => internItem(
    () async =>
        MonthlyReviewDto.fromJson(await _remote.fetchOne(id)).toDomain(),
  );

  @override
  Future<void> send(ReviewText text) =>
      internCall(() => _remote.create(_body(text)));

  @override
  Future<void> change(String id, ReviewText text) =>
      internCall(() => _remote.change(id, _body(text)));

  /// The review as a whole: null takes away what was there. Without the
  /// intern's own words the backend makes a text of the answers.
  static Map<String, Object?> _body(ReviewText text) => {
    ReviewText.ratingField: text.rating?.wire,
    ReviewText.learningsField: textOrNull(text.learnings),
    ReviewText.challengesField: textOrNull(text.challenges),
    ReviewText.nextMonthPlanField: textOrNull(text.nextMonthPlan),
    ReviewText.ownWordsField: textOrNull(text.ownWords),
    ReviewText.blockersField: textOrNull(text.blockers),
    ReviewText.suggestionsField: textOrNull(text.suggestions),
  };
}
