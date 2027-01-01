import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/intern/domain/entities/month_rating.dart';
import 'package:mulearn_app/features/intern/domain/entities/monthly_review.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_month.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_text.dart';

/// The rules of a monthly review.
void main() {
  group('a value the app doesn’t know is left open', () {
    test('of a status', () {
      expect(ReviewStatus.values.map((each) => each.wire), [
        'PENDING',
        'APPROVED',
        'REJECTED',
      ]);
      for (final each in ReviewStatus.values) {
        expect(ReviewStatus.fromWire(each.wire), each);
      }
      expect(ReviewStatus.fromWire('ARCHIVED'), isNull);
      expect(ReviewStatus.fromWire(null), isNull);
    });

    test('of a rating, out of 5', () {
      expect(MonthRating.values.map((each) => each.wire), [5, 4, 3, 2, 1]);
      for (final each in MonthRating.values) {
        expect(MonthRating.fromWire(each.wire), each);
      }
      expect(MonthRating.fromWire(6), isNull);
      expect(MonthRating.fromWire(null), isNull);
    });
  });

  group('what is written', () {
    const nothing =
        'Write about your month, here or in one of the three fields above.';

    test('one of the four about the month is enough', () {
      const each = {
        ReviewText.learningsField: ReviewText(learnings: 'Testing'),
        ReviewText.challengesField: ReviewText(challenges: 'Time zones'),
        ReviewText.nextMonthPlanField: ReviewText(nextMonthPlan: 'Ship it'),
        ReviewText.ownWordsField: ReviewText(ownWords: 'A good month'),
      };
      for (final MapEntry(key: field, value: text) in each.entries) {
        expect(text.problems, isEmpty, reason: field);
      }
      expect(ReviewText.aboutTheMonth, each.keys.toSet());
    });

    test('without any of them there is no review', () {
      for (final text in const [
        ReviewText(),
        ReviewText(learnings: ' \n', ownWords: '\t'),
        // These say something, but not how the month went.
        ReviewText(
          rating: MonthRating.good,
          blockers: 'Server access',
          suggestions: 'Pair up',
        ),
      ]) {
        expect(text.problems, {
          ReviewText.ownWordsField: nothing,
        }, reason: '$text');
      }
    });

    test('each has its limit, counted as the backend counts', () {
      // One character to the backend and to a person, two to Dart.
      String long(int length) => ' ${'😀' * length}\n';

      ReviewText of(int length, int own) => ReviewText(
        learnings: long(length),
        challenges: long(length),
        nextMonthPlan: long(length),
        ownWords: long(own),
        blockers: long(length),
        suggestions: long(length),
      );

      expect(of(2000, 5000).problems, isEmpty);
      expect(of(2001, 5001).problems, {
        'learnings': 'Use at most 2,000 characters.',
        'challenges_faced': 'Use at most 2,000 characters.',
        'next_month_plan': 'Use at most 2,000 characters.',
        'monthly_review': 'Use at most 5,000 characters.',
        'blockers': 'Use at most 2,000 characters.',
        'suggestions': 'Use at most 2,000 characters.',
      });
    });
  });

  group('the same as what is saved', () {
    final review = MonthlyReview(
      id: 'r',
      month: DateTime(2026, 12),
      rating: MonthRating.good,
      learnings: 'Testing',
      challenges: 'Time zones',
      nextMonthPlan: 'Ship it',
      ownWords: 'A good month',
      blockers: 'Server access',
      suggestions: 'Pair up',
    );
    final text = ReviewText.of(review);

    test('spaces around it don’t count', () {
      expect(text.isIn(review), isTrue);
      expect(
        text.copyWith(learnings: ' Testing\n', ownWords: '\tA good month '),
        isNot(text),
      );
      expect(
        text
            .copyWith(
              learnings: ' Testing\n',
              challenges: 'Time zones ',
              nextMonthPlan: ' Ship it',
              ownWords: '\tA good month ',
              blockers: ' Server access ',
              suggestions: 'Pair up\n\n',
            )
            .isIn(review),
        isTrue,
      );
    });

    test('anything else does', () {
      for (final other in [
        text.copyWith(rating: MonthRating.excellent),
        text.copyWith(rating: null),
        text.copyWith(learnings: 'Testing.'),
        text.copyWith(challenges: ''),
        text.copyWith(nextMonthPlan: 'Ship it all'),
        text.copyWith(ownWords: ''),
        text.copyWith(blockers: 'None'),
        text.copyWith(suggestions: ''),
      ]) {
        expect(other.isIn(review), isFalse, reason: '$other');
      }
    });

    test('what it doesn’t say is empty', () {
      final bare = MonthlyReview(id: 'r', month: DateTime(2026, 12));
      expect(ReviewText.of(bare), const ReviewText());
      expect(const ReviewText(blockers: ' ').isIn(bare), isTrue);
    });
  });

  test('it can be written while its month is open, until it is approved', () {
    final month = ReviewMonth(
      month: DateTime(2026, 12),
      opensOn: DateTime(2026, 12, 30),
      closesOn: DateTime(2027, 1, 2),
      isOpen: true,
    );
    expect(month.canWrite, isTrue);

    bool canWrite(ReviewStatus? status) =>
        month.copyWith(reviewId: 'r', status: status).canWrite;
    expect(canWrite(ReviewStatus.pending), isTrue);
    expect(canWrite(ReviewStatus.rejected), isTrue);
    expect(canWrite(ReviewStatus.approved), isFalse);
    // There is one, but the app doesn't know what may be done with it.
    expect(canWrite(null), isFalse);

    for (final (id, status) in [
      (null, null),
      for (final status in ReviewStatus.values) ('r', status),
    ]) {
      final closed = month.copyWith(
        isOpen: false,
        reviewId: id,
        status: status,
      );
      expect(closed.canWrite, isFalse, reason: '$status');
    }
  });

  test('it is due until its last day is over, unless it waits', () {
    final open = ReviewMonth(
      month: DateTime(2026, 12),
      opensOn: DateTime(2026, 12, 30),
      closesOn: DateTime(2027, 1, 2),
      isOpen: true,
    );
    final last = open.closesOn;
    expect(open.isDueOn(open.opensOn), isTrue);
    expect(open.isDueOn(last), isTrue);
    // It was loaded before that.
    expect(open.isDueOn(DateTime(2027, 1, 3)), isFalse);
    expect(open.copyWith(isOpen: false).isDueOn(last), isFalse);

    for (final (status, due) in [
      (ReviewStatus.rejected, true),
      (ReviewStatus.pending, false),
      (ReviewStatus.approved, false),
      (null, false),
    ]) {
      expect(
        open.copyWith(reviewId: 'r', status: status).isDueOn(last),
        due,
        reason: '$status',
      );
    }
  });

  test('the month before was missed once it is too late for it', () {
    final january = ReviewMonth(
      month: DateTime(2027),
      opensOn: DateTime(2027, 1, 30),
      closesOn: DateTime(2027, 2, 2),
      isOpen: false,
    );
    final december = DateTime(2026, 12);
    MonthlyReview of(DateTime month) =>
        MonthlyReview(id: '$month', month: month);
    DateTime? missed(
      ReviewMonth month, {
      List<DateTime> reviewed = const [],
      DateTime? addedOn,
    }) => month.missedBefore(
      reviewed.map(of),
      addedOn: addedOn ?? DateTime(2026, 11, 2),
    );

    expect(missed(january), december);
    expect(missed(january, reviewed: [DateTime(2026, 11)]), december);
    expect(missed(january, reviewed: [december, DateTime(2026, 11)]), isNull);
    // It is this month's turn now.
    expect(missed(january.copyWith(isOpen: true)), isNull);
    // Someone who came during that month wasn't there for all of it.
    expect(missed(january, addedOn: DateTime(2026, 11, 30)), december);
    expect(missed(january, addedOn: december), isNull);
    expect(missed(january, addedOn: DateTime(2027, 1, 4)), isNull);
  });

  test('one that was sent can be changed while its month is open', () {
    final month = ReviewMonth(
      month: DateTime(2026, 12),
      opensOn: DateTime(2026, 12, 30),
      closesOn: DateTime(2027, 1, 2),
      isOpen: true,
      reviewId: 'r',
      // As it was when the month was loaded. The review itself is newer.
      status: ReviewStatus.pending,
    );
    MonthlyReview review(ReviewStatus? status, {String id = 'r'}) =>
        MonthlyReview(id: id, month: DateTime(2026, 12), status: status);

    expect(month.canChange(review(ReviewStatus.pending)), isTrue);
    expect(month.canChange(review(ReviewStatus.rejected)), isTrue);
    expect(month.canChange(review(ReviewStatus.approved)), isFalse);
    expect(month.canChange(review(null)), isFalse);
    // One of another month.
    expect(month.canChange(review(ReviewStatus.pending, id: 'n')), isFalse);
    expect(
      month.copyWith(isOpen: false).canChange(review(ReviewStatus.pending)),
      isFalse,
    );
  });
}
