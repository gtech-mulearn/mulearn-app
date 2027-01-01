import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _karma = 'GET $internBase/overview/activity/';
const _status = 'GET $internBase/overview/status/';

/// Where the intern's karma came from: 168 in all, with one task that waits
/// for its appraisal.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() {
    adapter = internAdapter();
    serveInternTask(adapter, 'task-card');
  });

  Future<void> pump(
    WidgetTester tester, {
    Size size = const Size(360, 1400),
    double textScale = 1,
    DateTime Function()? clock,
  }) => pumpIntern(
    tester,
    adapter,
    '/intern/karma',
    size: size,
    textScale: textScale,
    clock: clock,
  );

  List<MuFeedRow> rows(WidgetTester tester) =>
      tester.widgetList<MuFeedRow>(find.byType(MuFeedRow)).toList();

  Map<String, dynamic> entry(
    int i, [
    Map<String, dynamic> changes = const {},
  ]) => {
    'id': 'k$i',
    'task_title': 'Task $i',
    'hashtag': '#intern-pix-$i',
    'source': 'TASK_APPRAISED',
    'karma': 50,
    'created_at': '2026-12-11T05:30:20Z',
    ...changes,
  };

  Map<String, dynamic> waiting(int i) => {
    'task_id': 't$i',
    'task_title': 'Waiting $i',
    'hashtag': '#intern-pix-w$i',
    'pending_karma': 90,
    'submitted_at': '2026-12-17T10:30:20Z',
  };

  FakeResponse page(
    List<Map<String, dynamic>> entries, {
    List<Map<String, dynamic>> pending = const [],
    bool hasNext = false,
  }) {
    final body = internPageOf(entries, hasNext: hasNext);
    return FakeResponse(200, {
      ...body,
      'response': {
        ...body['response'] as Map<String, dynamic>,
        'pending_appraisal': pending,
      },
    });
  }

  testWidgets('the home leads to it', (tester) async {
    await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
    await tester.tap(find.text('What brought you karma'));
    await settleIntern(tester);
    expect(find.text('168 karma from your internship'), findsOneWidget);
  });

  group('karma that came in since the home was opened', () {
    /// How much karma the home says there is.
    String onHome(WidgetTester tester) => tester
        .widgetList<MuStatTile>(find.byType(MuStatTile))
        .singleWhere((tile) => tile.label == 'Intern karma')
        .value;

    Future<void> openWith108More(WidgetTester tester) async {
      await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
      expect(onHome(tester), '168');
      adapter
        ..routes[_status] = ((_) => FakeResponse(
          200,
          internFixture('intern_status', {'total_intern_karma': 276}),
        ))
        ..routes[_karma] = ((_) => page([
          entry(1, {'karma': 108}),
        ]))
        ..requests.clear();
    }

    testWidgets('is in the total and the list, and then on the home', (
      tester,
    ) async {
      await openWith108More(tester);
      await tester.tap(find.text('What brought you karma'));
      await settleIntern(tester);
      expect(find.text('276 karma from your internship'), findsOneWidget);
      expect(find.text('+108'), findsOneWidget);

      await goBack(tester);
      expect(onHome(tester), '276');
      expect(
        [for (final request in adapter.requests) request.uri.path],
        unorderedEquals([
          '$internBase/overview/status/',
          '$internBase/overview/activity/',
        ]),
      );
    });

    testWidgets('isn’t missing from a total above it', (tester) async {
      await openWith108More(tester);
      final status = Completer<void>();
      adapter.holds[_status] = status.future;
      await tester.tap(find.text('What brought you karma'));
      await settleIntern(tester);
      expect(find.text('+108'), findsOneWidget);
      expect(find.textContaining('from your internship'), findsNothing);

      status.complete();
      await settleIntern(tester);
      expect(find.text('276 karma from your internship'), findsOneWidget);
    });

    testWidgets('is there also when the page is open twice', (tester) async {
      final router = await pumpIntern(tester, adapter, '/intern/karma');
      expect(find.text('+108'), findsOneWidget);
      adapter.routes[_karma] = (_) => page([
        entry(1, {'karma': 77}),
      ]);
      final reply = Completer<void>();
      adapter.holds[_karma] = reply.future;
      unawaited(router.push('/intern/karma'));
      await settleIntern(tester);
      expect(find.text('Loading your karma…'), findsOneWidget);
      reply.complete();
      await settleIntern(tester);
      expect(find.text('+77'), findsOneWidget);
      expect(find.text('+108'), findsNothing);
    });
  });

  testWidgets('a link to it asks for everything once', (tester) async {
    await pump(tester);
    for (final route in [_karma, _status]) {
      expect(sentTo(adapter, route), hasLength(1));
    }
  });

  testWidgets('what counted, newest first, and how much it brought', (
    tester,
  ) async {
    await pump(tester);
    expect(
      [
        // Below the one that waits.
        for (final row in rows(tester).skip(1))
          (row.subject, row.time, row.trailingLabel),
      ],
      [
        ('Daily timesheet submitted', 'Yesterday', '0 karma'),
        ('Daily timesheet submitted', 'Mon 28 Dec', '0 karma'),
        ('Daily timesheet submitted', 'Tue 22 Dec', '0 karma'),
        ('Login page with OTP', '#intern-pix-otp · Fri 11 Dec', '108 karma'),
        ('Monthly review approved', 'Tue 1 Dec', '10 karma'),
        ('Daily timesheet submitted', 'Fri 27 Nov', '0 karma'),
        ('Daily timesheet submitted', 'Thu 26 Nov', '0 karma'),
        (
          'Set up the staging server',
          '#intern-be-staging · Thu 5 Nov',
          '50 karma',
        ),
      ],
    );
    expect(find.text('+108'), findsOneWidget);
    expect(find.text('0'), findsNWidgets(5));
    // What it was for, and whether it brought anything.
    expect(
      [
        for (final row in rows(tester).skip(1).take(5))
          ((row.leading as MuFeedIcon).icon, (row.leading as MuFeedIcon).tone),
      ],
      [
        for (var i = 0; i < 3; i++)
          (LucideIcons.clipboardCheck, MuFeedTone.neutral),
        (LucideIcons.listChecks, MuFeedTone.karma),
        (LucideIcons.lineChart, MuFeedTone.karma),
      ],
    );
  });

  testWidgets('a day is the one it was in India', (tester) async {
    adapter.routes[_karma] = (_) => page([
      entry(1, {'created_at': '2026-12-28T20:00:00Z'}),
    ]);
    await pump(tester);
    expect(rows(tester).single.time, '#intern-pix-1 · Yesterday');
  });

  testWidgets('something the app doesn’t know is still listed', (tester) async {
    adapter.routes[_karma] = (_) => page([
      entry(1, {
        'task_title': 'Won the hackathon',
        'source': 'BONUS',
        'created_at': null,
      }),
    ]);
    await pump(tester);
    final row = rows(tester).single;
    expect((row.subject, row.trailingLabel), ('Won the hackathon', '50 karma'));
    expect(row.time, isEmpty);
    expect((row.leading as MuFeedIcon).icon, LucideIcons.zap);
  });

  testWidgets('the tasks that wait, and about what they bring', (tester) async {
    await pump(tester);
    expect(find.text('WAITING FOR APPRAISAL'), findsOneWidget);
    final row = rows(tester).first;
    expect(
      (row.subject, row.time, row.trailingLabel),
      ('Profile card component', 'Submitted 17 Dec 2026', 'about 120 karma'),
    );
    expect(find.text('~120'), findsOneWidget);
    expect(
      find.text('About how much each task brings if the Appraiser agrees.'),
      findsOneWidget,
    );
  });

  testWidgets('a task was submitted on the day it was in India', (
    tester,
  ) async {
    adapter.routes[_karma] = (_) => page(
      const [],
      pending: [
        {...waiting(1), 'submitted_at': '2026-12-17T20:00:00Z'},
      ],
    );
    await pump(tester);
    expect(rows(tester).single.time, 'Submitted 18 Dec 2026');
  });

  testWidgets('no heading for them when none waits', (tester) async {
    adapter.routes[_karma] = (_) => page([entry(1)]);
    await pump(tester);
    expect(find.text('WAITING FOR APPRAISAL'), findsNothing);
    expect(find.text('SO FAR'), findsNothing);
    expect(rows(tester), hasLength(1));
  });

  group('a task that waits opens its page', () {
    Future<void> openAndComeBack(WidgetTester tester) async {
      await tester.tap(find.text('Profile card component'));
      await settleIntern(tester);
      expect(find.text('168 karma from your internship'), findsNothing);
      await goBack(tester);
      expect(find.text('168 karma from your internship'), findsOneWidget);
    }

    testWidgets('and is where it was afterwards', (tester) async {
      await pump(tester);
      await openAndComeBack(tester);
      expect(find.text('~120'), findsOneWidget);
      expect(sentTo(adapter, _karma), hasLength(1));
    });

    testWidgets('and has its karma when it was appraised meanwhile', (
      tester,
    ) async {
      await pump(tester);
      serveInternTask(adapter, 'task-card', {
        'appraisal_status': 'APPROVED',
        'karma_awarded': 120,
        'pending_karma': null,
      });
      adapter.routes[_karma] = (_) => page([
        entry(1, {'task_title': 'Profile card component', 'karma': 120}),
      ]);
      await openAndComeBack(tester);
      expect(find.text('WAITING FOR APPRAISAL'), findsNothing);
      expect(find.text('+120'), findsOneWidget);
    });

    testWidgets('and doesn’t wait any more, also when the history can’t be '
        'loaded', (tester) async {
      await pump(tester);
      serveInternTask(adapter, 'task-card', {
        'appraisal_status': 'APPROVED',
        'karma_awarded': 120,
        'pending_karma': null,
      });
      final works = adapter.routes[_karma]!;
      final reply = Completer<void>();
      adapter
        ..routes[_karma] = ((_) => internRefusal('Down.', status: 500))
        ..holds[_karma] = reply.future;
      await tester.tap(find.text('Profile card component'));
      await settleIntern(tester);
      await goBack(tester);
      expect(find.text('Loading your karma…'), findsOneWidget);
      expect(find.text('Profile card component'), findsNothing);

      reply.complete();
      await settleIntern(tester);
      expect(find.byType(ErrorRetryView), findsOneWidget);

      adapter.routes[_karma] = works;
      await tester.tap(find.text('Retry'));
      await settleIntern(tester);
      expect(rows(tester), hasLength(9));
    });

    testWidgets('and is gone when it was deleted', (tester) async {
      await pump(tester);
      adapter
        ..routes['GET $internBase/tasks/task-card/detail/'] = ((_) =>
            FakeResponse(400, loadFixture('serializer/intern_task_missing')))
        ..routes[_karma] = (_) => page([entry(1)]);
      await openAndComeBack(tester);
      expect(find.text('Profile card component'), findsNothing);
      expect(rows(tester), hasLength(1));
    });

    testWidgets('and stays when that couldn’t be loaded', (tester) async {
      await pump(tester);
      adapter.routes['GET $internBase/tasks/task-card/detail/'] = (_) =>
          internRefusal('Down.', status: 500);
      await openAndComeBack(tester);
      expect(find.text('~120'), findsOneWidget);
      expect(sentTo(adapter, _karma), hasLength(1));
    });
  });

  testWidgets('more come as the end comes into view', (tester) async {
    adapter.routes[_karma] = (request) {
      final first = request.uri.queryParameters['pageIndex'] == '1';
      return page(
        [for (var i = first ? 1 : 21; i <= (first ? 20 : 25); i++) entry(i)],
        // Each page has them all, as they are then.
        pending: [waiting(1), if (!first) waiting(2)],
        hasNext: first,
      );
    };
    await pump(tester, size: const Size(360, 700));
    expect(sentTo(adapter, _karma), hasLength(1));
    await tester.scrollUntilVisible(
      find.text('Task 25'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    expect(
      [
        for (final uri in sentTo(adapter, _karma))
          uri.queryParameters['pageIndex'],
      ],
      ['1', '2'],
    );
    await tester.scrollUntilVisible(
      find.text('Waiting 1'),
      -300,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Waiting 2'), findsNothing);
  });

  testWidgets('a pull loads everything again, once', (tester) async {
    await pump(tester);
    adapter
      ..routes[_status] = ((_) => FakeResponse(
        200,
        internFixture('intern_status', {'total_intern_karma': 1218}),
      ))
      ..routes[_karma] = (_) => page([entry(1)], pending: [waiting(1)]);
    await pullToRefresh(tester, find.byType(CustomScrollView));
    expect(find.text('1,218 karma from your internship'), findsOneWidget);
    expect(
      [for (final row in rows(tester)) row.subject],
      ['Waiting 1', 'Task 1'],
    );
    expect(sentTo(adapter, _karma), hasLength(2));
  });

  testWidgets('a pull that fails keeps everything and says so', (tester) async {
    await pump(tester);
    adapter.routes[_karma] = (_) => internRefusal('Down.', status: 500);
    await pullToRefresh(tester, find.byType(CustomScrollView));
    expect(rows(tester), hasLength(9));
    expect(find.text('~120'), findsOneWidget);
    expect(find.byIcon(LucideIcons.alertTriangle), findsOneWidget);
    await letToastLeave(tester);
  });

  testWidgets('a pull that brings no total leaves no old one above', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('168 karma from your internship'), findsOneWidget);
    adapter
      ..routes[_status] = ((_) => internRefusal('Down.', status: 500))
      ..routes[_karma] = (_) => page([entry(1)]);
    await pullToRefresh(tester, find.byType(CustomScrollView));
    expect(rows(tester).single.subject, 'Task 1');
    expect(find.textContaining('from your internship'), findsNothing);
  });

  testWidgets('a failed load says so, and Retry shows that it loads', (
    tester,
  ) async {
    final works = adapter.routes[_karma]!;
    adapter.routes[_karma] = (_) => internRefusal('Down.', status: 500);
    await pump(tester);
    expect(find.byType(ErrorRetryView), findsOneWidget);

    final reply = Completer<void>();
    adapter
      ..routes[_karma] = works
      ..holds[_karma] = reply.future;
    await tester.tap(find.text('Retry'));
    await settleIntern(tester);
    expect(find.text('Loading your karma…'), findsOneWidget);
    expect(find.text('Retry'), findsNothing);

    reply.complete();
    await settleIntern(tester);
    expect(rows(tester), hasLength(9));
  });

  testWidgets('it is there without the total', (tester) async {
    adapter.routes[_status] = (_) => internRefusal('Down.', status: 500);
    await pump(tester);
    expect(find.textContaining('from your internship'), findsNothing);
    expect(rows(tester), hasLength(9));
  });

  testWidgets('someone who has just begun reads how to earn it', (
    tester,
  ) async {
    adapter
      ..routes[_status] = ((_) => FakeResponse(
        200,
        internFixture('intern_status', {'total_intern_karma': 0}),
      ))
      ..routes[_karma] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_karma_none'));
    await pump(tester);
    expect(find.text('No karma yet'), findsOneWidget);
    expect(find.textContaining('when an Appraiser approves'), findsOneWidget);
    expect(find.textContaining('from your internship'), findsNothing);
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    adapter.routes[_karma] = (_) => page(
      [
        entry(1, {
          'task_title': 'Internationalisation of the certificate templates',
          'hashtag': '#intern-pix-internationalisation-of-certificates',
          'karma': 1250,
        }),
      ],
      pending: [waiting(1)],
    );
    await pump(tester, size: const Size(360, 640), textScale: 2);
    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(
      find.text('+1,250'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    expect(tester.takeException(), isNull);
  });
}
