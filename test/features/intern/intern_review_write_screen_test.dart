import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _list = 'GET $internBase/monthly-reviews/';
const _month = 'GET $internBase/monthly-reviews/prefill/';
const _detail = 'GET $internBase/monthly-reviews/review-dec/';
const _send = 'POST $internBase/monthly-reviews/';
const _change = 'PATCH $internBase/monthly-reviews/review-dec/';
const _form = '/intern/monthly-review/write';

/// Writing the review of a month. Today is Wednesday 30 December 2026:
/// December's can be sent until Saturday 2 January.
void main() {
  late FakeHttpAdapter adapter;

  final november = internReviewJson('intern_review');
  final december = internReviewJson('intern_review_pending');

  FakeResponse recorded(String name, {int status = 200}) =>
      FakeResponse(status, loadFixture('serializer/$name'));

  void answerMonth(String name) =>
      adapter.routes[_month] = (_) => recorded(name);

  /// Makes the backend have December's [review].
  void have(Map<String, dynamic> review) => adapter
    ..routes[_list] = ((_) =>
        FakeResponse(200, internPageOf([review, november])))
    ..routes[_detail] = (_) => FakeResponse(200, internEnvelope(review));

  setUp(() {
    adapter = internAdapter();
    adapter.routes[_send] = (_) => recorded('intern_review_sent');
    adapter.routes[_change] = (_) => recorded('intern_review_changed');
  });

  /// December's review waits for the Lead.
  void havePending([Map<String, dynamic> changes = const {}]) {
    answerMonth('intern_review_month_pending');
    have({...december, ...changes});
  }

  /// The Lead sent December's review back.
  void haveRejected([Map<String, dynamic> changes = const {}]) {
    answerMonth('intern_review_month_rejected');
    have({
      ...december,
      'status': 'REJECTED',
      'review_note': 'Please write about the search page too.',
      'reviewed_by': november['reviewed_by'],
      ...changes,
    });
  }

  Future<GoRouter> pump(
    WidgetTester tester, {
    String location = _form,
    DateTime Function()? clock,
    Size size = const Size(360, 2600),
    double textScale = 1,
  }) => pumpIntern(
    tester,
    adapter,
    location,
    clock: clock,
    size: size,
    textScale: textScale,
  );

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await settleIntern(tester);
  }

  /// The text field called [label].
  Finder field(String label) => find.descendant(
    of: find.byWidgetPredicate(
      (widget) => widget is MuTextField && widget.label == label,
    ),
    matching: find.byType(TextField),
  );

  const learnings = 'What you learned';
  const difficult = 'What was difficult';
  const plan = 'Your plan for January 2027';
  const ownWords = 'Your month in your own words';
  const heldUp = 'What held you up (optional)';
  const suggestions = 'Suggestions (optional)';

  String typed(WidgetTester tester, String label) =>
      tester.widget<TextField>(field(label)).controller!.text;

  String? error(WidgetTester tester, String label) => tester
      .widgetList<MuTextField>(find.byType(MuTextField))
      .singleWhere((each) => each.label == label)
      .error;

  Finder rating(String label) => find.widgetWithText(MuFilterChip, label);

  bool isRated(WidgetTester tester, String label) =>
      tester.widget<MuFilterChip>(rating(label)).selected;

  /// The button under the form.
  MuButton button(WidgetTester tester) =>
      tester.widget<MuButton>(find.byType(MuButton));

  Finder submit(String label) => find.widgetWithText(MuButton, label);

  /// What was sent to [route], in order.
  List<Object?> sent(String route) => [
    for (final request in adapter.requests)
      if ('${request.method} ${request.uri.path}' == route) request.data,
  ];

  /// All of a review's fields: the backend keeps what isn't sent.
  Map<String, Object?> all(Map<String, Object?> filledIn) => {
    'monthly_review': null,
    'rating': null,
    'learnings': null,
    'challenges_faced': null,
    'next_month_plan': null,
    'blockers': null,
    'suggestions': null,
    ...filledIn,
  };

  /// Fills in the review that was recorded.
  Future<void> fillIn(WidgetTester tester) async {
    await tap(tester, rating('Excellent'));
    await tester.enterText(field(learnings), ' Testing on small screens. ');
    await tester.enterText(field(plan), 'Ship the checklist.');
    await tester.pump();
  }

  const sentText = {
    'rating': 5,
    'learnings': 'Testing on small screens.',
    'next_month_plan': 'Ship the checklist.',
  };

  const nothingWritten =
      'Write about your month, here or in one of the three fields above.';

  testWidgets('sends what was filled in, nothing else', (tester) async {
    await pump(tester, location: '/intern/monthly-review');
    await tap(tester, submit('Write your review'));
    expect(find.text('December 2026'), findsOneWidget);
    expect(
      find.text(
        'Look back at your month. You can send your review until the end of '
        'Sat 2 Jan.',
      ),
      findsOneWidget,
    );
    await fillIn(tester);
    await tap(tester, submit('Send review'));

    expect(sent(_send), [all(sentText)]);
    expect(find.text('Review sent.'), findsOneWidget);
    expect(field(learnings), findsNothing);
    expect(find.text('YOUR REVIEWS'), findsOneWidget);
    await letToastLeave(tester);
  });

  testWidgets('sends each field under its name', (tester) async {
    await pump(tester);
    await tap(tester, rating('Very challenging'));
    for (final (i, label) in [
      learnings,
      difficult,
      plan,
      ownWords,
      heldUp,
      suggestions,
    ].indexed) {
      await tester.enterText(field(label), 'text $i');
    }
    await tap(tester, submit('Send review'));
    expect(sent(_send), [
      {
        'rating': 1,
        'learnings': 'text 0',
        'challenges_faced': 'text 1',
        'next_month_plan': 'text 2',
        'monthly_review': 'text 3',
        'blockers': 'text 4',
        'suggestions': 'text 5',
      },
    ]);
    await letToastLeave(tester);
  });

  testWidgets('asks for one of the four texts, and any will do', (
    tester,
  ) async {
    await pump(tester);
    await tap(tester, rating('Good'));
    await tester.enterText(field(heldUp), 'Server access.');
    for (final label in [learnings, difficult, plan, ownWords]) {
      await tap(tester, submit('Send review'));
      expect(error(tester, ownWords), nothingWritten);
      await tester.enterText(field(label), 'x');
      await tester.pump();
      expect(error(tester, ownWords), isNull, reason: label);
      await tester.enterText(field(label), ' ');
    }
    expect(sent(_send), isEmpty);
  });

  testWidgets('what held you up isn’t one of them, nor are suggestions', (
    tester,
  ) async {
    await pump(tester);
    await tap(tester, submit('Send review'));
    for (final label in [heldUp, suggestions]) {
      await tester.enterText(field(label), 'x');
      await tester.pump();
      expect(error(tester, ownWords), nothingWritten, reason: label);
    }
  });

  testWidgets('a text that is too long is refused, not cut', (tester) async {
    await pump(tester, size: const Size(360, 4000));
    const limits = {
      learnings: 2000,
      difficult: 2000,
      plan: 2000,
      ownWords: 5000,
      heldUp: 2000,
      suggestions: 2000,
    };
    for (final MapEntry(key: label, value: max) in limits.entries) {
      await tester.enterText(field(label), 'a' * (max + 1));
    }
    await tap(tester, submit('Send review'));
    expect(sent(_send), isEmpty);
    for (final MapEntry(key: label, value: max) in limits.entries) {
      expect(typed(tester, label), hasLength(max + 1));
      expect(
        error(tester, label),
        'Use at most ${max == 5000 ? '5,000' : '2,000'} characters.',
        reason: label,
      );
    }
  });

  testWidgets('a rating can be taken back', (tester) async {
    await pump(tester);
    await tap(tester, rating('Good'));
    expect(isRated(tester, 'Good'), isTrue);
    await tap(tester, rating('Challenging'));
    expect(isRated(tester, 'Good'), isFalse);
    expect(isRated(tester, 'Challenging'), isTrue);
    await tap(tester, rating('Challenging'));
    expect(isRated(tester, 'Challenging'), isFalse);

    await tester.enterText(field(learnings), 'Testing.');
    await tap(tester, submit('Send review'));
    expect(sent(_send), [
      all({'learnings': 'Testing.'}),
    ]);
    await letToastLeave(tester);
  });

  testWidgets('shows the month’s tasks and leave, which the backend adds', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('TASKS IN DECEMBER 2026'), findsOneWidget);
    expect(find.byType(MuFeedRow), findsNWidgets(7));
    expect(
      find.text(
        'The ones you completed or submitted are added to your review. '
        'Whoever decides on it also sees your leave that month: 2 days so '
        'far.',
      ),
      findsOneWidget,
    );
  });

  group('one that waits', () {
    setUp(havePending);

    testWidgets('is filled in, without the backend’s summary', (tester) async {
      await pump(tester);
      expect(
        find.text(
          'Your Lead or an admin decides on it. Until then you can change it, '
          'up to the end of Sat 2 Jan.',
        ),
        findsOneWidget,
      );
      expect(isRated(tester, 'Excellent'), isTrue);
      expect(typed(tester, learnings), 'Testing on small screens.');
      expect(typed(tester, difficult), '');
      expect(typed(tester, plan), 'Ship the checklist.');
      expect(typed(tester, ownWords), '');
    });

    testWidgets('is changed, not sent again', (tester) async {
      await pump(tester);
      await tester.enterText(field(difficult), 'Time zones.');
      await tester.enterText(field(plan), '');
      await tap(tester, submit('Save changes'));
      expect(sent(_change), [
        all({
          'rating': 5,
          'learnings': 'Testing on small screens.',
          'challenges_faced': 'Time zones.',
        }),
      ]);
      expect(sent(_send), isEmpty);
      expect(find.text('Changes saved.'), findsOneWidget);
      expect(field(learnings), findsNothing);
      await letToastLeave(tester);
    });

    testWidgets('and wasn’t changed is left as it is', (tester) async {
      await pump(tester, location: '/intern/monthly-review');
      await tap(tester, submit('Change your review'));
      await tester.enterText(field(learnings), 'Testing on small screens. ');
      await tap(tester, submit('Save changes'));
      expect(field(learnings), findsNothing);
      expect(sent(_change), isEmpty);
      expect(find.text('Changes saved.'), findsNothing);
    });

    testWidgets('is sent all the same after an attempt that failed', (
      tester,
    ) async {
      await pump(tester);
      final works = adapter.routes[_change]!;
      adapter.routes[_change] = (_) => const FakeResponse(-1, null);
      await tester.enterText(field(difficult), 'Time zones.');
      await tap(tester, submit('Save changes'));
      expect(find.textContaining('Could not reach the server'), findsOneWidget);
      await letToastLeave(tester);

      // That can have been saved, with only its answer lost.
      adapter.routes[_change] = works;
      await tester.enterText(field(difficult), '');
      await tap(tester, submit('Save changes'));
      expect(sent(_change), [
        all({...sentText, 'challenges_faced': 'Time zones.'}),
        all(sentText),
      ]);
      expect(field(learnings), findsNothing);
      await letToastLeave(tester);
    });
  });

  testWidgets('one that was sent back says why, and is sent again', (
    tester,
  ) async {
    haveRejected();
    await pump(tester);
    expect(find.text('Meera Nair wrote'), findsOneWidget);
    expect(
      find.text('Please write about the search page too.'),
      findsOneWidget,
    );
    expect(
      find.text(
        'You can change it and send it again until the end of Sat 2 Jan.',
      ),
      findsOneWidget,
    );
    expect(typed(tester, learnings), 'Testing on small screens.');

    await tester.enterText(field(ownWords), 'I built the **search page**.');
    await tap(tester, submit('Send again'));
    expect(sent(_send), [
      all({...sentText, 'monthly_review': 'I built the **search page**.'}),
    ]);
    expect(sent(_change), isEmpty);
    expect(find.text('Review sent.'), findsOneWidget);
    await letToastLeave(tester);
  });

  testWidgets('waits, with everything switched off, and sends once', (
    tester,
  ) async {
    await pump(tester);
    await fillIn(tester);
    final reply = Completer<void>();
    adapter.holds[_send] = reply.future;
    await tester.tap(submit('Send review'));
    await tester.tap(submit('Send review'));
    await settleIntern(tester);

    for (final each in tester.widgetList<MuTextField>(
      find.byType(MuTextField),
    )) {
      expect(each.enabled, isFalse, reason: each.label);
    }
    for (final chip in tester.widgetList<MuFilterChip>(
      find.byType(MuFilterChip),
    )) {
      expect(chip.onTap, isNull, reason: chip.label);
    }
    // It can't be left behind while it saves.
    await goBack(tester);
    expect(field(learnings), findsOneWidget);

    reply.complete();
    await settleIntern(tester);
    expect(sent(_send), hasLength(1));
    expect(field(learnings), findsNothing);
    await letToastLeave(tester);
  });

  testWidgets('from a link leads to the list, but not to the old one', (
    tester,
  ) async {
    final router = await pump(tester, location: '/intern/monthly-review');
    expect(submit('Write your review'), findsOneWidget);
    router.go(_form);
    await settleIntern(tester);
    await fillIn(tester);
    final list = Completer<void>();
    final month = Completer<void>();
    adapter.routes[_send] = (_) {
      havePending();
      adapter
        ..holds[_list] = list.future
        ..holds[_month] = month.future;
      return recorded('intern_review_sent');
    };
    await tap(tester, submit('Send review'));
    expect(field(learnings), findsNothing);
    expect(find.byType(MuFeedRow), findsNothing);
    expect(find.byType(MuDotsLoader), findsOneWidget);

    list.complete();
    await settleIntern(tester);
    expect(find.byType(MuFeedRow), findsNWidgets(2));
    expect(submit('Write your review'), findsNothing);

    month.complete();
    await settleIntern(tester);
    expect(submit('Change your review'), findsOneWidget);
    await letToastLeave(tester);
  });

  group('a refusal', () {
    testWidgets('of a field is under it, and nothing is lost', (tester) async {
      await pump(tester);
      await fillIn(tester);
      adapter.routes[_send] = (_) => FakeResponse(400, {
        ...loadFixture('serializer/intern_review_refused_empty'),
        'response': {
          'next_month_plan': ['Say more.'],
        },
      });
      await tap(tester, submit('Send review'));
      expect(error(tester, plan), 'Say more.');
      expect(typed(tester, plan), 'Ship the checklist.');
      expect(find.byIcon(LucideIcons.alertTriangle), findsNothing);

      // Another try starts without it.
      final reply = Completer<void>();
      adapter.holds[_send] = reply.future;
      await tap(tester, submit('Send review'));
      expect(error(tester, plan), isNull);
      reply.complete();
      await settleIntern(tester);
      expect(error(tester, plan), 'Say more.');

      await tester.enterText(field(plan), 'Ship the checklist and the icons.');
      await tester.pump();
      expect(error(tester, plan), isNull);
    });

    testWidgets('of a field is said at once', (tester) async {
      await pump(tester);
      await fillIn(tester);
      adapter.routes[_send] = (_) {
        // What can be sent now takes long to load.
        adapter.holds[_month] = Completer<void>().future;
        return FakeResponse(400, {
          ...loadFixture('serializer/intern_review_refused_empty'),
          'response': {
            'next_month_plan': ['Say more.'],
          },
        });
      };
      await tap(tester, submit('Send review'));
      expect(error(tester, plan), 'Say more.');
      expect(button(tester).loading, isFalse);
    });

    testWidgets('of the rating is under it', (tester) async {
      await pump(tester);
      await fillIn(tester);
      adapter.routes[_send] = (_) => FakeResponse(400, {
        ...loadFixture('serializer/intern_review_refused_empty'),
        'response': {
          'rating': ['Pick another.'],
        },
      });
      await tap(tester, submit('Send review'));
      expect(find.text('Pick another.'), findsOneWidget);
      await tap(tester, rating('Good'));
      expect(find.text('Pick another.'), findsNothing);
    });

    testWidgets('of the whole is a toast', (tester) async {
      await pump(tester);
      await fillIn(tester);
      adapter.routes[_send] = (_) =>
          internRefusal('Your internship starts on 01 Feb 2027.');
      await tap(tester, submit('Send review'));
      expect(
        find.text('Your internship starts on 01 Feb 2027.'),
        findsOneWidget,
      );
      expect(button(tester).onPressed, isNotNull);
      await letToastLeave(tester);
    });

    testWidgets('is said also when what changed can’t be found out', (
      tester,
    ) async {
      await pump(tester);
      await fillIn(tester);
      adapter
        ..routes[_send] = ((_) =>
            recorded('intern_review_duplicate', status: 409))
        ..routes[_list] = ((_) => internRefusal('Down.', status: 500))
        ..routes[_month] = (_) => internRefusal('Down.', status: 500);
      await tap(tester, submit('Send review'));
      expect(
        find.text('A review for December 2026 has already been submitted.'),
        findsOneWidget,
      );
      expect(typed(tester, learnings), ' Testing on small screens. ');
      await letToastLeave(tester);
    });
  });

  group('once a review was sent already', () {
    const again =
        'A review for this month was sent already. Saving again replaces it.';

    testWidgets('it is fine when it is this one: only the answer was lost', (
      tester,
    ) async {
      await pump(tester);
      await fillIn(tester);
      adapter.routes[_send] = (_) => const FakeResponse(-1, null);
      await tap(tester, submit('Send review'));
      expect(find.textContaining('Could not reach the server'), findsOneWidget);
      expect(field(learnings), findsOneWidget);
      await letToastLeave(tester);

      have(december);
      adapter.routes[_send] = (_) {
        answerMonth('intern_review_month_pending');
        return recorded('intern_review_duplicate', status: 409);
      };
      await tap(tester, submit('Send review'));
      expect(find.text('Review sent.'), findsOneWidget);
      expect(field(learnings), findsNothing);
      await letToastLeave(tester);
    });

    testWidgets('another one can be replaced', (tester) async {
      await pump(tester);
      await fillIn(tester);
      adapter.routes[_send] = (_) {
        havePending({
          'task_remarks': {'learnings': 'Written on the web.'},
        });
        return recorded('intern_review_duplicate', status: 409);
      };
      await tap(tester, submit('Send review'));
      expect(find.text(again), findsOneWidget);
      // What was typed is still there.
      expect(typed(tester, learnings), ' Testing on small screens. ');
      expect(typed(tester, plan), 'Ship the checklist.');
      await letToastLeave(tester);

      await tap(tester, submit('Save changes'));
      expect(sent(_change), [all(sentText)]);
      expect(find.text('Changes saved.'), findsOneWidget);
      expect(field(learnings), findsNothing);
      await letToastLeave(tester);
    });

    testWidgets('the form says so by itself when it hears of it', (
      tester,
    ) async {
      await pump(tester);
      await fillIn(tester);
      adapter.routes[_send] = (_) {
        // It got there, only its answer is lost.
        havePending();
        return const FakeResponse(-1, null);
      };
      await tap(tester, submit('Send review'));
      expect(find.text(again), findsOneWidget);
      expect(submit('Save changes'), findsOneWidget);
      await letToastLeave(tester);
    });
  });

  group('when the Lead decides meanwhile', () {
    /// Changes the review that waits, but the Lead was faster.
    Future<void> save(
      WidgetTester tester,
      VoidCallback decide, {
      DateTime Function()? clock,
    }) async {
      havePending();
      await pump(tester, clock: clock);
      await tester.enterText(field(difficult), 'Time zones.');
      adapter.routes[_change] = (_) {
        decide();
        return recorded('intern_review_not_pending', status: 400);
      };
      await tap(tester, submit('Save changes'));
    }

    testWidgets('and sends it back, it can be sent again', (tester) async {
      await save(tester, haveRejected);
      expect(
        find.text(
          'This review wasn’t approved. You can change it and send it again.',
        ),
        findsOneWidget,
      );
      expect(
        find.text('Please write about the search page too.'),
        findsOneWidget,
      );
      expect(typed(tester, difficult), 'Time zones.');
      await letToastLeave(tester);

      await tap(tester, submit('Send again'));
      expect(sent(_send), [
        all({...sentText, 'challenges_faced': 'Time zones.'}),
      ]);
      await letToastLeave(tester);
    });

    testWidgets('and approves it, nothing can be sent any more', (
      tester,
    ) async {
      var now = internTestNow;
      await save(clock: () => now, tester, () {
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
        have({...december, 'status': 'APPROVED'});
      });
      const closed =
          'This review is approved already. It can’t be changed any more.';
      // As a toast, and on the page for good.
      expect(find.text(closed), findsNWidgets(2));
      expect(button(tester).onPressed, isNull);
      await letToastLeave(tester);
      expect(find.text(closed), findsOneWidget);
      // What was typed can still be read and copied.
      expect(typed(tester, difficult), 'Time zones.');

      // Nor does the end of the month change that.
      now = DateTime.utc(2027, 1, 3, 5);
      answerMonth('intern_review_month_closed');
      await leaveAndComeBack(tester);
      expect(find.text(closed), findsOneWidget);
      expect(find.textContaining('It’s too late'), findsNothing);
    });
  });

  for (final (status, refusal, month, says) in [
    (
      400,
      'intern_review_refused_closed',
      'intern_review_month_closed',
      'It’s too late now to send your review for December 2026.',
    ),
    (
      409,
      'intern_review_duplicate',
      'intern_review_month_pending',
      'A review for this month was sent already. Saving again replaces it.',
    ),
  ]) {
    testWidgets('a refusal ($status) waits until it is known what changed', (
      tester,
    ) async {
      await pump(tester);
      await fillIn(tester);
      final reply = Completer<void>();
      adapter.routes[_send] = (_) {
        // Written on the web.
        have({...december, 'suggestions': 'More coffee.'});
        answerMonth(month);
        adapter.holds[_month] = reply.future;
        return recorded(refusal, status: status);
      };
      await tap(tester, submit('Send review'));
      expect(button(tester).loading, isTrue);
      expect(find.byIcon(LucideIcons.alertTriangle), findsNothing);

      reply.complete();
      await settleIntern(tester);
      expect(button(tester).loading, isFalse);
      expect(find.byIcon(LucideIcons.alertTriangle), findsOneWidget);
      expect(find.text(says), findsWidgets);
      await letToastLeave(tester);
    });
  }

  testWidgets('once the month is over nothing can be sent any more', (
    tester,
  ) async {
    await pump(tester);
    await fillIn(tester);
    adapter.routes[_send] = (_) {
      answerMonth('intern_review_month_closed');
      return recorded('intern_review_refused_closed', status: 400);
    };
    await tap(tester, submit('Send review'));
    const over = 'It’s too late now to send your review for December 2026.';
    expect(find.text(over), findsNWidgets(2));
    expect(button(tester).onPressed, isNull);
    await letToastLeave(tester);
    expect(find.text(over), findsOneWidget);
    expect(find.text('December 2026'), findsOneWidget);
    expect(typed(tester, learnings), ' Testing on small screens. ');
    expect(sent(_send), hasLength(1));
  });

  for (final (name, have, label, over) in [
    (
      'one that waits',
      havePending,
      'Save changes',
      'It’s too late now to change your review for December 2026.',
    ),
    (
      'one that was sent back',
      haveRejected,
      'Send again',
      'It’s too late now to send your review for December 2026 again.',
    ),
  ]) {
    testWidgets('nor can $name', (tester) async {
      have();
      await pump(tester);
      await tester.enterText(field(difficult), 'Time zones.');
      for (final route in [_send, _change]) {
        adapter.routes[route] = (_) {
          answerMonth('intern_review_month_closed');
          return recorded('intern_review_refused_closed', status: 400);
        };
      }
      await tap(tester, submit(label));
      expect(find.text(over), findsNWidgets(2));
      expect(button(tester).onPressed, isNull);
      await letToastLeave(tester);
    });
  }

  testWidgets('what changed while it was sent is said, not the failure', (
    tester,
  ) async {
    var now = internTestNow;
    await pump(tester, clock: () => now);
    await fillIn(tester);
    final reply = Completer<void>();
    adapter
      ..routes[_send] = ((_) => const FakeResponse(-1, null))
      ..holds[_send] = reply.future;
    await tap(tester, submit('Send review'));

    now = DateTime.utc(2027, 1, 3, 5);
    answerMonth('intern_review_month_closed');
    await leaveAndComeBack(tester);
    // The page stands still as long as the form is on its way.
    const over = 'It’s too late now to send your review for December 2026.';
    expect(button(tester).loading, isTrue);
    expect(find.text(over), findsNothing);

    // What came in meanwhile counts, also when nothing can be loaded now.
    adapter.routes[_month] = (_) => const FakeResponse(-1, null);
    reply.complete();
    await settleIntern(tester);
    expect(find.textContaining('Could not reach the server'), findsNothing);
    expect(find.text(over), findsNWidgets(2));
    await letToastLeave(tester);
  });

  testWidgets('offline it says so, and can be sent again', (tester) async {
    await pump(tester);
    await fillIn(tester);
    final works = adapter.routes[_send]!;
    adapter.routes[_send] = (_) => const FakeResponse(-1, null);
    await tap(tester, submit('Send review'));
    expect(find.textContaining('Could not reach the server'), findsOneWidget);
    expect(typed(tester, learnings), ' Testing on small screens. ');
    await letToastLeave(tester);

    adapter.routes[_send] = works;
    await tap(tester, submit('Send review'));
    expect(sent(_send), hasLength(2));
    expect(field(learnings), findsNothing);
    await letToastLeave(tester);
  });

  group('a task', () {
    Future<void> openOne(WidgetTester tester) async {
      serveInternTask(adapter, 'task-otp');
      await pump(tester);
      await fillIn(tester);
      await tap(tester, find.textContaining('Login page with OTP'));
      expect(field(learnings), findsNothing);
    }

    testWidgets('opens, and the form is as it was, with the task as it is', (
      tester,
    ) async {
      await openOne(tester);
      final tasks =
          (internFixture('intern_review_month')['response']
                  as Map<String, dynamic>)['tasks']
              as List<dynamic>;
      adapter.routes[_month] = (_) => FakeResponse(
        200,
        internFixture('intern_review_month', {
          'tasks': [tasks.first],
        }),
      );
      await goBack(tester);
      expect(typed(tester, learnings), ' Testing on small screens. ');
      expect(isRated(tester, 'Excellent'), isTrue);
      expect(find.byType(MuFeedRow), findsOneWidget);
      // Nothing about the review itself changed.
      expect(find.byIcon(LucideIcons.alertTriangle), findsNothing);
      expect(submit('Send review'), findsOneWidget);
    });

    testWidgets('keeps the form when the month can’t be loaded again', (
      tester,
    ) async {
      await openOne(tester);
      adapter.routes[_month] = (_) => const FakeResponse(-1, null);
      await goBack(tester);
      expect(typed(tester, learnings), ' Testing on small screens. ');
      expect(find.byType(MuFeedRow), findsNWidgets(7));
    });

    testWidgets('and what happened to the review meanwhile is said', (
      tester,
    ) async {
      await openOne(tester);
      havePending();
      await goBack(tester);
      expect(
        find.text(
          'A review for this month was sent already. Saving again replaces '
          'it.',
        ),
        findsOneWidget,
      );
      expect(submit('Save changes'), findsOneWidget);
      expect(typed(tester, learnings), ' Testing on small screens. ');
      await letToastLeave(tester);
    });
  });

  testWidgets(
    'a task that was open as the role went closes, and nothing else',
    (tester) async {
      serveInternTask(adapter, 'task-otp');
      final router = await pump(tester);
      await tap(tester, find.textContaining('Login page with OTP'));
      final info = internFixture('user_info_intern', {
        'roles': ['Student'],
      });
      final refusal = loadFixture('serializer/intern_no_role');
      adapter.routes
        ..updateAll(
          (route, reply) => route.contains(internBase)
              ? (_) => FakeResponse(403, refusal)
              : reply,
        )
        ..['GET /api/v1/dashboard/user/info/'] = (_) => FakeResponse(200, info);
      await pullToRefresh(tester, find.byType(RefreshIndicator));
      expect(find.text('Not available'), findsOneWidget);
      await letToastLeave(tester);

      // The form under it goes with the next page that is opened.
      unawaited(router.push('/home'));
      await settleIntern(tester);
      await goBack(tester);
      await goBack(tester);
      expect(tester.takeException(), isNull);
      expect(find.text('Not available'), findsOneWidget);
    },
  );

  group('without anything to send', () {
    Future<void> check(WidgetTester tester, String why) async {
      await pump(tester);
      expect(find.text('Nothing to send now'), findsOneWidget);
      expectNothingPictured(tester);
      expect(find.text(why), findsOneWidget);
      expect(find.byType(TextField), findsNothing);

      // Opened by a link: to the list.
      await tap(tester, submit('See your reviews'));
      expect(find.text('YOUR REVIEWS'), findsOneWidget);
    }

    testWidgets('between two reviews', (tester) async {
      answerMonth('intern_review_month_closed');
      await check(
        tester,
        'You can send this review from Sat 30 Jan to Tue 2 Feb.',
      );
    });

    testWidgets('once it is approved', (tester) async {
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
      have({...december, 'status': 'APPROVED'});
      await check(tester, 'You’ve sent your review for December 2026 already.');
    });

    testWidgets('after the internship', (tester) async {
      adapter.routes['GET $internBase/overview/status/'] = (_) => FakeResponse(
        200,
        internFixture('intern_status', {'status': 'INACTIVE'}),
      );
      await check(
        tester,
        'Your internship isn’t active. You can’t send a review now.',
      );
    });
  });

  testWidgets('one that is closed goes back to the page under it', (
    tester,
  ) async {
    await pump(tester, location: '/intern/monthly-review');
    // The Lead approved it since the list was loaded.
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
    have({...december, 'status': 'APPROVED'});
    await tap(tester, submit('Write your review'));
    expect(find.text('Nothing to send now'), findsOneWidget);
    await tap(tester, submit('See your reviews'));
    expect(find.text('YOUR REVIEWS'), findsOneWidget);
    expect(find.byType(MuButton), findsNothing);
  });

  testWidgets('a failure says so, and Retry shows that it loads', (
    tester,
  ) async {
    havePending();
    final works = adapter.routes[_detail]!;
    adapter.routes[_detail] = (_) => internRefusal('Down.', status: 500);
    await pump(tester);
    expect(find.text('Down.'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);

    final reply = Completer<void>();
    adapter
      ..routes[_detail] = works
      ..holds[_detail] = reply.future;
    await tester.tap(find.text('Retry'));
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.text('Retry'), findsNothing);
    expect(find.byType(MuDotsLoader), findsOneWidget);

    reply.complete();
    await settleIntern(tester);
    expect(typed(tester, learnings), 'Testing on small screens.');
  });

  group('leaving', () {
    Future<void> open(WidgetTester tester) async {
      await pump(tester, location: '/intern/monthly-review');
      await tap(tester, submit('Write your review'));
    }

    Future<void> leave(WidgetTester tester, {required bool asks}) async {
      await goBack(tester);
      expect(
        find.textContaining('Discard'),
        asks ? findsWidgets : findsNothing,
      );
      expect(field(learnings), asks ? findsOneWidget : findsNothing);
    }

    testWidgets('an untouched form just closes', (tester) async {
      await open(tester);
      await leave(tester, asks: false);
    });

    testWidgets('one that is filled in from before, too', (tester) async {
      havePending();
      await pump(tester, location: '/intern/monthly-review');
      await tap(tester, submit('Change your review'));
      await leave(tester, asks: false);
    });

    testWidgets('asks first once the month was rated', (tester) async {
      await open(tester);
      await tap(tester, rating('Good'));
      await leave(tester, asks: true);
    });

    for (final label in [
      learnings,
      difficult,
      plan,
      ownWords,
      heldUp,
      suggestions,
    ]) {
      testWidgets('asks first once "$label" was filled in', (tester) async {
        await open(tester);
        await tester.enterText(field(label), 'x');
        await tester.pump();
        await leave(tester, asks: true);
      });
    }
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    haveRejected();
    await pump(tester, size: const Size(360, 640), textScale: 2);
    expect(tester.takeException(), isNull);
    for (final label in [learnings, plan]) {
      await tester.enterText(field(label), '');
    }
    await tap(tester, submit('Send again'));
    expect(tester.takeException(), isNull);
    // The field that is wrong is brought into view.
    expect(find.text(nothingWritten).hitTestable(), findsOneWidget);
    await tester.ensureVisible(find.textContaining('are added to your review'));
    await settleIntern(tester);
    expect(tester.takeException(), isNull);
  });
}
