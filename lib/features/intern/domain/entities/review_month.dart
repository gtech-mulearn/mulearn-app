import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/domain/entities/monthly_review.dart';
import 'package:mulearn_app/features/intern/domain/entities/named_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_status.dart';

part 'review_month.freezed.dart';

/// The month whose review is due, or the next one that will be, and how far
/// the intern is with it.
@freezed
abstract class ReviewMonth with _$ReviewMonth {
  const factory ReviewMonth({
    /// The month, by its first day.
    required DateTime month,

    /// The first and the last day in India on which its review can be sent:
    /// around the end of the month.
    required DateTime opensOn,
    required DateTime closesOn,

    /// Whether it can be sent now.
    required bool isOpen,

    /// The review the intern sent for it. Null while there is none.
    String? reviewId,

    /// What became of that one. Null for a status the app doesn't know.
    ReviewStatus? status,

    /// What the Lead wrote about it.
    String? reviewNote,

    /// How many of the month's days up to now were approved leave.
    @Default(0) int leaveDays,

    /// The tasks due in the month, the first due first.
    @Default([]) List<NamedTask> tasks,
  }) = _ReviewMonth;

  const ReviewMonth._();

  /// Whether the intern can write the review now, or change the one they
  /// sent.
  bool get canWrite => isOpen && (reviewId == null || _isOpenFor(status));

  /// Whether the intern has to write the review now, or write it again. Not
  /// after its last day, which can be over since this was loaded.
  bool isDueOn(DateTime today) =>
      canWrite && status != ReviewStatus.pending && !today.isAfter(closesOn);

  /// Whether [review] is the one of this month and can still be changed, or
  /// sent again.
  bool canChange(MonthlyReview review) =>
      isOpen && review.id == reviewId && _isOpenFor(review.status);

  /// The month before, if it is too late for its review now and none of the
  /// latest [reviews] is for it. Null for someone who wasn't there yet when
  /// it began: they were added on [addedOn].
  DateTime? missedBefore(
    Iterable<MonthlyReview> reviews, {
    required DateTime addedOn,
  }) {
    final before = firstOfMonth(addDays(month, -1));
    final isMissed =
        !isOpen &&
        addedOn.isBefore(before) &&
        reviews.every((review) => review.month != before);
    return isMissed ? before : null;
  }

  /// An approved review stays as it is.
  static bool _isOpenFor(ReviewStatus? status) =>
      status == ReviewStatus.pending || status == ReviewStatus.rejected;
}
