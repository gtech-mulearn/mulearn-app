import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paged_rows.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/intern/data/intern_repositories.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/monthly_review.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_month.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_text.dart';
import 'package:mulearn_app/features/intern/domain/repositories/reviews_repository.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reloading_actions.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reviews_providers.g.dart';

/// The intern's monthly reviews, page by page, the latest month first.
@Riverpod(retry: noRetry)
class InternReviewsController extends _$InternReviewsController
    with PagedRowsNotifier<MonthlyReview> {
  @override
  Future<PagedRows<MonthlyReview>> build() {
    ref
      ..keepRecent()
      ..watch(reviewsRepositoryProvider);
    return loadRows();
  }

  @override
  Future<InternPage<MonthlyReview>> fetchPage(int pageIndex) =>
      ref.read(reviewsRepositoryProvider).list(pageIndex: pageIndex);

  @override
  Object idOf(MonthlyReview row) => row.id;
}

/// One review, fresh from the backend.
@Riverpod(retry: noRetry)
Future<MonthlyReview> internReview(Ref ref, String id) =>
    ref.watch(reviewsRepositoryProvider).get(id);

/// The month that can be reviewed now, or else the next one.
@Riverpod(retry: noRetry)
Future<ReviewMonth> reviewMonth(Ref ref) {
  ref
    ..keepRecent()
    // It opens on one day and closes on another.
    ..watch(indiaTodayProvider);
  return ref.watch(reviewsRepositoryProvider).month();
}

/// What the form for a review starts from: its month, and the review that
/// was sent for it, if there is one.
typedef ReviewStart = ({ReviewMonth month, MonthlyReview? review});

/// The month and the review for the form, as they are now: the fields are
/// filled in only once.
@Riverpod(retry: noRetry)
Future<ReviewStart> reviewForm(Ref ref) async {
  final month = await ref.watch(reviewMonthProvider.future);
  final id = month.reviewId;
  return (
    month: month,
    review: id == null
        ? null
        : await ref.watch(internReviewProvider(id).future),
  );
}

/// Sends reviews and changes them.
@riverpod
class ReviewActions extends _$ReviewActions with ReloadingActions {
  @override
  void build() {}

  /// Loads everything about the reviews again.
  @override
  void reload() => ref
    ..invalidate(internReviewsControllerProvider)
    ..invalidate(internReviewProvider)
    ..invalidate(reviewMonthProvider);

  /// Sends the review of the month that is open, or one in the place of a
  /// review that was rejected.
  Future<void> send(ReviewText text) =>
      _save(text, (reviews) => reviews.send(text));

  /// Changes a review that is pending.
  Future<void> change(String id, ReviewText text) =>
      _save(text, (reviews) => reviews.change(id, text));

  Future<void> _save(
    ReviewText text,
    Future<void> Function(ReviewsRepository reviews) call,
  ) => thenReload(() async {
    final reviews = ref.read(reviewsRepositoryProvider);
    try {
      await call(reviews);
    } on ApiException catch (e) {
      // A review was sent already, or was decided on. This very text can be
      // in it, with only the answer lost.
      final refused = e.statusCode == 400 || e.statusCode == 409;
      if (!refused || e.fieldErrors.isNotEmpty) rethrow;
      if (!await _isSaved(reviews, text)) rethrow;
    }
  });

  /// Whether the latest review the backend has says [text], and wasn't sent
  /// back for that. Not if that can't be found out.
  static Future<bool> _isSaved(
    ReviewsRepository reviews,
    ReviewText text,
  ) async {
    try {
      final latest = (await reviews.list(pageIndex: 1)).items.firstOrNull;
      return latest != null &&
          latest.status != ReviewStatus.rejected &&
          text.isIn(latest);
    } on ApiException {
      return false;
    }
  }
}
