import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _list = 'GET $internBase/leave/';
const _balance = 'GET $internBase/leave/balance/';
const _status = 'GET $internBase/overview/status/';
const _prefill = 'GET $internBase/timesheets/prefill/';

const _approved = 'Approved so far: 2 days casual.';

/// The requests for leave, and what became of them.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() => adapter = internAdapter());

  Future<void> pump(
    WidgetTester tester, {
    Size size = const Size(360, 900),
    double textScale = 1,
  }) => pumpIntern(
    tester,
    adapter,
    '/intern/leave',
    size: size,
    textScale: textScale,
  );

  /// What each row says.
  List<(String, String?, String?)> rows(WidgetTester tester) => [
    for (final row in tester.widgetList<MuFeedRow>(find.byType(MuFeedRow)))
      (row.subject, row.body, row.time),
  ];

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await settleIntern(tester);
  }

  /// Makes the backend say that the internship is over.
  void endInternship() => adapter.routes[_status] = (_) =>
      FakeResponse(200, internFixture('intern_status', {'status': 'INACTIVE'}));

  testWidgets('the home leads to it', (tester) async {
    await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
    await tap(tester, find.text('Ask for days off'));
    expect(find.text(_approved), findsOneWidget);
  });

  testWidgets('says what became of each request', (tester) async {
    await pump(tester);

    expect(find.text(_approved), findsOneWidget);
    expect(rows(tester), [
      ('Casual leave', '11–12 Jan 2027 · 2 days', 'Waiting for your Lead'),
      ('Emergency leave', '23 Dec 2026 · 1 day', 'Cancelled'),
      (
        'Sick leave',
        '21 Dec 2026 · 1 day',
        'Not approved · Note from your Lead',
      ),
      (
        'Casual leave',
        '14–15 Dec 2026 · 2 days',
        'Approved · Note from your Lead',
      ),
    ]);
    expect(
      [
        for (final row in tester.widgetList<MuFeedRow>(find.byType(MuFeedRow)))
          row.divider,
      ],
      [true, true, true, false],
    );
    expect(find.widgetWithText(MuButton, 'Request leave'), findsOneWidget);
  });

  testWidgets('opened again soon it is there at once', (tester) async {
    await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
    await tap(tester, find.text('Ask for days off'));
    await goBack(tester);
    final asked = sentTo(adapter, _list).length;

    adapter.holds[_list] = Completer<void>().future;
    await tap(tester, find.text('Ask for days off'));
    expect(rows(tester), hasLength(4));
    expect(find.text(_approved), findsOneWidget);
    expect(sentTo(adapter, _list), hasLength(asked));
    expect(sentTo(adapter, _balance), hasLength(1));
  });

  testWidgets('one of a kind the app doesn’t know is still there', (
    tester,
  ) async {
    adapter.routes[_list] = (_) => FakeResponse(
      200,
      internPageOf([
        internLeaveJson('leave-exam', {'leave_type': 'WFH', 'status': 'ODD'}),
      ]),
    );
    await pump(tester);
    expect(rows(tester), [('Leave', '23 Dec 2026 · 1 day', '')]);
  });

  group('without any request', () {
    setUp(
      () =>
          adapter.routes[_list] = (_) =>
              FakeResponse(200, internPageOf(const [])),
    );

    testWidgets('says what will be here', (tester) async {
      await pump(tester);
      expect(find.text('No leave yet'), findsOneWidget);
      expectNothingPictured(tester);
      expect(find.textContaining('What you ask for shows up'), findsOneWidget);
      expect(find.textContaining('approved'), findsNothing);
      expect(find.widgetWithText(MuButton, 'Request leave'), findsOneWidget);
    });

    testWidgets('or that nothing will, after the internship', (tester) async {
      endInternship();
      await pump(tester);
      expect(find.text('No leave yet'), findsOneWidget);
      expect(find.textContaining('What you ask for'), findsNothing);
      expect(
        find.text('Your internship isn’t active. You can’t request leave now.'),
        findsOneWidget,
      );
      expect(find.byType(MuButton), findsNothing);
    });
  });

  testWidgets('after the internship it can be read, and nothing asked for', (
    tester,
  ) async {
    endInternship();
    await pump(tester);
    expect(rows(tester), hasLength(4));
    expect(find.text(_approved), findsOneWidget);
    expect(
      find.text('Your internship isn’t active. You can’t request leave now.'),
      findsOneWidget,
    );
    expect(find.byType(MuButton), findsNothing);
  });

  testWidgets('before the internship starts nothing can be asked for', (
    tester,
  ) async {
    final started = adapter.routes[_prefill]!;
    adapter.routes[_prefill] = (_) => FakeResponse(
      400,
      loadFixture('serializer/intern_timesheet_prefill_upcoming'),
    );
    await pump(tester);
    expect(
      find.text(
        'Your internship starts on 01 Feb 2027. You can’t request leave now.',
      ),
      findsOneWidget,
    );
    expect(find.byType(MuButton), findsNothing);

    adapter.routes[_prefill] = started;
    await pullToRefresh(tester, find.text(_approved));
    expect(find.textContaining('starts on'), findsNothing);
    expect(find.widgetWithText(MuButton, 'Request leave'), findsOneWidget);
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
      expect(rows(tester), hasLength(4));
    });

    testWidgets('of the approved days doesn’t hide the requests', (
      tester,
    ) async {
      final works = adapter.routes[_balance]!;
      adapter.routes[_balance] = (_) => internRefusal('Down.', status: 500);
      await pump(tester);
      expect(rows(tester), hasLength(4));
      expect(find.text('Down.'), findsOneWidget);

      final reply = Completer<void>();
      adapter
        ..routes[_balance] = works
        ..holds[_balance] = reply.future;
      await tester.tap(find.text('Retry'));
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text('Down.'), findsNothing);
      expect(rows(tester), hasLength(4));

      reply.complete();
      await settleIntern(tester);
      expect(find.text(_approved), findsOneWidget);
    });

    testWidgets('of a refresh is said, and keeps the rows', (tester) async {
      await pump(tester);
      adapter.routes[_list] = (_) => const FakeResponse(-1, null);
      await pullToRefresh(tester, find.text(_approved));
      expect(find.textContaining('Could not reach the server'), findsOneWidget);
      await letToastLeave(tester);
      expect(rows(tester), hasLength(4));
      expect(find.text(_approved), findsOneWidget);
    });

    testWidgets('of the approved days on a refresh is said, too', (
      tester,
    ) async {
      await pump(tester);
      adapter.routes[_balance] = (_) => const FakeResponse(-1, null);
      await pullToRefresh(tester, find.text(_approved));
      expect(find.textContaining('Could not reach the server'), findsOneWidget);
      await letToastLeave(tester);
      expect(find.text(_approved), findsOneWidget);
    });
  });

  testWidgets('pull-to-refresh loads all of the page again', (tester) async {
    await pump(tester);
    adapter
      ..routes[_list] = ((_) => FakeResponse(
        200,
        internPageOf([
          internLeaveJson('leave-wedding', {'status': 'APPROVED'}),
        ]),
      ))
      ..routes[_balance] = (_) => FakeResponse(
        200,
        internFixture('intern_leave_balance', {
          'CASUAL': {'used': 4},
        }),
      );
    await pullToRefresh(tester, find.text(_approved));

    expect(rows(tester), [
      ('Casual leave', '11–12 Jan 2027 · 2 days', 'Approved'),
    ]);
    expect(find.text('Approved so far: 4 days casual.'), findsOneWidget);
    // It says whether leave can be asked for.
    expect(sentTo(adapter, _status), hasLength(2));
  });

  testWidgets('the next page comes by itself', (tester) async {
    adapter.routes[_list] = (request) => FakeResponse(
      200,
      request.uri.queryParameters['pageIndex'] == '1'
          ? internPageOf(
              [internLeaveJson('leave-wedding')],
              hasNext: true,
              count: 2,
            )
          : internPageOf([internLeaveJson('leave-trip')], count: 2),
    );
    await pump(tester);
    expect(rows(tester), hasLength(2));
    expect(sentTo(adapter, _list), hasLength(2));
  });

  group('coming back from a request', () {
    const detail = 'GET $internBase/leave/leave-wedding/';

    testWidgets('nothing is loaded again when it is as before', (tester) async {
      serveInternLeave(adapter, 'leave-wedding');
      await pump(tester);
      await tap(tester, find.textContaining('11–12 Jan 2027'));
      expect(find.text('My sister’s wedding'), findsOneWidget);
      await goBack(tester);

      expect(rows(tester), hasLength(4));
      expect(sentTo(adapter, _list), hasLength(1));
      expect(sentTo(adapter, _balance), hasLength(1));

      // But its page always is.
      await tap(tester, find.textContaining('11–12 Jan 2027'));
      expect(sentTo(adapter, detail), hasLength(2));
    });

    testWidgets('one that was decided on meanwhile says so', (tester) async {
      serveInternLeave(adapter, 'leave-wedding', {'status': 'APPROVED'});
      await pump(tester);
      await tap(tester, find.textContaining('11–12 Jan 2027'));
      expect(find.text('Approved'), findsOneWidget);

      adapter
        ..holds[_list] = Completer<void>().future
        ..routes[_balance] = (_) => FakeResponse(
          200,
          internFixture('intern_leave_balance', {
            'CASUAL': {'used': 4},
          }),
        );
      await goBack(tester);
      expect(rows(tester).first, (
        'Casual leave',
        '11–12 Jan 2027 · 2 days',
        'Approved',
      ));
      expect(find.text('Approved so far: 4 days casual.'), findsOneWidget);
    });

    testWidgets('one that is gone has no row', (tester) async {
      adapter.routes[detail] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_leave_missing'));
      await pump(tester);
      await tap(tester, find.textContaining('11–12 Jan 2027'));
      expect(find.text('Leave request not found'), findsOneWidget);

      adapter.holds[_list] = Completer<void>().future;
      await tap(tester, find.text('Go back'));
      expect(rows(tester), hasLength(3));
    });

    testWidgets('one that was cancelled never says that it waits', (
      tester,
    ) async {
      serveInternLeave(adapter, 'leave-wedding');
      await pump(tester);
      await tap(tester, find.textContaining('11–12 Jan 2027'));
      adapter.routes['PATCH $internBase/leave/leave-wedding/'] = (_) {
        // Its new state can't be loaded.
        adapter.routes[detail] = (_) => internRefusal('Down.', status: 500);
        return FakeResponse(
          200,
          loadFixture('serializer/intern_leave_cancelled'),
        );
      };
      await tap(tester, find.widgetWithText(MuButton, 'Cancel request'));
      await tap(tester, find.text('Cancel it'));
      await letToastLeave(tester);

      final reply = Completer<void>();
      adapter
        ..routes[_list] = ((_) => FakeResponse(
          200,
          internPageOf([
            internLeaveJson('leave-wedding', {'status': 'CANCELLED'}),
          ]),
        ))
        ..holds[_list] = reply.future;
      await goBack(tester);
      expect(find.text('Waiting for your Lead'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);

      reply.complete();
      await settleIntern(tester);
      expect(rows(tester).single.$3, 'Cancelled');
    });
  });

  group('after the form', () {
    testWidgets('a new request is there, and never the old list', (
      tester,
    ) async {
      await pump(tester, size: const Size(360, 1400));
      await tap(tester, find.widgetWithText(MuButton, 'Request leave'));
      final reply = Completer<void>();
      final old = adapter.routes[_list]!;
      adapter.routes['POST $internBase/leave/'] = (_) {
        adapter
          ..routes[_list] = ((request) =>
              request.uri.queryParameters.containsKey('search')
              ? old(request)
              : FakeResponse(
                  200,
                  internPageOf([
                    internLeaveJson('leave-wedding', {
                      'id': 'leave-new',
                      'leave_type': 'SICK',
                      'start_date': '2026-12-30',
                      'end_date': '2026-12-30',
                    }),
                    internLeaveJson('leave-wedding'),
                  ]),
                ))
          ..holds[_list] = reply.future;
        return FakeResponse(
          200,
          loadFixture('serializer/intern_leave_requested'),
        );
      };
      await tester.tap(find.widgetWithText(MuFilterChip, 'Sick'));
      await tester.enterText(find.byType(TextField), 'Fever');
      await tap(tester, find.widgetWithText(MuPickField, 'First day'));
      await tap(tester, find.text('OK'));
      await tap(tester, find.widgetWithText(MuButton, 'Request leave'));

      expect(find.text('First day'), findsNothing);
      expect(rows(tester), isEmpty);
      expect(find.byType(MuDotsLoader), findsOneWidget);

      reply.complete();
      await settleIntern(tester);
      expect(rows(tester), [
        ('Sick leave', '30 Dec 2026 · 1 day', 'Waiting for your Lead'),
        ('Casual leave', '11–12 Jan 2027 · 2 days', 'Waiting for your Lead'),
      ]);
      await letToastLeave(tester);
    });

    testWidgets('leaving it changes nothing', (tester) async {
      await pump(tester);
      await tap(tester, find.widgetWithText(MuButton, 'Request leave'));
      expect(find.text('First day'), findsOneWidget);
      await goBack(tester);
      expect(rows(tester), hasLength(4));
      expect(sentTo(adapter, _list), hasLength(1));
    });

    testWidgets('nor does it after a refresh that failed', (tester) async {
      await pump(tester);
      adapter.routes[_list] = (_) => const FakeResponse(-1, null);
      await pullToRefresh(tester, find.text(_approved));
      await letToastLeave(tester);
      await tap(tester, find.widgetWithText(MuButton, 'Request leave'));
      await goBack(tester);
      expect(rows(tester), hasLength(4));
      expect(sentTo(adapter, _list), hasLength(2));
    });

    testWidgets('one whose answer got lost isn’t missing without a word', (
      tester,
    ) async {
      await pump(tester, size: const Size(360, 1400));
      await tap(tester, find.widgetWithText(MuButton, 'Request leave'));
      adapter
        ..routes['POST $internBase/leave/'] = ((_) =>
            const FakeResponse(-1, null))
        ..routes[_list] = (_) => const FakeResponse(-1, null);
      await tester.tap(find.widgetWithText(MuFilterChip, 'Sick'));
      await tester.enterText(find.byType(TextField), 'Fever');
      await tap(tester, find.widgetWithText(MuPickField, 'First day'));
      await tap(tester, find.text('OK'));
      await tap(tester, find.widgetWithText(MuButton, 'Request leave'));
      expect(find.textContaining('Could not reach the server'), findsOneWidget);
      await letToastLeave(tester);

      await goBack(tester);
      await tap(tester, find.text('Discard'));
      expect(rows(tester), isEmpty);
      expect(find.textContaining('Could not reach the server'), findsOneWidget);

      adapter.routes[_list] = (_) => FakeResponse(
        200,
        internPageOf([
          internLeaveJson('leave-wedding', {'leave_type': 'SICK'}),
        ]),
      );
      await tap(tester, find.text('Retry'));
      expect(rows(tester).single.$1, 'Sick leave');
    });
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    await pump(tester, size: const Size(360, 640), textScale: 2);
    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(find.textContaining('14–15 Dec 2026'), 200);
    expect(tester.takeException(), isNull);
    expect(find.widgetWithText(MuButton, 'Request leave'), findsOneWidget);
  });
}
