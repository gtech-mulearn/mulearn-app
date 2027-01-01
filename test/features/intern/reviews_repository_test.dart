import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/intern/data/datasources/reviews_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/repositories/reviews_repository_impl.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';
import 'package:mulearn_app/features/intern/domain/entities/month_rating.dart';
import 'package:mulearn_app/features/intern/domain/entities/monthly_review.dart';
import 'package:mulearn_app/features/intern/domain/entities/named_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_text.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _reviews = '$internBase/monthly-reviews/';

void main() {
  late FakeHttpAdapter adapter;
  late ReviewsRepositoryImpl reviews;

  setUp(() {
    adapter = internAdapter();
    reviews = ReviewsRepositoryImpl(ReviewsRemoteDataSource(fakeDio(adapter)));
  });

  /// Makes the backend answer [route] with a recording, [changes] applied.
  void answer(
    String route,
    String fixture, {
    int status = 200,
    Map<String, dynamic> changes = const {},
  }) =>
      adapter.routes[route] = (_) =>
          FakeResponse(status, internFixture(fixture, changes));

  Matcher throwsRefusal(int status, String message) => throwsA(
    isA<ApiException>()
        .having((e) => e.statusCode, 'status', status)
        .having((e) => e.message, 'message', message),
  );

  group('one review', () {
    test('with everything in it', () async {
      answer('GET ${_reviews}review-nov/', 'intern_review');
      expect(
        await reviews.get('review-nov'),
        MonthlyReview(
          id: 'review-nov',
          month: DateTime(2026, 11),
          rating: MonthRating.good,
          learnings: 'How a deploy goes from a pull request to the server.',
          challenges: 'Reading other people’s shell scripts.',
          nextMonthPlan: 'Ship the login page.',
          blockers: 'Server access took a week.',
          suggestions: 'Pair new interns with someone for the first week.',
          status: ReviewStatus.approved,
          reviewNote: 'Good first month.',
          reviewedByName: 'Meera Nair',
          reviewedAt: DateTime.utc(2026, 12, 1, 6, 30, 20),
          team: const InternTeam(
            id: 'team-pix',
            name: 'Pixel Pioneers',
            code: 'PIX',
          ),
          tasks: const [
            NamedTask(
              id: 'task-staging',
              title: 'Set up the staging server',
              status: InternTaskStatus.completed,
            ),
          ],
          createdAt: DateTime.utc(2026, 11, 30, 3, 30, 20),
          updatedAt: DateTime.utc(2026, 12, 1, 6, 30, 20),
        ),
      );
    });

    test('the tasks as they were, and the days of leave', () async {
      answer('GET ${_reviews}review-dec/', 'intern_review_pending');
      final review = await reviews.get('review-dec');
      expect(
        [for (final task in review.tasks) (task.id, task.status)],
        [
          ('task-otp', InternTaskStatus.completed),
          ('task-card', InternTaskStatus.completed),
          ('task-empty', InternTaskStatus.completed),
          ('task-notes', InternTaskStatus.completed),
          ('task-search', InternTaskStatus.waitingForReview),
          ('task-dark', InternTaskStatus.waitingForReview),
          ('task-footer', InternTaskStatus.completed),
        ],
      );
      expect(review.leaveDays, 2);
    });

    test('the text the backend made of the answers isn’t the intern’s '
        'own', () async {
      Future<String?> ownWords(String fixture) async {
        answer('GET ${_reviews}r/', fixture);
        return (await reviews.get('r')).ownWords;
      }

      // All three answers, the first and the last, and none.
      expect(await ownWords('intern_review'), isNull);
      expect(await ownWords('intern_review_pending'), isNull);
      expect(
        await ownWords('intern_review_sent_again'),
        'I built the **search page** and learned to test on small screens.',
      );
    });

    test('a text next to the answers is', () async {
      answer(
        'GET ${_reviews}r/',
        'intern_review',
        changes: {'monthly_review': 'Learnings: more than I can write here.'},
      );
      final review = await reviews.get('r');
      expect(review.ownWords, 'Learnings: more than I can write here.');
      expect(
        review.learnings,
        'How a deploy goes from a pull request to the server.',
      );
    });

    test('and so is one that starts like that text', () async {
      final response = loadFixture('serializer/intern_review')['response'];
      final made = (response as Map<String, dynamic>)['monthly_review'];
      final more = '$made\nAnd I met the whole team.';
      answer(
        'GET ${_reviews}r/',
        'intern_review',
        changes: {'monthly_review': more},
      );
      expect((await reviews.get('r')).ownWords, more);
    });

    test('an old or odd one still opens', () async {
      answer(
        'GET ${_reviews}r/',
        'intern_review',
        changes: {
          'monthly_review': null,
          'task_remarks': null,
          'tasks_completed': null,
          'blockers': ' ',
          'suggestions': null,
          'status': 'ODD',
          'review_note': '',
          'reviewed_by': null,
          'reviewed_at': null,
          'team': null,
          'leave_days': null,
          'created_at': null,
          'updated_at': null,
        },
      );
      expect(
        await reviews.get('r'),
        MonthlyReview(id: 'review-nov', month: DateTime(2026, 11)),
      );

      answer(
        'GET ${_reviews}r/',
        'intern_review',
        changes: {
          'task_remarks': {'rating': 7, 'learnings': '', 'mood': 'fine'},
        },
      );
      final review = await reviews.get('r');
      expect(review.rating, isNull);
      expect(review.learnings, isNull);
      expect(review.ownWords, startsWith('Learnings: How a deploy goes'));
    });

    test('one that isn’t there', () async {
      answer('GET ${_reviews}nope/', 'intern_review_missing', status: 400);
      await expectLater(
        reviews.get('nope'),
        throwsA(
          isA<ApiException>().having(
            (e) => e.kind,
            'kind',
            ApiErrorKind.notFound,
          ),
        ),
      );
    });

    test('an id can’t lead to another address', () async {
      answer('GET $_reviews..%2Fprefill/', 'intern_review');
      await reviews.get('../prefill');
      expect(adapter.requests.single.uri.path, '$_reviews..%2Fprefill/');

      adapter.routes['PATCH $_reviews..%2Fprefill/'] = (_) =>
          FakeResponse(200, internEnvelope(const <String, dynamic>{}));
      await reviews.change('../prefill', const ReviewText(ownWords: 'Hi'));
      expect(adapter.requests.last.uri.path, '$_reviews..%2Fprefill/');
    });
  });

  group('all of them', () {
    test('a page, in the backend’s own order', () async {
      final page = await reviews.list(pageIndex: 2);
      expect(
        [for (final each in page.items) (each.id, each.month, each.status)],
        [('review-nov', DateTime(2026, 11), ReviewStatus.approved)],
      );
      expect(page.hasNext, isFalse);
      expect(page.count, 1);
      expect(sentTo(adapter, 'GET $_reviews').single.queryParameters, {
        'pageIndex': '2',
        'perPage': '20',
      });
    });

    test('one without a month is left out, the others stay', () async {
      final row = internReviewJson('intern_review');
      adapter.routes['GET $_reviews'] = (_) => FakeResponse(
        200,
        internPageOf([
          {...row, 'id': 'no month', 'month': null},
          {...row, 'id': 'no year', 'year': null},
          row,
        ]),
      );
      final page = await reviews.list(pageIndex: 1);
      expect([for (final each in page.items) each.id], ['review-nov']);
    });
  });

  group('the month', () {
    test('open, with nothing sent yet', () async {
      final month = await reviews.month();
      expect(month.month, DateTime(2026, 12));
      expect(month.opensOn, DateTime(2026, 12, 30));
      expect(month.closesOn, DateTime(2027, 1, 2));
      expect(month.isOpen, isTrue);
      expect(month.reviewId, isNull);
      expect(month.status, isNull);
      expect(month.reviewNote, isNull);
      expect(month.leaveDays, 2);
      expect(month.tasks, hasLength(7));
      // As they are now.
      expect(
        month.tasks[4],
        const NamedTask(
          id: 'task-search',
          title: 'Search results page',
          status: InternTaskStatus.inProgress,
        ),
      );
    });

    test('with a review that waits, and one that was rejected', () async {
      answer('GET ${_reviews}prefill/', 'intern_review_month_pending');
      final pending = await reviews.month();
      expect(pending.reviewId, 'review-dec');
      expect(pending.status, ReviewStatus.pending);
      expect(pending.reviewNote, isNull);

      answer('GET ${_reviews}prefill/', 'intern_review_month_rejected');
      final rejected = await reviews.month();
      expect(rejected.reviewId, 'review-dec');
      expect(rejected.status, ReviewStatus.rejected);
      expect(rejected.reviewNote, 'Please write about the search page too.');
    });

    test('closed: the next one', () async {
      answer('GET ${_reviews}prefill/', 'intern_review_month_closed');
      final month = await reviews.month();
      expect(month.month, DateTime(2027));
      expect(month.opensOn, DateTime(2027, 1, 30));
      expect(month.closesOn, DateTime(2027, 2, 2));
      expect(month.isOpen, isFalse);
      expect(month.leaveDays, 0);
      expect(month.tasks, hasLength(4));
    });

    test('odd details cost nothing else', () async {
      answer(
        'GET ${_reviews}prefill/',
        'intern_review_month',
        changes: {
          'window_open': null,
          'leave_days': null,
          'tasks': null,
          'existing_review': {'id': 'r', 'status': 'ODD', 'review_note': ' '},
        },
      );
      final month = await reviews.month();
      expect(month.isOpen, isFalse);
      expect(month.leaveDays, 0);
      expect(month.tasks, isEmpty);
      expect(month.reviewId, 'r');
      expect(month.status, isNull);
      expect(month.reviewNote, isNull);
    });

    test('without its days there is nothing to say', () async {
      for (final day in ['opens_on', 'closes_on']) {
        answer(
          'GET ${_reviews}prefill/',
          'intern_review_month',
          changes: {day: null},
        );
        await expectLater(reviews.month(), throwsFormatException, reason: day);
      }
    });

    test('the server says why there is none', () async {
      adapter.routes['GET ${_reviews}prefill/'] = (_) =>
          internRefusal('Your internship starts on 01 Feb 2027.');
      await expectLater(
        reviews.month(),
        throwsRefusal(400, 'Your internship starts on 01 Feb 2027.'),
      );
    });
  });

  group('sending', () {
    test('the whole of it, trimmed, and what is empty as such', () async {
      answer('POST $_reviews', 'intern_review_sent');
      await reviews.send(
        const ReviewText(
          rating: MonthRating.excellent,
          learnings: ' Testing on small screens.\n',
          nextMonthPlan: 'Ship the checklist.',
          blockers: '  ',
        ),
      );
      expect(adapter.requests.single.data, {
        ...loadFixtureSent('serializer/intern_review_sent')!
            as Map<String, dynamic>,
        // Without a text of the intern's own the backend makes one.
        'monthly_review': null,
        'challenges_faced': null,
        'blockers': null,
        'suggestions': null,
      });
    });

    test('a change is sent as a whole, too', () async {
      answer('PATCH ${_reviews}review-dec/', 'intern_review_changed');
      await reviews.change(
        'review-dec',
        const ReviewText(
          challenges: 'Time zones.',
          ownWords: ' In my own words ',
          blockers: 'None',
          suggestions: 'More pairing',
        ),
      );
      expect(adapter.requests.single.data, {
        'rating': null,
        'learnings': null,
        'challenges_faced': 'Time zones.',
        'next_month_plan': null,
        'monthly_review': 'In my own words',
        'blockers': 'None',
        'suggestions': 'More pairing',
      });
    });

    test('a refusal says why', () async {
      const text = ReviewText(learnings: 'Testing');

      answer('POST $_reviews', 'intern_review_refused_empty', status: 400);
      await expectLater(
        reviews.send(text),
        throwsA(
          isA<ApiException>().having((e) => e.fieldErrors.keys, 'fields', [
            ReviewText.ownWordsField,
          ]),
        ),
      );

      answer('POST $_reviews', 'intern_review_duplicate', status: 409);
      await expectLater(
        reviews.send(text),
        throwsRefusal(
          409,
          'A review for December 2026 has already been submitted.',
        ),
      );

      answer('POST $_reviews', 'intern_review_refused_closed', status: 400);
      await expectLater(
        reviews.send(text),
        throwsRefusal(
          400,
          'The monthly review window is closed. The January 2027 review opens '
          'on 30 Jan 2027 and closes on 02 Feb 2027.',
        ),
      );

      answer(
        'PATCH ${_reviews}review-dec/',
        'intern_review_not_pending',
        status: 400,
      );
      await expectLater(
        reviews.change('review-dec', text),
        throwsRefusal(400, 'Pending monthly review not found.'),
      );
    });
  });
}
