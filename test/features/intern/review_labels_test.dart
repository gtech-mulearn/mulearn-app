import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/intern/domain/entities/month_rating.dart';
import 'package:mulearn_app/features/intern/domain/entities/named_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_month.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_text.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/review_labels.dart';

/// How monthly reviews are put into words.
void main() {
  /// December 2026, whose review can be sent from 30 December to 2 January.
  final open = ReviewMonth(
    month: DateTime(2026, 12),
    opensOn: DateTime(2026, 12, 30),
    closesOn: DateTime(2027, 1, 2),
    isOpen: true,
  );

  ReviewMonth sent(ReviewStatus? status, {bool isOpen = true}) =>
      open.copyWith(isOpen: isOpen, reviewId: 'r', status: status);

  test('no two ratings, texts or statuses read the same', () {
    for (final labels in [
      MonthRating.values.map(monthRatingLabel),
      [
        for (final field in [
          ReviewText.learningsField,
          ReviewText.challengesField,
          ReviewText.nextMonthPlanField,
          ReviewText.ownWordsField,
          ReviewText.blockersField,
          ReviewText.suggestionsField,
        ])
          reviewTextLabel(field, DateTime(2026, 12)),
      ],
      ReviewStatus.values.map(reviewStatusLabel),
      [null, ...ReviewStatus.values].map(reviewMovedOnLabel),
    ]) {
      expect(labels.toSet(), hasLength(labels.length));
      expect(labels.where((label) => label.trim().isEmpty), isEmpty);
    }
  });

  test('a plan is for the month after, by its name', () {
    String plan(int year, int month) =>
        reviewTextLabel(ReviewText.nextMonthPlanField, DateTime(year, month));
    expect(plan(2026, 11), 'Your plan for December 2026');
    expect(plan(2026, 12), 'Your plan for January 2027');
  });

  test('each status has its own look, and only a refusal is a problem', () {
    final statuses = [null, ...ReviewStatus.values];
    expect({
      for (final status in statuses) reviewStatusLook(status).icon,
    }, hasLength(statuses.length));
    for (final status in statuses) {
      final look = reviewStatusLook(status);
      final refused = status == ReviewStatus.rejected;
      expect(look.tone == MuFeedTone.problem, refused, reason: '$status');
      expect(look.pill == MuPillTone.danger, refused, reason: '$status');
    }
  });

  group('what there is to do about a month', () {
    const ended = 'Your internship ended on 05 Jan 2027.';
    String? note(ReviewMonth month, {String? readOnly}) =>
        reviewMonthNote(month, readOnly: readOnly);

    test('nothing was sent for', () {
      expect(
        note(open),
        'Look back at your month. You can send your review until the end of '
        'Sat 2 Jan.',
      );
      expect(
        note(open.copyWith(isOpen: false)),
        'You can send this review from Wed 30 Dec to Sat 2 Jan.',
      );
      for (final month in [open, open.copyWith(isOpen: false)]) {
        expect(
          note(month, readOnly: ended),
          '$ended You can’t send a review now.',
        );
      }
    });

    test('whose review waits', () {
      expect(
        note(sent(ReviewStatus.pending)),
        'Your Lead or an admin decides on it. Until then you can change it, up '
        'to the end of Sat 2 Jan.',
      );
      const tooLate =
          'Your Lead or an admin decides on it. It can’t be changed any more.';
      expect(note(sent(ReviewStatus.pending, isOpen: false)), tooLate);
      expect(note(sent(ReviewStatus.pending), readOnly: ended), tooLate);
    });

    test('whose review was sent back', () {
      expect(
        note(sent(ReviewStatus.rejected)),
        'You can change it and send it again until the end of Sat 2 Jan.',
      );
      const tooLate = 'It can’t be sent again any more.';
      expect(note(sent(ReviewStatus.rejected, isOpen: false)), tooLate);
      expect(note(sent(ReviewStatus.rejected), readOnly: ended), tooLate);
    });

    test('that is done, or is in a state the app doesn’t know', () {
      expect(note(sent(ReviewStatus.approved)), isNull);
      expect(note(sent(null)), isNull);
    });
  });

  test('that it is over names the month, and what it is too late for', () {
    final december = DateTime(2026, 12);
    const send = 'It’s too late now to send your review for December 2026.';
    expect(reviewOverLabel(december, null), send);
    expect(reviewOverLabel(december, ReviewStatus.approved), send);
    expect(
      reviewOverLabel(december, ReviewStatus.pending),
      'It’s too late now to change your review for December 2026.',
    );
    expect(
      reviewOverLabel(december, ReviewStatus.rejected),
      'It’s too late now to send your review for December 2026 again.',
    );
  });

  test('what the backend adds to a review', () {
    const tasks = [NamedTask(id: 't', title: 'Icons')];
    expect(reviewExtrasLabel(open), 'No tasks were due that month.');
    expect(
      reviewExtrasLabel(open.copyWith(tasks: tasks)),
      'The ones you completed or submitted are added to your review.',
    );
    expect(
      reviewExtrasLabel(open.copyWith(leaveDays: 1)),
      'No tasks were due that month. Whoever decides on it also sees your '
      'leave that month: 1 day so far.',
    );
    expect(
      reviewExtrasLabel(open.copyWith(tasks: tasks, leaveDays: 2)),
      'The ones you completed or submitted are added to your review. Whoever '
      'decides on it also sees your leave that month: 2 days so far.',
    );
  });

  test('the home says when there is something to do', () {
    String? due(ReviewMonth month) =>
        reviewDueLabel(month, DateTime(2026, 12, 30));
    expect(due(open), 'Due Sat 2 Jan');
    expect(reviewDueLabel(open, open.closesOn), 'Due today');
    // What was loaded before then still says that it is open.
    for (final month in [open, sent(ReviewStatus.rejected)]) {
      expect(reviewDueLabel(month, DateTime(2027, 1, 3)), isNull);
    }
    expect(due(sent(ReviewStatus.rejected)), 'Send again');
    expect(due(open.copyWith(isOpen: false)), isNull);
    for (final status in [ReviewStatus.pending, ReviewStatus.approved, null]) {
      expect(due(sent(status)), isNull, reason: '$status');
    }
    expect(due(sent(ReviewStatus.rejected, isOpen: false)), isNull);
  });
}
