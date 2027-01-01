import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

/// One request for leave, and taking it back.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() => adapter = internAdapter());

  /// Opens the page of the recorded request [id], [changes] applied.
  Future<void> pump(
    WidgetTester tester,
    String id, {
    Map<String, dynamic> changes = const {},
    DateTime Function()? clock,
    Size size = const Size(360, 1000),
    double textScale = 1,
  }) {
    serveInternLeave(adapter, id, changes);
    return pumpIntern(
      tester,
      adapter,
      '/intern/leave/$id',
      clock: clock,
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

  /// What the page says became of the request.
  String status(WidgetTester tester) =>
      tester.widget<MuPill>(find.byType(MuPill)).label;

  const approvedForGood =
      'Approved leave can’t be cancelled. Tell your Lead or an admin if your '
      'plans change.';

  testWidgets('says who decided, when and why', (tester) async {
    await pump(tester, 'leave-dentist');

    expect(find.text('Sick leave'), findsOneWidget);
    expect(find.text('21 Dec 2026 · 1 day'), findsOneWidget);
    expect(status(tester), 'Not approved');
    expect(find.text('Meera Nair wrote'), findsOneWidget);
    expect(
      find.text('We have the demo that day. Can you move it?'),
      findsOneWidget,
    );
    expect(find.text('Dentist'), findsOneWidget);
    expect(sections(tester), ['Reason', 'Details']);
    expect(fact('Team', 'Pixel Pioneers'), findsOneWidget);
    expect(fact('Requested', '17 Dec 2026'), findsOneWidget);
    expect(fact('Decided', '17 Dec 2026 by Meera Nair'), findsOneWidget);
    // It is closed: nothing to do any more.
    expect(find.byType(MuButton), findsNothing);
  });

  testWidgets('one that waits can be taken back', (tester) async {
    await pump(tester, 'leave-wedding');
    expect(status(tester), 'Waiting for approval');
    expect(
      find.text(
        'Your Lead or an admin decides on it. You can cancel it until then.',
      ),
      findsOneWidget,
    );
    expect(find.widgetWithText(MuFact, 'Decided'), findsNothing);
    expect(find.textContaining('wrote'), findsNothing);
    expect(find.widgetWithText(MuButton, 'Cancel request'), findsOneWidget);
  });

  testWidgets('one that is approved can’t, and says so until it is over', (
    tester,
  ) async {
    // Its last day in India: the 15th until half past six in London.
    var now = DateTime.utc(2026, 12, 15, 18, 29);
    await pump(tester, 'leave-trip', clock: () => now);
    expect(status(tester), 'Approved');
    expect(find.text(approvedForGood), findsOneWidget);
    expect(find.byType(MuButton), findsNothing);

    now = DateTime.utc(2026, 12, 15, 18, 30);
    await leaveAndComeBack(tester);
    expect(find.text(approvedForGood), findsNothing);
  });

  testWidgets('leaves out what it doesn’t have, or the app doesn’t know', (
    tester,
  ) async {
    await pump(
      tester,
      'leave-dentist',
      changes: {
        'leave_type': 'WFH',
        'status': 'ODD',
        'reason': '',
        'team': null,
        'review_note': null,
        'reviewed_by': null,
        'reviewed_at': null,
        'created_at': null,
      },
    );
    expect(find.text('Leave'), findsOneWidget);
    expect(find.byType(MuPill), findsNothing);
    expect(find.textContaining('wrote'), findsNothing);
    expect(sections(tester), isEmpty);
    expect(find.byType(MuSurfaceCard), findsNothing);
  });

  testWidgets('a decision without a name', (tester) async {
    await pump(tester, 'leave-dentist', changes: {'reviewed_by': null});
    expect(find.text('Note'), findsOneWidget);
    expect(fact('Decided', '17 Dec 2026'), findsOneWidget);
  });

  testWidgets('moments go by India’s day', (tester) async {
    await pump(
      tester,
      'leave-dentist',
      changes: {
        // Past midnight there, but not yet in London or New York.
        'created_at': '2026-12-15T18:45:00Z',
        'reviewed_at': '2026-12-17T20:00:00Z',
      },
    );
    expect(fact('Requested', '16 Dec 2026'), findsOneWidget);
    expect(fact('Decided', '18 Dec 2026 by Meera Nair'), findsOneWidget);
  });

  testWidgets('what others wrote is text, not markup', (tester) async {
    const note = '**No** [why](https://example.org) <b>x</b>';
    await pump(tester, 'leave-dentist', changes: {'review_note': note});
    expect(find.text(note), findsOneWidget);
  });

  group('when it can’t be shown', () {
    testWidgets('one that isn’t there says so', (tester) async {
      adapter.routes['GET $internBase/leave/nope/'] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_leave_missing'));
      await pumpIntern(tester, adapter, '/intern/leave/nope');
      expect(find.text('Leave request not found'), findsOneWidget);
      expect(find.text('It may belong to another account.'), findsOneWidget);

      // Opened by a link: to the list.
      await tester.tap(find.text('Go back'));
      await settleIntern(tester);
      expect(find.textContaining('Approved so far'), findsOneWidget);
    });

    testWidgets('a failure says so, and Retry loads it', (tester) async {
      const detail = 'GET $internBase/leave/leave-trip/';
      adapter.routes[detail] = (_) => internRefusal('Down.', status: 500);
      await pumpIntern(tester, adapter, '/intern/leave/leave-trip');
      expect(find.text('Down.'), findsOneWidget);

      serveInternLeave(adapter, 'leave-trip');
      await tester.tap(find.text('Retry'));
      await settleIntern(tester);
      expect(status(tester), 'Approved');
    });
  });

  testWidgets('pull-to-refresh loads it again', (tester) async {
    await pump(tester, 'leave-wedding', size: const Size(360, 700));
    serveInternLeave(adapter, 'leave-wedding', {'status': 'APPROVED'});
    await pullToRefresh(tester, find.byType(RefreshIndicator));
    expect(status(tester), 'Approved');
    expect(find.byType(MuButton), findsNothing);
  });

  group('cancelling', () {
    const change = 'PATCH $internBase/leave/leave-wedding/';
    const detail = 'GET $internBase/leave/leave-wedding/';
    const tooLate = 'This request can’t be cancelled any more.';
    final button = find.widgetWithText(MuButton, 'Cancel request');

    List<Object?> sent() => [
      for (final request in adapter.requests)
        if ('${request.method} ${request.uri.path}' == change) request.data,
    ];

    /// Asks to cancel it, and says yes.
    Future<void> cancel(WidgetTester tester) async {
      await tester.tap(button);
      await settleIntern(tester);
      expect(find.text('Cancel this request?'), findsOneWidget);
      await tester.tap(find.text('Cancel it'));
      await settleIntern(tester);
    }

    testWidgets('asks first', (tester) async {
      await pump(tester, 'leave-wedding');
      await tester.tap(button);
      await settleIntern(tester);
      await tester.tap(find.text('Keep it'));
      await settleIntern(tester);
      expect(sent(), isEmpty);
      expect(status(tester), 'Waiting for approval');
    });

    testWidgets('shows that it is cancelled, never the old state', (
      tester,
    ) async {
      await pump(tester, 'leave-wedding');
      final reload = Completer<void>();
      adapter.routes[change] = (_) {
        serveInternLeave(adapter, 'leave-wedding', {'status': 'CANCELLED'});
        adapter.holds[detail] = reload.future;
        return FakeResponse(
          200,
          loadFixture('serializer/intern_leave_cancelled'),
        );
      };
      await cancel(tester);
      expect(sent(), [loadFixtureSent('serializer/intern_leave_cancelled')]);
      expect(find.text('Request cancelled.'), findsOneWidget);
      expect(find.text('Waiting for approval'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);
      expect(button, findsNothing);

      reload.complete();
      await settleIntern(tester);
      expect(status(tester), 'Cancelled');
      expect(button, findsNothing);
      await letToastLeave(tester);
    });

    testWidgets('is sent once, and shows that it waits', (tester) async {
      await pump(tester, 'leave-wedding');
      final reply = Completer<void>();
      adapter
        ..routes[change] = ((_) =>
            FakeResponse(200, loadFixture('serializer/intern_leave_cancelled')))
        ..holds[change] = reply.future;
      await cancel(tester);
      expect(find.text('Cancelling…'), findsOneWidget);
      expect(tester.widget<MuButton>(find.byType(MuButton)).onPressed, isNull);

      reply.complete();
      await settleIntern(tester);
      expect(sent(), hasLength(1));
      await letToastLeave(tester);
    });

    testWidgets('comes too late once it was decided on', (tester) async {
      await pump(tester, 'leave-wedding');
      final reload = Completer<void>();
      adapter.routes[change] = (_) {
        final approved = internEnvelope(
          internLeaveJson('leave-wedding', {'status': 'APPROVED'}),
        );
        adapter.routes[detail] = (_) {
          // This one is to find out why. The next is the page's.
          adapter.holds[detail] = reload.future;
          return FakeResponse(200, approved);
        };
        return FakeResponse(
          400,
          loadFixture('serializer/intern_leave_not_pending'),
        );
      };
      await cancel(tester);
      expect(find.text(tooLate), findsOneWidget);
      expect(find.text('Waiting for approval'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);

      reload.complete();
      await settleIntern(tester);
      expect(status(tester), 'Approved');
      expect(find.byType(MuButton), findsNothing);
      await letToastLeave(tester);
    });

    testWidgets('of one that is gone says so', (tester) async {
      await pump(tester, 'leave-wedding');
      adapter.routes[change] = (_) {
        adapter.routes[detail] = (_) =>
            FakeResponse(400, loadFixture('serializer/intern_leave_missing'));
        return FakeResponse(
          400,
          loadFixture('serializer/intern_leave_not_pending'),
        );
      };
      await cancel(tester);
      expect(find.text(tooLate), findsOneWidget);
      expect(find.text('Leave request not found'), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('can be tried again when it failed', (tester) async {
      await pump(tester, 'leave-wedding');
      adapter.routes[change] = (_) => const FakeResponse(-1, null);
      await cancel(tester);
      expect(find.textContaining('Could not reach the server'), findsOneWidget);
      expect(status(tester), 'Waiting for approval');
      // Only the page asks again: nobody said that it was decided on.
      expect(sentTo(adapter, detail), hasLength(2));
      await letToastLeave(tester);

      // It got there now, only the answer was lost.
      serveInternLeave(adapter, 'leave-wedding', {'status': 'CANCELLED'});
      adapter.routes[change] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_leave_not_pending'));
      await cancel(tester);
      expect(find.text('Request cancelled.'), findsOneWidget);
      expect(status(tester), 'Cancelled');
      await letToastLeave(tester);
    });

    testWidgets('without an answer, it doesn’t claim that it still waits', (
      tester,
    ) async {
      await pump(tester, 'leave-wedding');
      adapter
        ..routes[change] = ((_) => const FakeResponse(-1, null))
        ..routes[detail] = (_) => const FakeResponse(-1, null);
      await cancel(tester);
      await letToastLeave(tester);
      expect(find.textContaining('Could not reach the server'), findsOneWidget);
      expect(find.byType(MuPill), findsNothing);
      expect(button, findsNothing);

      serveInternLeave(adapter, 'leave-wedding', {'status': 'CANCELLED'});
      await tester.tap(find.text('Retry'));
      await settleIntern(tester);
      expect(status(tester), 'Cancelled');
    });

    testWidgets('going back waits for the answer, so a failure is told', (
      tester,
    ) async {
      serveInternLeave(adapter, 'leave-wedding');
      await pumpIntern(tester, adapter, '/intern/leave');
      await tester.tap(find.textContaining('11–12 Jan 2027'));
      await settleIntern(tester);
      final reply = Completer<void>();
      adapter
        ..routes[change] = ((_) => const FakeResponse(-1, null))
        ..holds[change] = reply.future;
      await cancel(tester);
      await goBack(tester);
      await tester.tap(find.byTooltip('Back'));
      await settleIntern(tester);
      expect(find.text('Cancelling…'), findsOneWidget);

      reply.complete();
      await settleIntern(tester);
      expect(find.textContaining('Could not reach the server'), findsOneWidget);
      expect(button, findsOneWidget);
      await letToastLeave(tester);
      await goBack(tester);
      expect(button, findsNothing);
      expect(find.textContaining('Approved so far'), findsOneWidget);
    });

    testWidgets('goes on when a link leads away, and the list hears of it', (
      tester,
    ) async {
      const list = 'GET $internBase/leave/';
      serveInternLeave(adapter, 'leave-wedding');
      final router = await pumpIntern(tester, adapter, '/intern/leave');
      await tester.tap(find.textContaining('11–12 Jan 2027'));
      await settleIntern(tester);
      final reply = Completer<void>();
      adapter
        ..routes[change] = ((_) =>
            FakeResponse(200, loadFixture('serializer/intern_leave_cancelled')))
        ..holds[change] = reply.future;
      await cancel(tester);
      router.go('/intern/leave');
      await settleIntern(tester);
      expect(find.text('Cancelling…'), findsNothing);
      expect(sentTo(adapter, list), hasLength(1));

      reply.complete();
      await settleIntern(tester);
      expect(sentTo(adapter, list), hasLength(2));
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    await pump(
      tester,
      'leave-wedding',
      size: const Size(360, 640),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
    expect(find.widgetWithText(MuButton, 'Cancel request'), findsOneWidget);
    await tester.tap(find.widgetWithText(MuButton, 'Cancel request'));
    await settleIntern(tester);
    expect(tester.takeException(), isNull);
    expect(find.text('Keep it').hitTestable(), findsOneWidget);
  });
}
