import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _list = 'GET $internBase/tasks/mine/';

/// Tall enough for all the recorded tasks.
const _tall = Size(360, 1800);

/// What the backend answers about the recorded task [id], [changes] applied.
Map<String, dynamic> _task(String id, Map<String, dynamic> changes) =>
    internEnvelope(internTaskJson(id, changes));

void main() {
  Future<void> pump(
    WidgetTester tester,
    FakeHttpAdapter adapter, {
    Size size = _tall,
    double textScale = 1,
  }) => pumpIntern(
    tester,
    adapter,
    '/intern/tasks',
    size: size,
    textScale: textScale,
  );

  /// The row of the task called [title].
  Finder row(String title) =>
      find.ancestor(of: find.text(title), matching: find.byType(MuFeedRow));

  Finder inRow(String title, String text) =>
      find.descendant(of: row(title), matching: find.text(text));

  List<String?> searches(FakeHttpAdapter adapter) => [
    for (final uri in sentTo(adapter, _list)) uri.queryParameters['search'],
  ];

  bool selected(WidgetTester tester, String chip) => tester
      .widget<MuFilterChip>(find.widgetWithText(MuFilterChip, chip))
      .selected;

  testWidgets('the home leads to them', (tester) async {
    await pumpIntern(tester, internAdapter(), '/intern', size: internHomeSize);
    await tester.tap(find.text('Tasks'));
    await settleIntern(tester);

    expect(find.text('13 tasks'), findsOneWidget);
  });

  testWidgets('each row says where the task is and when it is due', (
    tester,
  ) async {
    await pump(tester, internAdapter());

    for (final (title, says) in [
      // Only its first submission had to be in time.
      ('Search results page', 'Sent back by your Lead'),
      ('Release notes page', 'Overdue · Was due Mon 28 Dec'),
      ('Storybook setup', 'On hold · Due Sun 3 Jan'),
      ('Icon set clean-up', 'Not started · Due Fri 1 Jan'),
      // Handed in: its deadline doesn't matter any more.
      ('Dark mode audit', 'Waiting for your Lead'),
      ('Empty states for every list', 'Returned by the Appraiser'),
      ('Profile card component', 'Waiting for appraisal'),
      // From the team before this one, and from before there were teams.
      (
        'Write the API runbook',
        'In progress · Due Fri 15 Jan · Backend Builders',
      ),
      ('Community survey', 'Verified'),
    ]) {
      expect(inRow(title, says), findsOneWidget, reason: title);
    }
    expect(inRow('Login page with OTP', '+108'), findsOneWidget);
    expect(find.textContaining('+0'), findsNothing);
  });

  testWidgets('what is due goes by India’s day', (tester) async {
    // Half past midnight there, on the 31st; still the 30th in London.
    await pumpIntern(
      tester,
      internAdapter(),
      '/intern/tasks',
      clock: () => DateTime.utc(2026, 12, 30, 19),
      size: _tall,
    );
    expect(inRow('Icon set clean-up', 'Not started · Due tomorrow'), findsOne);
  });

  testWidgets('a screen reader hears a row as one', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, internAdapter());

    expect(
      find.bySemanticsLabel(
        RegExp(r'^Login page with OTP[\s\S]*Appraised[\s\S]*108 karma$'),
      ),
      findsOneWidget,
    );
    semantics.dispose();
  });

  testWidgets('no team is named while the own one isn’t known', (tester) async {
    final adapter = internAdapter();
    adapter.routes['GET $internBase/overview/status/'] = (_) =>
        internRefusal('Down.', status: 500);
    await pump(tester, adapter);

    expect(find.textContaining('Pixel Pioneers'), findsNothing);
    expect(find.textContaining('Backend Builders'), findsNothing);
  });

  group('filters', () {
    testWidgets('are all, and each status, what needs work first', (
      tester,
    ) async {
      await pump(tester, internAdapter());
      expect(
        tester
            .widgetList<MuFilterChip>(
              find.byType(MuFilterChip, skipOffstage: false),
            )
            .map((chip) => chip.label),
        [
          'All',
          'Overdue',
          'In progress',
          'Not started',
          'On hold',
          'In review',
          'Completed',
        ],
      );
    });

    testWidgets('a status is asked for and shown, without a count', (
      tester,
    ) async {
      final adapter = internAdapter();
      final all = adapter.routes[_list]!;
      adapter.routes[_list] = (request) =>
          request.uri.queryParameters['search'] == 'OVERDUE'
          ? FakeResponse(
              200,
              internPageOf([
                internTaskJson('task-notes'),
                internTaskJson('task-icons', {'title': 'The OVERDUE badge'}),
              ]),
            )
          : all(request);
      await pump(tester, adapter);
      expect(selected(tester, 'All'), isTrue);

      await tester.tap(find.text('Overdue'));
      await settleIntern(tester);
      expect(searches(adapter), [null, 'OVERDUE']);
      expect(selected(tester, 'Overdue'), isTrue);
      expect(selected(tester, 'All'), isFalse);
      expect(find.text('Release notes page'), findsOneWidget);
      expect(find.text('The OVERDUE badge'), findsNothing);
      expect(find.textContaining(RegExp(r'^\d+ tasks?$')), findsNothing);

      await tester.tap(find.text('All'));
      await settleIntern(tester);
      expect(find.text('13 tasks'), findsOneWidget);
    });

    testWidgets('a search waits for a pause, and a status ends it', (
      tester,
    ) async {
      final adapter = internAdapter();
      await pump(tester, adapter);

      await tester.enterText(find.byType(TextField), 'log');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.enterText(find.byType(TextField), 'login ');
      await settleIntern(tester);
      expect(searches(adapter), [null, 'login']);

      // The row of chips scrolls sideways.
      await tester.ensureVisible(find.text('In review'));
      await tester.tap(find.text('In review'));
      await settleIntern(tester);
      expect(searches(adapter), [null, 'login', 'WAITING_FOR_REVIEW']);
      expect(find.text('login '), findsNothing);
    });

    testWidgets('a search ends a status', (tester) async {
      final adapter = internAdapter();
      await pump(tester, adapter);
      await tester.tap(find.text('Overdue'));
      await settleIntern(tester);
      await tester.enterText(find.byType(TextField), 'login');
      await settleIntern(tester);

      expect(searches(adapter), [null, 'OVERDUE', 'login']);
      expect(selected(tester, 'All'), isTrue);
    });

    testWidgets('another list starts at its top', (tester) async {
      await pump(tester, internAdapter(), size: const Size(360, 700));
      await tester.drag(find.text('Storybook setup'), const Offset(0, -400));
      await settleIntern(tester);
      expect(find.text('Search results page'), findsNothing);

      // The fake backend answers with the same tasks for a search.
      await tester.enterText(find.byType(TextField), 'page');
      await settleIntern(tester);
      expect(find.text('Search results page').hitTestable(), findsOneWidget);
    });

    testWidgets('also when it was loaded before', (tester) async {
      final adapter = internAdapter();
      await pump(tester, adapter, size: const Size(360, 700));
      await tester.enterText(find.byType(TextField), 'page');
      await settleIntern(tester);
      await tester.tap(find.text('All'));
      await settleIntern(tester);
      await tester.drag(find.text('Storybook setup'), const Offset(0, -400));
      await settleIntern(tester);
      expect(find.text('Search results page'), findsNothing);

      await tester.enterText(find.byType(TextField), 'page');
      await settleIntern(tester);
      expect(searches(adapter), [null, 'page'], reason: 'it was kept');
      expect(find.text('Search results page').hitTestable(), findsOneWidget);
    });

    testWidgets('a pending search doesn’t come after a status', (tester) async {
      final adapter = internAdapter();
      await pump(tester, adapter);
      await tester.enterText(find.byType(TextField), 'login');
      await tester.tap(find.text('Overdue'));
      await settleIntern(tester);

      expect(searches(adapter), [null, 'OVERDUE']);
    });
  });

  group('nothing to show', () {
    testWidgets('says who assigns tasks', (tester) async {
      final adapter = internAdapter();
      adapter.routes[_list] = (_) => FakeResponse(200, internPageOf([]));
      await pump(tester, adapter);

      expect(find.text('No tasks yet'), findsOneWidget);
      expect(find.text('0 tasks'), findsNothing);
    });

    testWidgets('or that nothing matches', (tester) async {
      final adapter = internAdapter();
      final all = adapter.routes[_list]!;
      adapter.routes[_list] = (request) =>
          request.uri.queryParameters.containsKey('search')
          ? FakeResponse(200, internPageOf([]))
          : all(request);
      await pump(tester, adapter);
      await tester.enterText(find.byType(TextField), 'zebra');
      await settleIntern(tester);

      expect(find.text('No tasks match'), findsOneWidget);
      expect(find.text('No tasks yet'), findsNothing);
    });
  });

  testWidgets('a failed load can be tried again, and shows that it loads', (
    tester,
  ) async {
    final adapter = internAdapter();
    final works = adapter.routes[_list]!;
    adapter.routes[_list] = (_) => internRefusal('Down.', status: 500);
    await pump(tester, adapter);
    expect(find.text('Retry'), findsOneWidget);

    final reply = Completer<void>();
    adapter
      ..routes[_list] = works
      ..holds[_list] = reply.future;
    await tester.tap(find.text('Retry'));
    await settleIntern(tester);
    expect(find.text('Loading tasks…'), findsOneWidget);
    expect(find.text('Retry'), findsNothing);

    reply.complete();
    await settleIntern(tester);
    expect(find.text('13 tasks'), findsOneWidget);
  });

  testWidgets('the next page comes by itself', (tester) async {
    final adapter = internAdapter();
    adapter.routes[_list] = (request) => FakeResponse(
      200,
      request.uri.queryParameters['pageIndex'] == '1'
          ? internPageOf(
              [internTaskJson('task-notes')],
              hasNext: true,
              count: 2,
            )
          : internPageOf([internTaskJson('task-dark')], count: 2),
    );
    await pump(tester, adapter);

    expect(find.text('2 tasks'), findsOneWidget);
    expect(find.text('Release notes page'), findsOneWidget);
    expect(find.text('Dark mode audit'), findsOneWidget);
    expect(sentTo(adapter, _list), hasLength(2));
  });

  testWidgets('pull-to-refresh loads them again', (tester) async {
    final adapter = internAdapter();
    await pump(tester, adapter, size: const Size(360, 700));
    adapter.routes[_list] = (_) =>
        FakeResponse(200, internPageOf([internTaskJson('task-dark')]));
    await pullToRefresh(tester, find.text('13 tasks'));

    expect(sentTo(adapter, _list), hasLength(2));
    expect(find.text('1 task'), findsOneWidget);
    // It says which team they are in.
    expect(sentTo(adapter, 'GET $internBase/overview/status/'), hasLength(2));
  });

  testWidgets('a refresh that fails says so, and keeps the rows', (
    tester,
  ) async {
    final adapter = internAdapter();
    await pump(tester, adapter, size: const Size(360, 700));
    adapter.routes[_list] = (_) => const FakeResponse(-1, null);
    await pullToRefresh(tester, find.text('13 tasks'));

    expect(find.textContaining('Could not reach the server'), findsOneWidget);
    await letToastLeave(tester);
    expect(find.text('13 tasks'), findsOneWidget);
  });

  group('coming back from a task', () {
    Future<void> open(WidgetTester tester, String title) async {
      await tester.tap(find.text(title));
      await settleIntern(tester);
    }

    const verified = {
      'is_verified': true,
      'appraisal_status': 'PENDING',
      'pending_karma': 100,
    };

    testWidgets('its row shows what the page loaded', (tester) async {
      final adapter = internAdapter();
      serveInternTask(adapter, 'task-dark', verified);
      await pump(tester, adapter);
      await open(tester, 'Dark mode audit');
      expect(find.text('Waiting for appraisal'), findsOneWidget);

      adapter.holds[_list] = Completer<void>().future;
      await goBack(tester);
      expect(inRow('Dark mode audit', 'Waiting for appraisal'), findsOneWidget);
      expect(find.text('13 tasks'), findsOneWidget);
    });

    testWidgets('nothing is loaded again when it is as before', (tester) async {
      final adapter = internAdapter();
      serveInternTask(adapter, 'task-dark');
      await pump(tester, adapter);
      await open(tester, 'Dark mode audit');
      await goBack(tester);
      expect(sentTo(adapter, _list), hasLength(1));

      // But its page always is.
      await open(tester, 'Dark mode audit');
      const detail = 'GET $internBase/tasks/task-dark/detail/';
      expect(sentTo(adapter, detail), hasLength(2));
    });

    for (final (how, answer) in [
      ('changed', FakeResponse(200, _task('task-dark', verified))),
      (
        'is gone',
        FakeResponse(400, loadFixture('serializer/intern_task_missing')),
      ),
    ]) {
      testWidgets('one that $how is loaded in every list', (tester) async {
        final adapter = internAdapter();
        final all = adapter.routes[_list]!;
        adapter.routes[_list] = (request) =>
            request.uri.queryParameters['search'] == 'WAITING_FOR_REVIEW'
            ? FakeResponse(200, internPageOf([internTaskJson('task-dark')]))
            : all(request);
        adapter.routes['GET $internBase/tasks/task-dark/detail/'] = (_) =>
            answer;
        await pump(tester, adapter);
        await tester.ensureVisible(find.text('In review'));
        await tester.tap(find.text('In review'));
        await settleIntern(tester);
        await open(tester, 'Dark mode audit');
        await goBack(tester);
        await tester.ensureVisible(find.text('All'));
        await tester.tap(find.text('All'));
        await settleIntern(tester);

        expect(searches(adapter), [
          null,
          'WAITING_FOR_REVIEW',
          'WAITING_FOR_REVIEW',
          null,
        ]);
      });
    }

    testWidgets('a mark loads the filtered list again', (tester) async {
      final adapter = internAdapter();
      final all = adapter.routes[_list]!;
      adapter.routes[_list] = (request) =>
          request.uri.queryParameters['search'] == 'OVERDUE'
          ? FakeResponse(200, internPageOf([internTaskJson('task-notes')]))
          : all(request);
      serveInternTask(adapter, 'task-notes');
      adapter.routes['PATCH $internBase/tasks/task-notes/'] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_task_saved'));
      await pump(tester, adapter);
      await tester.tap(find.text('Overdue'));
      await settleIntern(tester);
      await open(tester, 'Release notes page');
      await tester.tap(find.widgetWithText(MuFilterChip, 'In progress'));
      await settleIntern(tester);
      await goBack(tester);

      expect(searches(adapter), [null, 'OVERDUE', 'OVERDUE']);
    });

    testWidgets('a task on page 2 is still in sight', (tester) async {
      final adapter = internAdapter();
      final tasks = [
        for (var i = 1; i <= 40; i++)
          internTaskJson('task-checklist', {'id': 't$i', 'title': 'Task $i'}),
      ];
      adapter
        ..routes[_list] = ((request) {
          final page = int.parse(request.uri.queryParameters['pageIndex']!);
          return FakeResponse(
            200,
            internPageOf(
              tasks.sublist((page - 1) * 20, page * 20),
              hasNext: page == 1,
              count: 40,
            ),
          );
        })
        ..routes['GET $internBase/tasks/t35/detail/'] = ((_) =>
            FakeResponse(200, internEnvelope(tasks[34])))
        ..routes['PATCH $internBase/tasks/t35/'] = (_) {
          tasks[34] = {...tasks[34], 'status': 'ON_HOLD'};
          return FakeResponse(200, loadFixture('serializer/intern_task_saved'));
        };
      await pump(tester, adapter, size: const Size(360, 700));
      await tester.scrollUntilVisible(
        find.text('Task 35'),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      await settleIntern(tester);
      await open(tester, 'Task 35');
      await tester.tap(find.widgetWithText(MuFilterChip, 'On hold'));
      await settleIntern(tester);
      await goBack(tester);

      expect(find.text('Task 35').hitTestable(), findsOneWidget);
      expect(inRow('Task 35', 'On hold · Due Sat 2 Jan'), findsOneWidget);
      expect(
        [
          for (final uri in sentTo(adapter, _list))
            uri.queryParameters['pageIndex'],
        ],
        ['1', '2', '1', '2'],
      );
    });

    testWidgets('a task that is gone has no row', (tester) async {
      final adapter = internAdapter();
      adapter.routes['GET $internBase/tasks/task-dark/detail/'] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_task_missing'));
      await pump(tester, adapter);
      await open(tester, 'Dark mode audit');
      expect(find.text('Task not found'), findsOneWidget);

      adapter.holds[_list] = Completer<void>().future;
      await tester.tap(find.text('Go back'));
      await settleIntern(tester);
      expect(find.text('Dark mode audit'), findsNothing);
      expect(find.text('12 tasks'), findsOneWidget);
      expect(sentTo(adapter, _list), hasLength(2), reason: 'pages moved up');
    });

    group('that was submitted, before its new state is known', () {
      const change = 'PATCH $internBase/tasks/task-checklist/';
      const detail = 'GET $internBase/tasks/task-checklist/detail/';

      /// Submits the task, whose page can't be loaded again then, or
      /// [loads] for good.
      Future<FakeHttpAdapter> submit(
        WidgetTester tester, {
        bool loads = false,
      }) async {
        final adapter = internAdapter();
        serveInternTask(adapter, 'task-checklist');
        await pump(tester, adapter);
        await open(tester, 'Onboarding checklist');
        await tester.tap(find.text('Submit task'));
        await settleIntern(tester);
        final never = Completer<void>();
        adapter.routes[change] = (_) {
          adapter.routes[detail] = (_) => internRefusal('Down.', status: 500);
          if (loads) adapter.holds[detail] = never.future;
          return FakeResponse(200, loadFixture('serializer/intern_task_saved'));
        };
        await tester.enterText(find.byType(TextField), 'https://x.in/1');
        await tester.tap(find.widgetWithText(MuButton, 'Submit task'));
        await settleIntern(tester);
        await letToastLeave(tester);
        expect(find.text('Retry'), loads ? findsNothing : findsOneWidget);
        return adapter;
      }

      testWidgets('nothing is said of the old one', (tester) async {
        final adapter = await submit(tester, loads: true);
        adapter.holds[_list] = Completer<void>().future;
        await goBack(tester);
        expect(find.text('Loading tasks…'), findsOneWidget);
        expect(find.text('Onboarding checklist'), findsNothing);
      });

      testWidgets('the list loads', (tester) async {
        final adapter = await submit(tester);
        final reply = Completer<void>();
        adapter
          ..routes[_list] = ((_) => FakeResponse(
            200,
            internPageOf([
              internTaskJson('task-checklist', {
                'status': 'WAITING_FOR_REVIEW',
              }),
            ]),
          ))
          ..holds[_list] = reply.future;
        await goBack(tester);
        expect(find.text('Loading tasks…'), findsOneWidget);
        expect(find.text('Onboarding checklist'), findsNothing);

        reply.complete();
        await settleIntern(tester);
        expect(
          inRow('Onboarding checklist', 'Waiting for your Lead'),
          findsOneWidget,
        );
      });

      testWidgets('or says that it can’t', (tester) async {
        final adapter = await submit(tester);
        final works = adapter.routes[_list]!;
        adapter.routes[_list] = (_) => internRefusal('Down.', status: 500);
        await goBack(tester);
        expect(find.text('Onboarding checklist'), findsNothing);

        adapter.routes[_list] = works;
        await tester.tap(find.text('Retry'));
        await settleIntern(tester);
        expect(find.text('13 tasks'), findsOneWidget);
      });
    });

    testWidgets('that is still being marked, it loads when that is through', (
      tester,
    ) async {
      final adapter = internAdapter();
      const change = 'PATCH $internBase/tasks/task-checklist/';
      final reply = Completer<void>();
      serveInternTask(adapter, 'task-checklist');
      adapter
        ..routes[change] = ((_) =>
            FakeResponse(200, loadFixture('serializer/intern_task_saved')))
        ..holds[change] = reply.future;
      await pump(tester, adapter);
      await open(tester, 'Onboarding checklist');
      await tester.tap(find.widgetWithText(MuFilterChip, 'On hold'));
      await tester.pump();
      // Pulling the page down meanwhile doesn't let go of it.
      await pullToRefresh(tester, find.text('Onboarding checklist'));
      await goBack(tester);
      expect(sentTo(adapter, _list), hasLength(1));

      reply.complete();
      await settleIntern(tester);
      expect(sentTo(adapter, _list), hasLength(2));
    });

    testWidgets('a page that couldn’t load changes nothing', (tester) async {
      final adapter = internAdapter();
      adapter.routes['GET $internBase/tasks/task-dark/detail/'] = (_) =>
          internRefusal('Down.', status: 500);
      await pump(tester, adapter);
      await open(tester, 'Dark mode audit');
      await goBack(tester);

      expect(inRow('Dark mode audit', 'Waiting for your Lead'), findsOneWidget);
      expect(sentTo(adapter, _list), hasLength(1));
    });

    testWidgets('also after a refresh of the list that failed', (tester) async {
      final adapter = internAdapter();
      await pump(tester, adapter);
      adapter
        ..routes[_list] = ((_) => const FakeResponse(-1, null))
        ..routes['GET $internBase/tasks/task-dark/detail/'] = (_) =>
            const FakeResponse(-1, null);
      await pullToRefresh(tester, find.text('13 tasks'));
      await letToastLeave(tester);
      await open(tester, 'Dark mode audit');
      expect(find.text('Retry'), findsOneWidget);
      await goBack(tester);

      expect(find.text('13 tasks'), findsOneWidget);
      expect(find.text('Retry'), findsNothing);
      expect(sentTo(adapter, _list), hasLength(2));
    });
  });

  testWidgets('coming back on another day, what is due says so', (
    tester,
  ) async {
    var now = internTestNow;
    await pumpIntern(
      tester,
      internAdapter(),
      '/intern/tasks',
      clock: () => now,
      size: _tall,
    );
    expect(inRow('Icon set clean-up', 'Not started · Due Fri 1 Jan'), findsOne);

    now = now.add(const Duration(days: 1));
    await leaveAndComeBack(tester);
    expect(inRow('Icon set clean-up', 'Not started · Due tomorrow'), findsOne);
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    await pump(
      tester,
      internAdapter(),
      size: const Size(320, 3600),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
    expect(find.text('Write the API runbook'), findsOneWidget);
  });
}
