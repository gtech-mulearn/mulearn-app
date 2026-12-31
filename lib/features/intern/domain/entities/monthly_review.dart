import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';
import 'package:mulearn_app/features/intern/domain/entities/month_rating.dart';
import 'package:mulearn_app/features/intern/domain/entities/named_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_status.dart';

part 'monthly_review.freezed.dart';

/// The signed-in intern's look back at a month. Their Lead, or an admin,
/// decides on it.
@freezed
abstract class MonthlyReview with _$MonthlyReview {
  const factory MonthlyReview({
    required String id,

    /// The first day of the month it is about.
    required DateTime month,
    MonthRating? rating,
    String? learnings,
    String? challenges,
    String? nextMonthPlan,

    /// The month in the intern's own words. Null when they only gave the
    /// three answers above.
    String? ownWords,
    String? blockers,
    String? suggestions,

    /// Null for one the app doesn't know.
    ReviewStatus? status,

    /// What whoever decided wrote about it.
    String? reviewNote,
    String? reviewedByName,
    DateTime? reviewedAt,

    /// The team it was sent from. Null for one from before there were teams.
    InternTeam? team,

    /// How many days of the month were approved leave.
    @Default(0) int leaveDays,

    /// The tasks due that month that were done or handed in when it was last
    /// saved.
    @Default([]) List<NamedTask> tasks,
    DateTime? createdAt,

    /// When it was changed or decided on last.
    DateTime? updatedAt,
  }) = _MonthlyReview;
}
