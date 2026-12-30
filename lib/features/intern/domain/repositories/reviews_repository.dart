import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/monthly_review.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_month.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_text.dart';

/// The signed-in intern's monthly reviews. Throws an `ApiException` on
/// failure.
abstract interface class ReviewsRepository {
  /// The month that can be reviewed now, or else the next one.
  Future<ReviewMonth> month();

  /// The reviews, the latest month first, from every team the intern was in.
  Future<InternPage<MonthlyReview>> list({required int pageIndex});

  /// One review. An `ApiException` of the kind `notFound` when there is no
  /// such one, or it belongs to someone else.
  Future<MonthlyReview> get(String id);

  /// Sends the review of the month that is open: its first one, or one in
  /// the place of a review that was rejected. An `ApiException` with status
  /// 409 when there is another one already.
  Future<void> send(ReviewText text);

  /// Changes a review that is pending, as long as its month is open.
  Future<void> change(String id, ReviewText text);
}
