import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _reviews = 'GET $internBase/monthly-reviews/';
const _month = 'GET $internBase/monthly-reviews/prefill/';
const _sheets = 'GET $internBase/timesheets/';
const _tasks = 'GET $internBase/tasks/mine/';
const _task = 'GET $internBase/tasks/task-search/detail/';
const _leaves = 'GET $internBase/leave/';

/// What was sent can't be loaded again at first. Whichever page opens then:
/// none shows what was there before.
void main() {
  late FakeHttpAdapter adapter;

  /// The answers from before the connection was lost.
  late Map<String, FakeResponse Function(RequestOptions)> works;

  setUp(() {
    adapter = internAdapter();
    works = {...adapter.routes};
  });

  Finder field(String label) => find.widgetWithText(MuTextField, label);

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder.hitTestable());
    await settleIntern(tester);
  }

  Future<void> press(WidgetTester tester, String button) =>
      tap(tester, find.widgetWithText(MuButton, button));

  /// Also in a row, whose title goes on with what follows it.
  Finder text(String text) => find.textContaining(text, findRichText: true);

  Future<void> choose(WidgetTester tester, String chip) async {
    final finder = find.widgetWithText(MuFilterChip, chip, skipOffstage: false);
    await tester.ensureVisible(finder);
    await tester.pump();
    await tap(tester, finder);
  }

  /// The row called [title], its status included.
  MuFeedRow row(WidgetTester tester, String title) =>
      tester.widget(find.widgetWithText(MuFeedRow, title));

  Future<void> writeReview(WidgetTester tester) async {
    await press(tester, 'Write your review');
    await tester.enterText(field('What you learned'), 'Testing.');
    await press(tester, 'Send review');
    await letToastLeave(tester);
  }

  Future<void> logDay(WidgetTester tester) async {
    await tester.enterText(field('Hours worked'), '6');
    await tester.enterText(
      field('What you did'),
      'Reviewed two pull requests and wrote the notes.',
    );
    await press(tester, 'Save timesheet');
    await letToastLeave(tester);
  }

  Future<void> submitTask(WidgetTester tester) async {
    await tap(tester, find.text('Search results page'));
    await press(tester, 'Submit task');
    await press(tester, 'Submit task');
    await letToastLeave(tester);
    await goBack(tester);
  }

  /// What the backend has once the task is submitted.
  FakeResponse submitted(RequestOptions _) => FakeResponse(
    200,
    internPageOf([
      internTaskJson('task-search', {'status': 'WAITING_FOR_REVIEW'}),
    ]),
  );

  group('a page that opens again loads it first:', () {
    for (final (name, caption, route, answer, list, send, old, now, says) in [
      (
        'the reviews',
        'Look back at your month',
        'POST $internBase/monthly-reviews/',
        'intern_review_sent',
        _month,
        writeReview,
        'Write your review',
        (_) => FakeResponse(
          200,
          loadFixture('serializer/intern_review_month_pending'),
        ),
        'Change your review',
      ),
      (
        'the timesheets',
        'What you did each day',
        'POST $internBase/timesheets/',
        'intern_timesheet_saved',
        _sheets,
        (WidgetTester tester) async {
          await press(tester, 'Log today');
          await logDay(tester);
        },
        'Log today',
        (_) => FakeResponse(
          200,
          internPageOf([
            internTimesheetJson('sheet-dec-29', {
              'id': 'new',
              'entry_date': '2026-12-30',
            }),
            internTimesheetJson('sheet-dec-29'),
          ]),
        ),
        'Today and yesterday are logged.',
      ),
      (
        'the tasks',
        'What’s assigned to you',
        'PATCH $internBase/tasks/task-search/',
        'intern_task_saved',
        _tasks,
        submitTask,
        'Sent back',
        submitted,
        'Waiting for review',
      ),
      (
        'the leave',
        'Ask for days off',
        'POST $internBase/leave/',
        'intern_leave_requested',
        _leaves,
        (WidgetTester tester) async {
          await press(tester, 'Request leave');
          await tap(tester, find.widgetWithText(MuFilterChip, 'Sick'));
          await tester.enterText(find.byType(TextField), 'Fever');
          await tap(tester, find.widgetWithText(MuPickField, 'First day'));
          await tap(tester, find.text('OK'));
          await press(tester, 'Request leave');
          await letToastLeave(tester);
        },
        'Casual leave',
        (_) => FakeResponse(
          200,
          internPageOf([
            internLeaveJson('leave-wedding', {
              'id': 'new',
              'leave_type': 'SICK',
            }),
          ]),
        ),
        'Sick leave',
      ),
    ]) {
      testWidgets(name, (tester) async {
        serveInternTask(adapter, 'task-search');
        savesButLoses(
          adapter,
          route,
          answer,
          lists: [list, if (list == _tasks) _task],
        );
        await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
        await tap(tester, find.text(caption));
        expect(text(old), findsWidgets);
        await send(tester);
        expect(text(old), findsNothing);
        await goBack(tester);
        expect(find.text('Intern workspace'), findsOneWidget);

        // The connection is back.
        adapter.routes
          ..addAll(works)
          ..[list] = now;
        await tap(tester, find.text(caption));
        expect(find.text('Intern workspace'), findsNothing);
        expect(text(old), findsNothing);
        await tap(tester, find.text('Retry'));
        expect(text(says), findsWidgets);
        expect(text(old), findsNothing);
        expect(find.text('Retry'), findsNothing);
      });
    }

    testWidgets('the activity', (tester) async {
      serveInternTask(adapter, 'task-search');
      savesButLoses(
        adapter,
        'PATCH $internBase/tasks/task-search/',
        'intern_task_saved',
        lists: [_tasks, _task],
      );
      final router = await pumpIntern(
        tester,
        adapter,
        '/intern',
        size: internHomeSize,
      );
      await tap(tester, find.text('What’s assigned to you'));
      await submitTask(tester);
      await goBack(tester);

      adapter.routes
        ..addAll(works)
        ..[_tasks] = submitted;
      unawaited(router.push<void>('/intern/activity'));
      await settleIntern(tester);
      expect(find.byType(MuFeedRow).hitTestable(), findsNothing);
      await tap(tester, find.text('Retry'));
      expect(find.text('Search results page'), findsWidgets);
    });
  });

  testWidgets(
    'the home, after a form that a link had opened, says nothing old',
    (tester) async {
      final router = await pumpIntern(
        tester,
        adapter,
        '/intern/monthly-review/write',
        size: internHomeSize,
      );
      // The backend saved it, but no answer gets through any more.
      adapter.routes['POST $internBase/monthly-reviews/'] = (_) {
        adapter.routes[_month] = (_) => const FakeResponse(-1, null);
        return const FakeResponse(-1, null);
      };
      await tester.enterText(field('What you learned'), 'Testing.');
      await press(tester, 'Send review');
      await letToastLeave(tester);
      router.go('/home');
      await settleIntern(tester);

      adapter.routes[_month] = works[_month]!;
      router.go('/intern');
      await settleIntern(tester);
      expect(row(tester, 'Timesheets').trailingLabel, 'Log today');
      expect(row(tester, 'Monthly review').trailingLabel, isNull);
    },
  );

  testWidgets('another filter doesn’t show the old rows', (tester) async {
    serveInternTask(adapter, 'task-search');
    savesButLoses(
      adapter,
      'PATCH $internBase/tasks/task-search/',
      'intern_task_saved',
      lists: [_tasks, _task],
    );
    // The home below keeps the list of all tasks.
    await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
    await tap(tester, find.text('What’s assigned to you'));
    await choose(tester, 'In progress');
    expect(find.text('Sent back'), findsOneWidget);
    await submitTask(tester);
    expect(find.text('Sent back'), findsNothing);

    await choose(tester, 'All');
    expect(find.text('Sent back'), findsNothing);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('nor does another kind of activity', (tester) async {
    serveInternTask(adapter, 'task-search');
    savesButLoses(
      adapter,
      'PATCH $internBase/tasks/task-search/',
      'intern_task_saved',
      lists: [_tasks, _task],
    );
    final router = await pumpIntern(
      tester,
      adapter,
      '/intern/activity',
      size: const Size(360, 1800),
    );
    await choose(tester, 'Tasks');
    await choose(tester, 'Reviews');
    unawaited(router.push<void>('/intern/tasks'));
    await settleIntern(tester);
    await submitTask(tester);
    await goBack(tester);

    // It has nothing to do with them.
    expect(find.text('Review of November 2026'), findsOneWidget);
    await choose(tester, 'Tasks');
    expect(find.byType(MuFeedRow), findsNothing);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('another month doesn’t show the old days', (tester) async {
    const sheet = '$internBase/timesheets/new-year';
    Map<String, dynamic> newYearsEve([
      Map<String, dynamic> changes = const {},
    ]) => internTimesheetJson('sheet-dec-29', {
      'id': 'new-year',
      'entry_date': '2026-12-31',
      ...changes,
    });
    adapter
      ..routes[_sheets] = ((request) => FakeResponse(
        200,
        internPageOf([
          if (request.uri.queryParameters['search'] == '2026-12') newYearsEve(),
        ]),
      ))
      ..routes['GET $sheet/'] = (_) =>
          FakeResponse(200, internEnvelope(newYearsEve()));
    savesButLoses(
      adapter,
      'PATCH $sheet/',
      'intern_timesheet_edited',
      lists: [_sheets, 'GET $sheet/'],
    );
    // Saturday 2 January: the last day on which it can be changed.
    await pumpIntern(
      tester,
      adapter,
      '/intern',
      clock: () => DateTime.utc(2027, 1, 2, 5),
      size: internHomeSize,
    );
    await tap(tester, find.text('What you did each day'));
    await tap(tester, find.byTooltip('Previous month'));
    await tap(tester, text('Thu 31 Dec'));
    await press(tester, 'Edit');
    await tester.enterText(field('Hours worked'), '6');
    await tester.enterText(field('Why you’re changing it'), 'Counted lunch');
    await press(tester, 'Save changes');
    await letToastLeave(tester);
    await goBack(tester);
    expect(find.text('December 2026'), findsOneWidget);
    expect(text('Thu 31 Dec'), findsNothing);

    await goBack(tester);
    await tap(tester, find.text('What you did each day'));
    await tap(tester, find.byTooltip('Previous month'));
    expect(find.text('December 2026'), findsOneWidget);
    expect(text('Thu 31 Dec'), findsNothing);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('a month that begins meanwhile isn’t said to be empty', (
    tester,
  ) async {
    // Thursday 31 December, ten to midnight in India.
    var now = DateTime.utc(2026, 12, 31, 18, 20);
    savesButLoses(
      adapter,
      'POST $internBase/timesheets/',
      'intern_timesheet_saved',
      lists: [_sheets],
    );
    await pumpIntern(tester, adapter, '/intern/timesheets', clock: () => now);
    await press(tester, 'Log today');
    now = DateTime.utc(2027, 1, 1, 5);
    await leaveAndComeBack(tester);
    await tap(tester, find.text('Today, Fri 1 Jan'));
    await logDay(tester);

    expect(find.text('January 2027'), findsOneWidget);
    expect(find.text('Nothing in January 2027.'), findsNothing);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('what has loaded since stays when a later refresh fails', (
    tester,
  ) async {
    serveInternTask(adapter, 'task-search');
    adapter.routes['PATCH $internBase/tasks/task-search/'] = (_) =>
        FakeResponse(200, loadFixture('serializer/intern_task_saved'));
    await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
    await tap(tester, find.text('What’s assigned to you'));
    await submitTask(tester);
    expect(find.text('13 tasks'), findsOneWidget);

    adapter.routes[_tasks] = (_) => const FakeResponse(-1, null);
    await pullToRefresh(tester, find.text('13 tasks'));
    await letToastLeave(tester);
    await choose(tester, 'All');
    expect(find.text('13 tasks'), findsOneWidget);
    await goBack(tester);
    await tap(tester, find.text('What’s assigned to you'));
    expect(find.text('13 tasks'), findsOneWidget);
    expect(find.text('Retry'), findsNothing);
  });

  testWidgets('a page stays as it was while nothing was sent', (tester) async {
    await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
    await tap(tester, find.text('Look back at your month'));
    adapter.routes[_reviews] = (_) => const FakeResponse(-1, null);
    adapter.routes[_month] = (_) => const FakeResponse(-1, null);
    await pullToRefresh(tester, find.byType(CustomScrollView).last);
    await letToastLeave(tester);
    await goBack(tester);

    await tap(tester, find.text('Look back at your month'));
    expect(find.text('Write your review'), findsOneWidget);
    expect(find.text('November 2026').hitTestable(), findsOneWidget);
    expect(find.text('Retry'), findsNothing);
  });
}
