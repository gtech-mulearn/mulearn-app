import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/intern/domain/entities/month_rating.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_month.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_text.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/status_look.dart';

String monthRatingLabel(MonthRating rating) => switch (rating) {
  MonthRating.excellent => 'Excellent',
  MonthRating.good => 'Good',
  MonthRating.satisfactory => 'Satisfactory',
  MonthRating.challenging => 'Challenging',
  MonthRating.veryChallenging => 'Very challenging',
};

/// What a text in the review of [month] is about, above it in the form and
/// on the review's page. [field] is one of [ReviewText]'s.
String reviewTextLabel(String field, DateTime month) => switch (field) {
  ReviewText.learningsField => 'What you learned',
  ReviewText.challengesField => 'What was difficult',
  // The review is often written in that month already.
  ReviewText.nextMonthPlanField =>
    'Your plan for ${formatMonth(DateTime(month.year, month.month + 1))}',
  ReviewText.blockersField => 'What held you up',
  ReviewText.suggestionsField => 'Suggestions',
  _ => 'Your month in your own words',
};

/// What became of a review, in words.
String reviewStatusLabel(ReviewStatus status) => switch (status) {
  ReviewStatus.pending => 'Waiting for approval',
  ReviewStatus.approved => 'Approved',
  ReviewStatus.rejected => 'Not approved',
};

/// Null is a status the app doesn't know.
StatusLook reviewStatusLook(ReviewStatus? status) => switch (status) {
  ReviewStatus.pending => waitingLook,
  ReviewStatus.approved => approvedLook,
  ReviewStatus.rejected => refusedLook,
  null => (
    icon: LucideIcons.fileText,
    tone: MuFeedTone.neutral,
    pill: MuPillTone.neutral,
  ),
};

/// What happens next with a review that was sent, or what it needs. [until]
/// is the last day on which the intern can change it or send it again; null
/// when they can't. Null when the status says it all.
String? reviewNextStep(ReviewStatus? status, {required DateTime? until}) =>
    switch (status) {
      ReviewStatus.pending when until != null =>
        'Your Lead or an admin decides on it. Until then you can change it, up '
            'to the end of ${formatDay(until)}.',
      ReviewStatus.pending =>
        'Your Lead or an admin decides on it. It can’t be changed any more.',
      ReviewStatus.rejected when until != null =>
        'You can change it and send it again until the end of '
            '${formatDay(until)}.',
      ReviewStatus.rejected => 'It can’t be sent again any more.',
      ReviewStatus.approved || null => null,
    };

/// What there is to do about the review of [month]. Null when its status says
/// it all. [readOnly] is why the intern can't send any, if they can't.
String? reviewMonthNote(ReviewMonth month, {required String? readOnly}) {
  if (month.reviewId != null) {
    return reviewNextStep(
      month.status,
      until: readOnly == null && month.isOpen ? month.closesOn : null,
    );
  }
  if (readOnly != null) return '$readOnly You can’t send a review now.';
  return month.isOpen
      ? 'Look back at your month. You can send your review until the end of '
            '${formatDay(month.closesOn)}.'
      : 'You can send this review from ${formatDay(month.opensOn)} to '
            '${formatDay(month.closesOn)}.';
}

/// What the backend adds to the review of [month] by itself, below the
/// month's tasks.
String reviewExtrasLabel(ReviewMonth month) {
  final tasks = month.tasks.isEmpty
      ? 'No tasks were due that month.'
      : 'The ones you completed or submitted are added to your review.';
  if (month.leaveDays == 0) return tasks;
  return '$tasks Whoever decides on it also sees your leave that month: '
      '${countOf(month.leaveDays, 'day')} so far.';
}

/// Says that a review isn't what the form was opened for any more, now that
/// it is [status].
String reviewMovedOnLabel(ReviewStatus? status) => switch (status) {
  ReviewStatus.approved =>
    'This review is approved already. It can’t be changed any more.',
  ReviewStatus.rejected =>
    'This review wasn’t approved. You can change it and send it again.',
  ReviewStatus.pending =>
    'A review for this month was sent already. Saving again replaces it.',
  null => 'A review for this month was sent already.',
};

/// Says that the days on which the review of [month] can be sent are over.
/// [status] is what became of the one that was sent, if there is one.
String reviewOverLabel(DateTime month, ReviewStatus? status) {
  final review = 'your review for ${formatMonth(month)}';
  return switch (status) {
    ReviewStatus.pending => 'It’s too late now to change $review.',
    ReviewStatus.rejected => 'It’s too late now to send $review again.',
    ReviewStatus.approved || null => 'It’s too late now to send $review.',
  };
}

/// What the workspace's home says about the review of [month]: "Due today",
/// "Send again". Null when there is nothing to do.
String? reviewDueLabel(ReviewMonth month, DateTime today) => switch (month) {
  _ when !month.isDueOn(today) => null,
  ReviewMonth(status: ReviewStatus.rejected) => 'Send again',
  _ => formatDue(month.closesOn, today),
};
