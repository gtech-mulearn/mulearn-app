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
      ..watch(reviewsRepositoryProvider)
      // The month above the list does, and both have to say the same.
      ..watch(indiaTodayProvider);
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

  /// Sends the review of [month], the one that is open, or one in the place
  /// of a review of it that was rejected.
  Future<void> send(DateTime month, ReviewText text) {
    final reviews = ref.read(reviewsRepositoryProvider);
    return thenReload(
      () => reviews.send(text),
      isDone: () async {
        final latest = await reviews.list(pageIndex: 1);
        return latest.items.any(
          (review) => review.month == month && _isSent(text, review),
        );
      },
    );
  }

  /// Changes a review that is pending.
  Future<void> change(String id, ReviewText text) {
    final reviews = ref.read(reviewsRepositoryProvider);
    return thenReload(
      () => reviews.change(id, text),
      isDone: () async => _isSent(text, await reviews.get(id)),
    );
  }

  /// Whether [review] says [text], and wasn't sent back for that.
  static bool _isSent(ReviewText text, MonthlyReview review) =>
      review.status != ReviewStatus.rejected && text.isIn(review);
}
