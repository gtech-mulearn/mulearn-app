import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _list = 'GET $internBase/monthly-reviews/';
const _month = 'GET $internBase/monthly-reviews/prefill/';
const _status = 'GET $internBase/overview/status/';
const _prefill = 'GET $internBase/timesheets/prefill/';

/// The month that can be reviewed, and what became of the reviews before.
/// Today is Wednesday 30 December 2026: December can be reviewed until
/// Saturday 2 January.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() => adapter = internAdapter());

  Future<void> pump(
    WidgetTester tester, {
    Size size = const Size(360, 900),
    double textScale = 1,
    DateTime Function()? clock,
  }) => pumpIntern(
    tester,
    adapter,
    '/intern/monthly-review',
    size: size,
    textScale: textScale,
    clock: clock,
  );

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await settleIntern(tester);
  }

  /// What each row says.
  List<(String, String?)> rows(WidgetTester tester) => [
    for (final row in tester.widgetList<MuFeedRow>(find.byType(MuFeedRow)))
      (row.subject, row.time),
  ];

  /// What the card on top says became of the month's review.
  MuPill? pill(WidgetTester tester) =>
      tester.widgetList<MuPill>(find.byType(MuPill)).singleOrNull;

  /// The button under the page.
  MuButton? button(WidgetTester tester) =>
      tester.widgetList<MuButton>(find.byType(MuButton)).singleOrNull;

  /// Makes the backend answer with the recorded month [name].
  void answerMonth(String name) =>
      adapter.routes[_month] = (_) =>
          FakeResponse(200, loadFixture('serializer/$name'));

  /// Makes the backend have these reviews.
  void answerList(List<Map<String, dynamic>> reviews) =>
      adapter.routes[_list] = (_) => FakeResponse(200, internPageOf(reviews));

  void answerStatus(Map<String, dynamic> changes) =>
      adapter.routes[_status] = (_) =>
          FakeResponse(200, internFixture('intern_status', changes));

  final november = internReviewJson('intern_review');
  final december = internReviewJson('intern_review_pending');

  const november2026 = ('November 2026', 'Approved · With a note');

  testWidgets('says what can be sent until when, and what was sent', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('December 2026'), findsOneWidget);
    expect(
      find.text(
        'Look back at your month. You can send your review until the end of '
        'Sat 2 Jan.',
      ),
      findsOneWidget,
    );
    expect(pill(tester), isNull);
    expect(button(tester)?.label, 'Write your review');
    expect(rows(tester), [november2026]);
  });

  testWidgets('one that waits can still be changed', (tester) async {
    answerMonth('intern_review_month_pending');
    answerList([december, november]);
    await pump(tester);
    expect(pill(tester)?.label, 'Waiting for approval');
    expect(
      find.text(
        'Your Lead or an admin decides on it. Until then you can change it, '
        'up to the end of Sat 2 Jan.',
      ),
      findsOneWidget,
    );
    expect(button(tester)?.label, 'Change your review');
    expect(button(tester)?.variant, MuButtonVariant.outline);
    expect(rows(tester), [
      ('December 2026', 'Waiting for approval'),
      november2026,
    ]);
  });

  group('one that was sent back', () {
    const note = 'Please write about the search page too.';

    setUp(() => answerMonth('intern_review_month_rejected'));

    testWidgets('says why, and that it can be sent again', (tester) async {
      answerList([
        {
          ...december,
          'status': 'REJECTED',
          'review_note': note,
          'reviewed_by': november['reviewed_by'],
        },
        november,
      ]);
      await pump(tester);
      expect(pill(tester)?.label, 'Not approved');
      expect(
        find.text(
          'You can change it and send it again until the end of Sat 2 Jan.',
        ),
        findsOneWidget,
      );
      expect(find.text(note), findsOneWidget);
      expect(find.text('Meera Nair wrote'), findsOneWidget);
      expect(button(tester)?.label, 'Change and send again');
      expect(rows(tester), [
        ('December 2026', 'Not approved · With a note'),
        november2026,
      ]);
    });

    testWidgets('says so without the name, if that isn’t known', (
      tester,
    ) async {
      await pump(tester);
      expect(find.text(note), findsOneWidget);
      expect(find.text('Note'), findsOneWidget);
    });
  });

  testWidgets('one that is approved needs nothing', (tester) async {
    adapter.routes[_month] = (_) => FakeResponse(
      200,
      internFixture('intern_review_month', {
        'existing_review': {
          'id': 'review-dec',
          'status': 'APPROVED',
          'review_note': 'Well done.',
        },
      }),
    );
    answerList([
      {...december, 'status': 'APPROVED', 'review_note': 'Well done.'},
    ]);
    await pump(tester);
    expect(pill(tester)?.label, 'Approved');
    expect(find.text('Well done.'), findsOneWidget);
    expect(find.textContaining('Sat 2 Jan'), findsNothing);
    expect(button(tester), isNull);
  });

  testWidgets('one whose approval was taken back says what was written', (
    tester,
  ) async {
    const note = 'I looked at the wrong month.';
    adapter.routes[_month] = (_) => FakeResponse(
      200,
      internFixture('intern_review_month', {
        'existing_review': {
          'id': 'review-dec',
          'status': 'PENDING',
          'review_note': note,
        },
      }),
    );
    answerList([
      {...december, 'review_note': note},
    ]);
    await pump(tester);
    expect(pill(tester)?.label, 'Waiting for approval');
    expect(find.text(note), findsOneWidget);
    expect(button(tester)?.label, 'Change your review');
  });

  group('between two reviews', () {
    const missed = 'You didn’t send a review for December 2026.';

    setUp(() => answerMonth('intern_review_month_closed'));

    testWidgets('says when the next can be sent, and what was missed', (
      tester,
    ) async {
      await pump(tester);
      expect(find.text('January 2027'), findsOneWidget);
      expect(
        find.text('You can send this review from Sat 30 Jan to Tue 2 Feb.'),
        findsOneWidget,
      );
      expect(find.text(missed), findsOneWidget);
      expect(button(tester), isNull);
      expect(rows(tester), [november2026]);
    });

    testWidgets('nothing was missed when there is a review', (tester) async {
      answerList([december, november]);
      await pump(tester);
      expect(find.text(missed), findsNothing);
    });

    testWidgets('nor by someone who came during that month', (tester) async {
      answerStatus({'join_date': '2026-12-01'});
      await pump(tester);
      expect(find.text('January 2027'), findsOneWidget);
      expect(find.text(missed), findsNothing);
    });

    testWidgets('nor by someone who isn’t there any more', (tester) async {
      answerStatus({'status': 'INACTIVE'});
      await pump(tester);
      expect(find.text(missed), findsNothing);
      expect(
        find.text('Your internship isn’t active. You can’t send a review now.'),
        findsOneWidget,
      );
    });
  });

  testWidgets('the month before is no matter while this one can be sent', (
    tester,
  ) async {
    answerStatus({'join_date': '2026-10-05'});
    answerList(const []);
    await pump(tester);
    expect(find.text('December 2026'), findsOneWidget);
    expect(find.textContaining('You didn’t send'), findsNothing);
  });

  testWidgets('goes on to the next month when this one’s days are over', (
    tester,
  ) async {
    var now = internTestNow;
    await pump(tester, clock: () => now);
    expect(find.text('December 2026'), findsOneWidget);

    now = DateTime.utc(2027, 1, 3, 5);
    answerMonth('intern_review_month_closed');
    await leaveAndComeBack(tester);
    expect(find.text('January 2027'), findsOneWidget);
    expect(button(tester), isNull);
  });

  group('on another day, a review that was sent on the web meanwhile', () {
    const missed = 'You didn’t send a review for December 2026.';
    late DateTime now;

    /// They come back once the days for December are over.
    Future<void> comeBack(WidgetTester tester) async {
      now = DateTime.utc(2027, 1, 3, 5);
      answerMonth('intern_review_month_closed');
      await leaveAndComeBack(tester);
      expect(find.text('January 2027'), findsOneWidget);
    }

    setUp(() => now = internTestNow);

    testWidgets('is there, and isn’t missed before it is', (tester) async {
      await pump(tester, clock: () => now);
      answerList([december, november]);
      final reply = Completer<void>();
      adapter.holds[_list] = reply.future;
      await comeBack(tester);
      expect(rows(tester), [november2026]);
      expect(find.text(missed), findsNothing);

      reply.complete();
      await settleIntern(tester);
      expect(rows(tester), [
        ('December 2026', 'Waiting for approval'),
        november2026,
      ]);
      expect(find.text(missed), findsNothing);
    });

    testWidgets('isn’t missed when the list can’t be loaded', (tester) async {
      await pump(tester, clock: () => now);
      adapter.routes[_list] = (_) => internRefusal('Down.', status: 500);
      await comeBack(tester);
      expect(rows(tester), [november2026]);
      expect(find.text(missed), findsNothing);
    });

    testWidgets('that there isn’t is missed, also during a pull', (
      tester,
    ) async {
      await pump(tester, clock: () => now);
      await comeBack(tester);
      expect(find.text(missed), findsOneWidget);

      adapter.holds[_list] = Completer<void>().future;
      await pullToRefresh(tester, find.byType(CustomScrollView));
      expect(find.byType(RefreshProgressIndicator), findsOneWidget);
      expect(find.text(missed), findsOneWidget);
    });
  });

  testWidgets('without any review says what will be here', (tester) async {
    answerList(const []);
    await pump(tester);
    expect(find.text('December 2026'), findsOneWidget);
    expect(find.text('No reviews yet'), findsOneWidget);
    expectNothingPictured(tester);
    expect(find.text('YOUR REVIEWS'), findsNothing);
    expect(button(tester)?.label, 'Write your review');
  });

  testWidgets('after the internship they can be read, and none sent', (
    tester,
  ) async {
    answerStatus({'status': 'INACTIVE'});
    await pump(tester);
    expect(rows(tester), [november2026]);
    expect(
      find.text('Your internship isn’t active. You can’t send a review now.'),
      findsOneWidget,
    );
    expect(button(tester), isNull);
  });

  testWidgets('before the internship starts none can be sent', (tester) async {
    final started = adapter.routes[_prefill]!;
    adapter.routes[_prefill] = (_) => FakeResponse(
      400,
      loadFixture('serializer/intern_timesheet_prefill_upcoming'),
    );
    await pump(tester);
    expect(
      find.text(
        'Your internship starts on 01 Feb 2027. You can’t send a review now.',
      ),
      findsOneWidget,
    );
    expect(button(tester), isNull);

    adapter.routes[_prefill] = started;
    await pullToRefresh(tester, find.text('December 2026'));
    expect(find.textContaining('starts on'), findsNothing);
    expect(button(tester)?.label, 'Write your review');
  });

  testWidgets('one in a state the app doesn’t know is still there', (
    tester,
  ) async {
    answerList([
      {...december, 'status': 'ODD'},
    ]);
    await pump(tester);
    expect(rows(tester), [('December 2026', '')]);
  });

  group('a failure', () {
    testWidgets('can be tried again, and shows that it loads', (tester) async {
      final works = adapter.routes[_list]!;
      adapter.routes[_list] = (_) => internRefusal('Down.', status: 500);
      await pump(tester);
      expect(find.text('Down.'), findsOneWidget);

      final reply = Completer<void>();
      adapter
        ..routes[_list] = works
        ..holds[_list] = reply.future;
      await tester.tap(find.text('Retry'));
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text('Retry'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);

      reply.complete();
      await settleIntern(tester);
      expect(rows(tester), [november2026]);
    });

    testWidgets('of the month doesn’t hide the reviews', (tester) async {
      final works = adapter.routes[_month]!;
      adapter.routes[_month] = (_) => internRefusal('Down.', status: 500);
      await pump(tester);
      expect(rows(tester), [november2026]);
      expect(find.text('Down.'), findsOneWidget);
      expect(find.text('Write your review'), findsNothing);

      final reply = Completer<void>();
      adapter
        ..routes[_month] = works
        ..holds[_month] = reply.future;
      await tester.tap(find.text('Retry'));
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text('Down.'), findsNothing);
      expect(rows(tester), [november2026]);

      reply.complete();
      await settleIntern(tester);
      expect(find.text('December 2026'), findsOneWidget);
      expect(button(tester)?.label, 'Write your review');
    });

    testWidgets('of a refresh is said, and keeps what is there', (
      tester,
    ) async {
      await pump(tester);
      adapter
        ..routes[_list] = ((_) => const FakeResponse(-1, null))
        ..routes[_month] = (_) => const FakeResponse(-1, null);
      await pullToRefresh(tester, find.text('December 2026'));
      expect(find.textContaining('Could not reach the server'), findsOneWidget);
      await letToastLeave(tester);
      expect(rows(tester), [november2026]);
      expect(find.text('December 2026'), findsOneWidget);
      expect(button(tester)?.label, 'Write your review');
    });
  });

  testWidgets('pull-to-refresh loads all of the page again', (tester) async {
    await pump(tester);
    answerMonth('intern_review_month_pending');
    answerList([december, november]);
    await pullToRefresh(tester, find.text('December 2026'));
    expect(pill(tester)?.label, 'Waiting for approval');
    expect(rows(tester), hasLength(2));
    // It says whether a review can be sent.
    expect(sentTo(adapter, _status), hasLength(2));
  });

  testWidgets('the next page comes by itself', (tester) async {
    adapter.routes[_list] = (request) => FakeResponse(
      200,
      request.uri.queryParameters['pageIndex'] == '1'
          ? internPageOf([december], hasNext: true, count: 2)
          : internPageOf([november], count: 2),
    );
    await pump(tester);
    expect(rows(tester), hasLength(2));
    expect(sentTo(adapter, _list), hasLength(2));
  });

  group('coming back from a review', () {
    const detail = 'GET $internBase/monthly-reviews/review-dec/';
    final row = find.descendant(
      of: find.byType(MuFeedRow),
      matching: find.text('December 2026', findRichText: true),
    );

    setUp(() {
      answerMonth('intern_review_month_pending');
      answerList([december, november]);
      adapter.routes[detail] = (_) =>
          FakeResponse(200, internEnvelope(december));
    });

    testWidgets('nothing is loaded again when it is as before', (tester) async {
      await pump(tester);
      await tap(tester, row);
      expect(find.text('Testing on small screens.'), findsOneWidget);
      await goBack(tester);

      expect(rows(tester), hasLength(2));
      expect(sentTo(adapter, _list), hasLength(1));
      expect(sentTo(adapter, _month), hasLength(1));

      // But its page always is.
      await tap(tester, row);
      expect(sentTo(adapter, detail), hasLength(2));
    });

    testWidgets('one that was sent back meanwhile says so everywhere', (
      tester,
    ) async {
      final rejected = {
        ...december,
        'status': 'REJECTED',
        'review_note': 'Too short.',
      };
      await pump(tester);
      adapter.routes[detail] = (_) =>
          FakeResponse(200, internEnvelope(rejected));
      await tap(tester, row);
      expect(find.text('Not approved'), findsOneWidget);

      // The list is slow to load again, and so is the month.
      final reply = Completer<void>();
      adapter
        ..holds[_list] = Completer<void>().future
        ..holds[_month] = reply.future;
      answerMonth('intern_review_month_rejected');
      await goBack(tester);
      expect(rows(tester).first, (
        'December 2026',
        'Not approved · With a note',
      ));
      expect(find.text('Waiting for approval'), findsNothing);
      expect(find.text('Change your review'), findsNothing);

      reply.complete();
      await settleIntern(tester);
      expect(pill(tester)?.label, 'Not approved');
      expect(button(tester)?.label, 'Change and send again');
    });

    testWidgets('one that was changed there never says what it said', (
      tester,
    ) async {
      await pump(tester);
      await tap(tester, row);
      await tap(tester, find.widgetWithText(MuButton, 'Change your review'));
      adapter.routes['PATCH $internBase/monthly-reviews/review-dec/'] = (_) {
        // Its new state can't be loaded.
        adapter
          ..routes[detail] = ((_) => internRefusal('Down.', status: 500))
          ..routes[_month] = (_) => internRefusal('Down.', status: 500);
        return FakeResponse(
          200,
          loadFixture('serializer/intern_review_changed'),
        );
      };
      await tester.enterText(find.byType(TextField).at(1), 'Time zones.');
      await tap(tester, find.widgetWithText(MuButton, 'Save changes'));
      await letToastLeave(tester);

      final reply = Completer<void>();
      adapter.holds[_list] = reply.future;
      await goBack(tester);
      expect(rows(tester), isEmpty);
      expect(find.byType(MuDotsLoader), findsOneWidget);
      reply.complete();
      await settleIntern(tester);
      expect(rows(tester), hasLength(2));
      expect(find.text('Down.'), findsOneWidget);
    });
  });

  group('after the form', () {
    testWidgets('a new review is there, and never the old state', (
      tester,
    ) async {
      await pump(tester, size: const Size(360, 2400));
      await tap(tester, find.widgetWithText(MuButton, 'Write your review'));
      final list = Completer<void>();
      final month = Completer<void>();
      adapter.routes['POST $internBase/monthly-reviews/'] = (_) {
        answerMonth('intern_review_month_pending');
        answerList([december, november]);
        adapter
          ..holds[_list] = list.future
          ..holds[_month] = month.future;
        return FakeResponse(200, loadFixture('serializer/intern_review_sent'));
      };
      await tester.enterText(
        find.byType(TextField).first,
        'Testing on small screens.',
      );
      await tap(tester, find.widgetWithText(MuButton, 'Send review'));

      expect(find.text('Review sent.'), findsOneWidget);
      expect(find.byType(TextField), findsNothing);
      expect(rows(tester), isEmpty);
      expect(find.text('Write your review'), findsNothing);

      list.complete();
      await settleIntern(tester);
      expect(rows(tester), [
        ('December 2026', 'Waiting for approval'),
        november2026,
      ]);
      // The month is still on its way.
      expect(find.text('Write your review'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);

      month.complete();
      await settleIntern(tester);
      expect(pill(tester)?.label, 'Waiting for approval');
      expect(button(tester)?.label, 'Change your review');
      await letToastLeave(tester);
    });

    testWidgets('nor after an attempt whose answer got lost', (tester) async {
      await pump(tester, size: const Size(360, 2400));
      await tap(tester, find.widgetWithText(MuButton, 'Write your review'));
      adapter.routes['POST $internBase/monthly-reviews/'] = (_) {
        adapter
          ..routes[_list] = ((_) => const FakeResponse(-1, null))
          ..routes[_month] = (_) => const FakeResponse(-1, null);
        return const FakeResponse(-1, null);
      };
      await tester.enterText(
        find.byType(TextField).first,
        'Testing on small screens.',
      );
      await tap(tester, find.widgetWithText(MuButton, 'Send review'));
      await letToastLeave(tester);
      await goBack(tester);
      await tap(tester, find.text('Discard'));
      expect(find.byType(TextField), findsNothing);
      expect(rows(tester), isEmpty);
      expect(find.textContaining('You can send your review'), findsNothing);
      expect(find.text('Write your review'), findsNothing);
      expect(find.text('Retry'), findsWidgets);
    });

    testWidgets('leaving it keeps everything, as new as the form was', (
      tester,
    ) async {
      await pump(tester);
      // The Lead sent the review back since the list was loaded. The list
      // itself takes long to load again.
      adapter.holds[_list] = Completer<void>().future;
      answerMonth('intern_review_month_rejected');
      adapter.routes['GET $internBase/monthly-reviews/review-dec/'] = (_) =>
          FakeResponse(
            200,
            internEnvelope({...december, 'status': 'REJECTED'}),
          );
      await tap(tester, find.widgetWithText(MuButton, 'Write your review'));
      expect(find.widgetWithText(MuButton, 'Send again'), findsOneWidget);
      await goBack(tester);
      expect(rows(tester), [november2026]);
      expect(pill(tester)?.label, 'Not approved');
    });
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    answerMonth('intern_review_month_rejected');
    await pump(tester, size: const Size(360, 640), textScale: 2);
    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(
      find.text('November 2026', findRichText: true),
      200,
    );
    expect(tester.takeException(), isNull);
    expect(
      find.widgetWithText(MuButton, 'Change and send again'),
      findsOneWidget,
    );
  });
}
