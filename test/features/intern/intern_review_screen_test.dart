import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/mu_markdown.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _month = 'GET $internBase/monthly-reviews/prefill/';

/// One monthly review. Today is Wednesday 30 December 2026: December's can be
/// changed until Saturday 2 January.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() => adapter = internAdapter());

  final november = internReviewJson('intern_review');
  final december = internReviewJson('intern_review_pending');

  void answerMonth(String name) =>
      adapter.routes[_month] = (_) =>
          FakeResponse(200, loadFixture('serializer/$name'));

  /// Makes the backend answer with [review] when its page asks for it.
  void serve(Map<String, dynamic> review) =>
      adapter.routes['GET $internBase/monthly-reviews/${review['id']}/'] =
          (_) => FakeResponse(200, internEnvelope(review));

  /// Opens the page of [review].
  Future<void> pump(
    WidgetTester tester,
    Map<String, dynamic> review, {
    Size size = const Size(360, 2400),
    double textScale = 1,
  }) {
    serve(review);
    return pumpIntern(
      tester,
      adapter,
      '/intern/monthly-review/${review['id']}',
      size: size,
      textScale: textScale,
    );
  }

  Finder fact(String label, String value) => find.byWidgetPredicate(
    (widget) =>
        widget is MuFact && widget.label == label && widget.value == value,
  );

  List<String> sections(WidgetTester tester) => [
    for (final heading in tester.widgetList<MuSectionEyebrow>(
      find.byType(MuSectionEyebrow),
    ))
      heading.text,
  ];

  /// What the page says became of the review.
  String status(WidgetTester tester) =>
      tester.widget<MuPill>(find.byType(MuPill)).label;

  /// The button under the page.
  MuButton? button(WidgetTester tester) =>
      tester.widgetList<MuButton>(find.byType(MuButton)).singleOrNull;

  testWidgets('says what became of it, and what was sent', (tester) async {
    await pump(tester, november);

    expect(find.text('November 2026'), findsOneWidget);
    expect(status(tester), 'Approved');
    expect(find.text('Meera Nair wrote'), findsOneWidget);
    expect(find.text('Good first month.'), findsOneWidget);
    expect(sections(tester), [
      'What you learned',
      'What was difficult',
      'Your plan for December 2026',
      'What held you up',
      'Suggestions',
      'Tasks',
      'Details',
    ]);
    for (final text in [
      'How a deploy goes from a pull request to the server.',
      'Reading other people’s shell scripts.',
      'Ship the login page.',
      'Server access took a week.',
      'Pair new interns with someone for the first week.',
    ]) {
      expect(find.text(text), findsOneWidget);
    }
    // The backend's summary of the three answers would say them twice.
    expect(find.textContaining('Learnings:'), findsNothing);
    expect(fact('How your month was', 'Good'), findsOneWidget);
    expect(find.widgetWithText(MuFact, 'Leave'), findsNothing);
    expect(fact('Team', 'Pixel Pioneers'), findsOneWidget);
    expect(fact('First sent', '30 Nov 2026'), findsOneWidget);
    expect(fact('Decided', '1 Dec 2026 by Meera Nair'), findsOneWidget);
    expect(button(tester), isNull);
  });

  group('one that waits', () {
    setUp(() => answerMonth('intern_review_month_pending'));

    testWidgets('can be changed while its month is open', (tester) async {
      await pump(tester, december);
      expect(status(tester), 'Waiting for approval');
      expect(
        find.text(
          'Your Lead or an admin decides on it. Until then you can change it, '
          'up to the end of Sat 2 Jan.',
        ),
        findsOneWidget,
      );
      expect(button(tester)?.label, 'Change your review');
      expect(fact('How your month was', 'Excellent'), findsOneWidget);
      expect(fact('Leave', '2 days'), findsOneWidget);
      expect(find.widgetWithText(MuFact, 'Decided'), findsNothing);
      expect(sections(tester), [
        'What you learned',
        'Your plan for January 2027',
        'Tasks',
        'Details',
      ]);
    });

    testWidgets('can’t be once that is over', (tester) async {
      answerMonth('intern_review_month_closed');
      await pump(tester, december);
      expect(
        find.text(
          'Your Lead or an admin decides on it. It can’t be changed any more.',
        ),
        findsOneWidget,
      );
      expect(button(tester), isNull);
    });

    testWidgets('nor after the internship', (tester) async {
      adapter.routes['GET $internBase/overview/status/'] = (_) => FakeResponse(
        200,
        internFixture('intern_status', {'status': 'INACTIVE'}),
      );
      await pump(tester, december);
      expect(
        find.text(
          'Your Lead or an admin decides on it. It can’t be changed any more.',
        ),
        findsOneWidget,
      );
      expect(button(tester), isNull);
    });

    testWidgets('says so when that can’t be found out, and Retry does', (
      tester,
    ) async {
      adapter.routes[_month] = (_) => internRefusal('Down.', status: 500);
      await pump(tester, december);
      expect(status(tester), 'Waiting for approval');
      expect(find.text('Testing on small screens.'), findsOneWidget);
      expect(find.textContaining('decides on it'), findsNothing);
      expect(find.text('Down.'), findsOneWidget);
      expect(find.text('Change your review'), findsNothing);

      final month = Completer<void>();
      answerMonth('intern_review_month_pending');
      adapter.holds[_month] = month.future;
      await tester.tap(find.text('Retry'));
      await settleIntern(tester);
      expect(find.text('Down.'), findsNothing);
      expect(find.text('Retry'), findsNothing);
      expect(find.text('Testing on small screens.'), findsOneWidget);

      month.complete();
      await settleIntern(tester);
      expect(
        find.textContaining('Until then you can change it'),
        findsOneWidget,
      );
      expect(button(tester)?.label, 'Change your review');
    });

    testWidgets('still says it after a refresh that failed', (tester) async {
      await pump(tester, december);
      adapter.routes[_month] = (_) => internRefusal('Down.', status: 500);
      await pullToRefresh(tester, find.byType(ListView));
      await letToastLeave(tester);
      expect(sentTo(adapter, _month), hasLength(2));
      expect(
        find.textContaining('Until then you can change it'),
        findsOneWidget,
      );
      expect(find.text('Retry'), findsNothing);
    });

    testWidgets('its tasks open', (tester) async {
      serveInternTask(adapter, 'task-otp');
      await pump(tester, december);
      final rows = tester.widgetList<MuFeedRow>(find.byType(MuFeedRow));
      expect(rows, hasLength(7));
      expect(rows.first.subject, 'Login page with OTP');
      expect(rows.first.time, 'Completed');

      await tester.tap(find.textContaining('Login page with OTP'));
      await settleIntern(tester);
      expect(
        sentTo(adapter, 'GET $internBase/tasks/task-otp/detail/'),
        hasLength(1),
      );
      await goBack(tester);
      expect(status(tester), 'Waiting for approval');
    });
  });

  testWidgets('one that is decided needs nothing of the month', (tester) async {
    adapter.routes[_month] = (_) => internRefusal('Down.', status: 500);
    await pump(tester, november);
    expect(status(tester), 'Approved');
    expect(find.text('Down.'), findsNothing);
    expect(find.text('Retry'), findsNothing);
  });

  testWidgets('one that was sent back says why, and can be sent again', (
    tester,
  ) async {
    answerMonth('intern_review_month_rejected');
    await pump(tester, {
      ...december,
      'status': 'REJECTED',
      'review_note': 'Please write about the search page too.',
    });
    expect(status(tester), 'Not approved');
    expect(
      find.text(
        'You can change it and send it again until the end of Sat 2 Jan.',
      ),
      findsOneWidget,
    );
    expect(find.text('Note'), findsOneWidget);
    expect(
      find.text('Please write about the search page too.'),
      findsOneWidget,
    );
    expect(button(tester)?.label, 'Change and send again');
  });

  testWidgets('the intern’s own words keep their form', (tester) async {
    await pump(tester, {
      ...november,
      'monthly_review': 'I built the **search page**.\nThen the tests.',
    });
    expect(sections(tester), contains('Your month in your own words'));
    expect(
      find.descendant(
        of: find.byType(MuMarkdown),
        matching: find.text(
          'I built the search page.\nThen the tests.',
          findRichText: true,
        ),
      ),
      findsOneWidget,
    );
  });

  testWidgets('their answers are text, not markup', (tester) async {
    String answer(String to) => '# **$to** <b>x</b>';
    await pump(tester, {
      ...november,
      'task_remarks': {
        'learnings': answer('learned'),
        'challenges_faced': answer('difficult'),
        'next_month_plan': answer('plan'),
      },
      'blockers': answer('held up'),
      'suggestions': answer('suggest'),
    });
    for (final to in ['learned', 'difficult', 'plan', 'held up', 'suggest']) {
      expect(find.text(answer(to)), findsOneWidget);
    }
  });

  testWidgets('what others wrote is text, not markup', (tester) async {
    const note = '**No** [why](https://example.org) <b>x</b>';
    await pump(tester, {...november, 'review_note': note});
    expect(find.text(note), findsOneWidget);
  });

  testWidgets('leaves out what it doesn’t have, or the app doesn’t know', (
    tester,
  ) async {
    await pump(tester, {
      ...november,
      'status': 'ODD',
      'task_remarks': {'rating': 9},
      'monthly_review': '',
      'blockers': null,
      'suggestions': '',
      'team': null,
      'review_note': null,
      'reviewed_by': null,
      'reviewed_at': null,
      'created_at': null,
      'tasks_completed': <Object?>[],
    });
    expect(find.text('November 2026'), findsOneWidget);
    expect(find.byType(MuPill), findsNothing);
    expect(find.textContaining('wrote'), findsNothing);
    expect(sections(tester), isEmpty);
    expect(find.byType(MuSurfaceCard), findsNothing);
  });

  testWidgets('moments go by India’s day', (tester) async {
    await pump(tester, {
      ...november,
      // Past midnight there, but not yet in London or New York.
      'created_at': '2026-11-30T18:45:00Z',
      'reviewed_at': '2026-12-02T20:00:00Z',
      'reviewed_by': null,
    });
    expect(fact('First sent', '1 Dec 2026'), findsOneWidget);
    expect(fact('Decided', '3 Dec 2026'), findsOneWidget);
  });

  group('when it can’t be shown', () {
    testWidgets('one that isn’t there says so', (tester) async {
      adapter.routes['GET $internBase/monthly-reviews/nope/'] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_review_missing'));
      await pumpIntern(tester, adapter, '/intern/monthly-review/nope');
      expect(find.text('Review not found'), findsOneWidget);
      expect(find.text('It may belong to another account.'), findsOneWidget);
      expect(find.text('Go back'), findsOneWidget);

      // Opened by a link: to the list.
      await tester.tap(find.text('Go back'));
      await settleIntern(tester);
      expect(find.text('YOUR REVIEWS'), findsOneWidget);
    });

    testWidgets('a failure says so, and Retry loads it', (tester) async {
      adapter.routes['GET $internBase/monthly-reviews/review-nov/'] = (_) =>
          internRefusal('Down.', status: 500);
      await pumpIntern(tester, adapter, '/intern/monthly-review/review-nov');
      expect(find.text('Down.'), findsOneWidget);

      serve(november);
      await tester.tap(find.text('Retry'));
      await settleIntern(tester);
      expect(status(tester), 'Approved');
    });
  });

  testWidgets('pull-to-refresh loads it again, and whether it can be changed', (
    tester,
  ) async {
    answerMonth('intern_review_month_pending');
    await pump(tester, december, size: const Size(360, 700));
    expect(button(tester)?.label, 'Change your review');
    serve({...december, 'status': 'APPROVED'});
    await pullToRefresh(tester, find.byType(RefreshIndicator));
    expect(status(tester), 'Approved');
    expect(button(tester), isNull);
    expect(sentTo(adapter, _month), hasLength(2));
  });

  group('after the form', () {
    const detail = 'GET $internBase/monthly-reviews/review-dec/';
    const change = 'PATCH $internBase/monthly-reviews/review-dec/';

    setUp(() => answerMonth('intern_review_month_pending'));

    Future<void> open(WidgetTester tester) async {
      await pump(tester, december);
      await tester.tap(find.widgetWithText(MuButton, 'Change your review'));
      await settleIntern(tester);
      expect(find.widgetWithText(MuButton, 'Save changes'), findsOneWidget);
    }

    testWidgets('it says what was changed, never what it said', (tester) async {
      await open(tester);
      final reload = Completer<void>();
      adapter.routes[change] = (_) {
        serve(internReviewJson('intern_review_changed'));
        adapter.holds[detail] = reload.future;
        return FakeResponse(
          200,
          loadFixture('serializer/intern_review_changed'),
        );
      };
      await tester.enterText(find.byType(TextField).at(1), 'Time zones.');
      await tester.tap(find.widgetWithText(MuButton, 'Save changes'));
      await settleIntern(tester);
      expect(find.byType(TextField), findsNothing);
      expect(find.text('Testing on small screens.'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);

      reload.complete();
      await settleIntern(tester);
      expect(find.text('Testing on small screens.'), findsOneWidget);
      expect(find.text('Time zones.'), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('nor after an attempt whose answer got lost', (tester) async {
      await open(tester);
      adapter.routes[change] = (_) {
        adapter.routes[detail] = (_) => const FakeResponse(-1, null);
        return const FakeResponse(-1, null);
      };
      await tester.enterText(find.byType(TextField).at(1), 'Time zones.');
      await tester.tap(find.widgetWithText(MuButton, 'Save changes'));
      await settleIntern(tester);
      await letToastLeave(tester);
      await goBack(tester);
      await tester.tap(find.text('Discard'));
      await settleIntern(tester);
      expect(find.byType(TextField), findsNothing);
      expect(find.text('Testing on small screens.'), findsNothing);

      serve(internReviewJson('intern_review_changed'));
      await tester.tap(find.text('Retry'));
      await settleIntern(tester);
      expect(find.text('Time zones.'), findsOneWidget);
    });

    testWidgets('that opens goes by the month as it is now', (tester) async {
      await pump(tester, december);
      // The Lead approved it since the page was loaded.
      serve({...december, 'status': 'APPROVED'});
      adapter.routes[_month] = (_) => FakeResponse(
        200,
        internFixture('intern_review_month', {
          'existing_review': {
            'id': 'review-dec',
            'status': 'APPROVED',
            'review_note': null,
          },
        }),
      );
      await tester.tap(find.widgetWithText(MuButton, 'Change your review'));
      await settleIntern(tester);
      expect(find.text('Nothing to send now'), findsOneWidget);
      expect(find.byType(TextField), findsNothing);
      await goBack(tester);
      expect(status(tester), 'Approved');
      expect(button(tester), isNull);
    });

    testWidgets('that was left it is as new as the form was', (tester) async {
      await pump(tester, december);
      // The Lead decided since the page was loaded.
      serve({...december, 'status': 'REJECTED', 'review_note': 'Too short.'});
      answerMonth('intern_review_month_rejected');
      await tester.tap(find.widgetWithText(MuButton, 'Change your review'));
      await settleIntern(tester);
      expect(find.text('Too short.'), findsOneWidget);
      expect(find.widgetWithText(MuButton, 'Send again'), findsOneWidget);
      await goBack(tester);
      expect(status(tester), 'Not approved');
      expect(find.text('Too short.'), findsOneWidget);
      expect(button(tester)?.label, 'Change and send again');
    });

    testWidgets('that was left it stays while it can’t be loaded again', (
      tester,
    ) async {
      await pump(tester, december);
      adapter.holds[detail] = Completer<void>().future;
      await tester.tap(find.widgetWithText(MuButton, 'Change your review'));
      await settleIntern(tester);
      expect(find.byType(TextField), findsNothing);
      await goBack(tester);
      expect(find.text('Testing on small screens.'), findsOneWidget);
      expect(find.byType(MuDotsLoader), findsNothing);
    });
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    answerMonth('intern_review_month_pending');
    await pump(
      tester,
      {...december, 'review_note': 'Good first month.'},
      size: const Size(360, 640),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(find.text('Pixel Pioneers'), 300);
    expect(tester.takeException(), isNull);
    expect(find.widgetWithText(MuButton, 'Change your review'), findsOneWidget);
  });
}
