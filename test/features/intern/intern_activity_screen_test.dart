import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_filter.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_tasks_providers.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_activity_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_review_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_task_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_timesheet_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _sheets = 'GET $internBase/timesheets/';
const _reviews = 'GET $internBase/monthly-reviews/';
const _tasks = 'GET $internBase/tasks/mine/';

/// What the intern logged, sent and submitted. Today is 30 December 2026.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() => adapter = internAdapter());

  /// Tall enough for the 13 recorded rows.
  Future<void> pump(
    WidgetTester tester, {
    Size size = const Size(360, 1800),
    double textScale = 1,
  }) => pumpIntern(
    tester,
    adapter,
    '/intern/activity',
    size: size,
    textScale: textScale,
  );

  List<MuFeedRow> rows(WidgetTester tester) =>
      tester.widgetList<MuFeedRow>(find.byType(MuFeedRow)).toList();

  List<String> subjects(WidgetTester tester) => [
    for (final row in rows(tester)) row.subject,
  ];

  Future<void> choose(WidgetTester tester, String chip) async {
    final finder = find.widgetWithText(MuFilterChip, chip);
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await settleIntern(tester);
  }

  /// The pages asked for, in order.
  List<String?> pagesOf(String route) => [
    for (final uri in sentTo(adapter, route)) uri.queryParameters['pageIndex'],
  ];

  FakeResponse down(Object? _) => internRefusal('Down.', status: 500);

  testWidgets('the home leads to it', (tester) async {
    await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
    await tester.tap(find.text('All activity'));
    await settleIntern(tester);
    expect(subjects(tester), contains('Review of November 2026'));
  });

  testWidgets('everything, newest first, and what became of it', (
    tester,
  ) async {
    await pump(tester);
    expect(
      [
        for (final row in rows(tester))
          (row.subject, row.time, row.trailingLabel),
      ],
      [
        ('Timesheet', 'Yesterday · 8 hours', null),
        ('Community survey', 'Yesterday · Verified', '20 karma'),
        ('Fix the footer links', 'Yesterday · Waiting for review', null),
        ('Dark mode audit', 'Yesterday · Waiting for review', null),
        ('Timesheet', 'Mon 28 Dec · 7 hours', null),
        ('Timesheet', 'Tue 22 Dec · 5.25 hours', null),
        (
          'Empty states for every list',
          'Mon 21 Dec · Returned by the Appraiser',
          null,
        ),
        ('Profile card component', 'Thu 17 Dec · Waiting for appraisal', null),
        ('Login page with OTP', 'Fri 11 Dec · Appraised', '108 karma'),
        ('Review of November 2026', 'Tue 1 Dec · Approved', null),
        ('Timesheet', 'Fri 27 Nov · 7.5 hours', null),
        ('Timesheet', 'Thu 26 Nov · 6 hours', null),
        ('Set up the staging server', 'Thu 5 Nov · Appraised', '50 karma'),
      ],
    );
    // Only where there is some.
    expect(find.textContaining('+'), findsNWidgets(3));
    expect(find.text('+108'), findsOneWidget);
    // What the day was about.
    expect(
      rows(tester).first.body,
      'Finished the dark mode audit and fixed the footer links.',
    );
    expect(rows(tester).last.divider, isFalse);
    expect(rows(tester).first.divider, isTrue);
  });

  testWidgets('each kind has its icon, and says how it stands', (tester) async {
    await pump(tester);
    (IconData, MuFeedTone) look(String subject) {
      final icon =
          rows(tester).firstWhere((row) => row.subject == subject).leading
              as MuFeedIcon;
      return (icon.icon, icon.tone);
    }

    expect(look('Timesheet'), (LucideIcons.clipboardCheck, MuFeedTone.event));
    expect(look('Review of November 2026'), (
      LucideIcons.lineChart,
      MuFeedTone.done,
    ));
    expect(look('Login page with OTP'), (
      LucideIcons.listChecks,
      MuFeedTone.done,
    ));
    expect(look('Dark mode audit'), (
      LucideIcons.listChecks,
      MuFeedTone.pending,
    ));
  });

  testWidgets('a screen reader hears that a title is a task’s', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester);
    expect(
      find.semantics.byLabel(
        'Task, Login page with OTP, Fri 11 Dec · Appraised, 108 karma',
      ),
      findsOne,
    );
    expect(
      find.semantics.byLabel('Review of November 2026, Tue 1 Dec · Approved'),
      findsOne,
    );
    semantics.dispose();
  });

  testWidgets('of a day’s text, the first line is enough', (tester) async {
    adapter.routes[_sheets] = (_) => FakeResponse(
      200,
      internPageOf([
        internTimesheetJson('sheet-dec-29', {
          'description': 'Fixed the footer links.\n\nThen the dark mode.',
        }),
      ]),
    );
    await pump(tester);
    expect(rows(tester).first.body, 'Fixed the footer links.');
  });

  testWidgets('what isn’t known isn’t said', (tester) async {
    adapter
      ..routes[_sheets] = ((_) => FakeResponse(200, internPageOf(const [])))
      ..routes[_reviews] = ((_) => FakeResponse(
        200,
        internPageOf([
          internReviewJson('intern_review', {
            'status': 'ODD',
            'updated_at': null,
            'created_at': null,
          }),
        ]),
      ))
      ..routes[_tasks] = (_) => FakeResponse(200, internPageOf(const []));
    await pump(tester);
    expect(rows(tester).single.subject, 'Review of November 2026');
    expect(rows(tester).single.time, isEmpty);
  });

  group('a chip', () {
    testWidgets('leaves only its kind', (tester) async {
      await pump(tester);
      final all = subjects(tester);
      for (final (chip, first, count) in [
        ('Timesheets', 'Timesheet', 5),
        ('Reviews', 'Review of November 2026', 1),
        ('Tasks', 'Community survey', 7),
      ]) {
        await choose(tester, chip);
        expect(subjects(tester).first, first);
        expect(rows(tester), hasLength(count));
        expect(
          [
            for (final chip in tester.widgetList<MuFilterChip>(
              find.byType(MuFilterChip),
            ))
              if (chip.selected) chip.label,
          ],
          [chip],
        );
      }
      await choose(tester, 'All');
      expect(subjects(tester), all);
      // It was all there already.
      for (final route in [_sheets, _reviews, _tasks]) {
        expect(pagesOf(route), ['1']);
      }
    });

    testWidgets('starts at the top', (tester) async {
      await pump(tester, size: const Size(360, 500));
      await tester.scrollUntilVisible(
        find.text('Login page with OTP'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.textContaining('Finished the dark mode'), findsNothing);
      await choose(tester, 'Timesheets');
      expect(find.textContaining('Finished the dark mode'), findsOneWidget);
    });

    testWidgets('says so when there is nothing of its kind', (tester) async {
      for (final route in [_sheets, _reviews, _tasks]) {
        adapter.routes[route] = (_) =>
            FakeResponse(200, internPageOf(const []));
      }
      await pump(tester);
      for (final (chip, title, text) in [
        (
          'All',
          'Nothing here yet',
          'The days you log, the reviews you send and the tasks you submit '
              'show up here.',
        ),
        ('Timesheets', 'No timesheets yet', 'The days you log show up here.'),
        ('Reviews', 'No reviews yet', 'The reviews you send show up here.'),
        (
          'Tasks',
          'No submitted tasks yet',
          'The tasks you submit show up here.',
        ),
      ]) {
        await choose(tester, chip);
        expect(find.text(title), findsOneWidget);
        expect(find.text(text), findsOneWidget);
        expectNothingPictured(tester);
      }
    });
  });

  group('a row', () {
    /// Its detail, what it is found by, and the page that it opens.
    final kinds = {
      'timesheet': (
        route: 'GET $internBase/timesheets/sheet-dec-29/',
        row: internTimesheetJson('sheet-dec-29'),
        find: find.textContaining('Finished the dark mode audit'),
        page: InternTimesheetScreen,
        list: _sheets,
      ),
      'review': (
        route: 'GET $internBase/monthly-reviews/review-nov/',
        row: internReviewJson('intern_review'),
        find: find.text('Review of November 2026'),
        page: InternReviewScreen,
        list: _reviews,
      ),
      'task': (
        route: 'GET $internBase/tasks/task-dark/detail/',
        row: internTaskJson('task-dark'),
        find: find.text('Dark mode audit'),
        page: InternTaskScreen,
        list: _tasks,
      ),
    };

    for (final MapEntry(key: kind, value: each) in kinds.entries) {
      /// Makes the backend answer the page with this.
      void answer(Map<String, dynamic> row) =>
          adapter.routes[each.route] = (_) =>
              FakeResponse(200, internEnvelope(row));

      Future<void> openAndComeBack(WidgetTester tester) async {
        await tester.tap(each.find);
        await settleIntern(tester);
        expect(find.byType(each.page), findsOneWidget);
        await goBack(tester);
        expect(find.byType(each.page), findsNothing);
      }

      testWidgets('of a $kind opens its page', (tester) async {
        answer(each.row);
        await pump(tester);
        final before = subjects(tester);
        await openAndComeBack(tester);
        expect(subjects(tester), before);
        expect(pagesOf(each.list), ['1']);
      });

      testWidgets('of a $kind is gone when that is', (tester) async {
        adapter.routes[each.route] = (_) =>
            FakeResponse(400, loadFixture('serializer/intern_task_missing'));
        await pump(tester);
        final reply = Completer<void>();
        adapter
          ..routes[each.list] = ((_) =>
              FakeResponse(200, internPageOf(const [])))
          ..holds[each.list] = reply.future;
        await openAndComeBack(tester);
        // Before the list is there again.
        expect(each.find, findsNothing);
        expect(rows(tester), hasLength(12));

        reply.complete();
        await settleIntern(tester);
        expect(pagesOf(each.list), ['1', '1']);
        expect(rows(tester).length, lessThan(13));
      });

      testWidgets('of a $kind stays when that couldn’t be loaded', (
        tester,
      ) async {
        adapter.routes[each.route] = down;
        await pump(tester);
        await openAndComeBack(tester);
        expect(each.find, findsOneWidget);
        expect(pagesOf(each.list), ['1']);
      });
    }

    testWidgets('says what its page found out', (tester) async {
      await pump(tester);
      expect(rows(tester)[3].time, 'Yesterday · Waiting for review');
      serveInternTask(adapter, 'task-dark', {
        'is_verified': true,
        'updated_at': '2026-12-30T04:30:00Z',
      });
      // The list couldn't say so.
      adapter.routes[_tasks] = down;
      await tester.tap(find.text('Dark mode audit'));
      await settleIntern(tester);
      await goBack(tester);
      expect(subjects(tester).first, 'Dark mode audit');
      expect(rows(tester).first.time, startsWith('Today · '));
      expect(rows(tester).first.time, isNot(contains('Lead')));
    });
  });

  group('what the intern changes on a row’s page', () {
    /// Changes the 28th from 7 to 6 hours. [whenSaved] is what the lists do
    /// from then on.
    Future<void> change(WidgetTester tester, void Function() whenSaved) async {
      var changed = false;
      adapter
        ..routes['GET $internBase/timesheets/sheet-dec-28/'] = ((_) =>
            FakeResponse(
              200,
              internFixture(
                'intern_timesheet',
                changed ? const {'hours': 6.0} : const {},
              ),
            ))
        ..routes['PATCH $internBase/timesheets/sheet-dec-28/'] = (_) {
          changed = true;
          whenSaved();
          return FakeResponse(
            200,
            loadFixture('serializer/intern_timesheet_edited'),
          );
        };
      await pump(tester);
      await tester.tap(find.textContaining('Mon 28 Dec'));
      await settleIntern(tester);
      await tester.tap(find.widgetWithText(MuButton, 'Edit'));
      await settleIntern(tester);
      await tester.enterText(
        find.widgetWithText(MuTextField, 'Hours worked'),
        '6',
      );
      await tester.enterText(
        find.widgetWithText(MuTextField, 'Why you’re changing it'),
        'Counted lunch',
      );
      await tester.pump();
      await tester.tap(find.widgetWithText(MuButton, 'Save changes'));
      await settleIntern(tester);
      await letToastLeave(tester);
      await goBack(tester);
    }

    String the28th(WidgetTester tester) => rows(
      tester,
    ).map((row) => '${row.time}').singleWhere((time) => time.contains('28'));

    testWidgets('is there before the lists have loaded again', (tester) async {
      final reply = Completer<void>();
      await change(tester, () => adapter.holds[_sheets] = reply.future);
      expect(the28th(tester), 'Mon 28 Dec · 6 hours');
      reply.complete();
      await settleIntern(tester);
      // The recorded list doesn't know of the change.
      expect(the28th(tester), 'Mon 28 Dec · 7 hours');
    });

    testWidgets('is there when they can’t be loaded', (tester) async {
      await change(tester, () => adapter.routes[_sheets] = down);
      await tester.pump(const Duration(seconds: 30));
      expect(the28th(tester), 'Mon 28 Dec · 6 hours');
      expect(rows(tester), hasLength(13));
    });
  });

  group('after a pull that failed for one list', () {
    Future<void> pullWithoutReviews(WidgetTester tester) async {
      adapter.routes[_reviews] = down;
      await pullToRefresh(tester, find.byType(CustomScrollView));
      await letToastLeave(tester);
    }

    testWidgets('another chip and back keeps everything', (tester) async {
      await pump(tester);
      await pullWithoutReviews(tester);
      final asked = pagesOf(_reviews);
      await choose(tester, 'Timesheets');
      expect(rows(tester), hasLength(5));
      await choose(tester, 'All');
      expect(rows(tester), hasLength(13));
      expect(pagesOf(_reviews), asked);
    });

    testWidgets('a task the Lead verified says so', (tester) async {
      await pump(tester);
      await pullWithoutReviews(tester);
      serveInternTask(adapter, 'task-dark', {
        'is_verified': true,
        'appraisal_status': 'PENDING',
        'updated_at': '2026-12-30T04:30:00Z',
      });
      await tester.tap(find.text('Dark mode audit'));
      await settleIntern(tester);
      final before = pagesOf(_tasks).length;
      await goBack(tester);
      expect(pagesOf(_tasks), hasLength(before + 1));
    });
  });

  testWidgets('a changed task loads every list of tasks again', (tester) async {
    await pump(tester);
    // The tasks page keeps the lists of its chips for a while.
    ProviderScope.containerOf(
      tester.element(find.byType(InternActivityScreen)),
    ).listen(
      internTasksControllerProvider(
        const InternTaskFilter.withStatus(InternTaskStatus.waitingForReview),
      ),
      (_, _) {},
    );
    await settleIntern(tester);
    serveInternTask(adapter, 'task-dark', {
      'is_verified': true,
      'updated_at': '2026-12-30T04:30:00Z',
    });
    await tester.tap(find.text('Dark mode audit'));
    await settleIntern(tester);
    await goBack(tester);
    expect(
      [
        for (final uri in sentTo(adapter, _tasks))
          uri.queryParameters['search'],
      ],
      unorderedEquals([null, 'WAITING_FOR_REVIEW', null, 'WAITING_FOR_REVIEW']),
    );
  });

  testWidgets('a changed task loads the lists of tasks again, also while only '
      'the reviews load', (tester) async {
    await pump(tester);
    final reply = Completer<void>();
    adapter.holds[_reviews] = reply.future;
    await pullToRefresh(tester, find.byType(CustomScrollView));
    serveInternTask(adapter, 'task-dark', {
      'is_verified': true,
      'appraisal_status': 'PENDING',
      'updated_at': '2026-12-30T04:30:00Z',
    });
    final list = Completer<void>();
    adapter.holds[_tasks] = list.future;
    final before = pagesOf(_tasks).length;
    await tester.tap(find.text('Dark mode audit'));
    await settleIntern(tester);
    await goBack(tester);
    expect(
      rows(tester).singleWhere((row) => row.subject == 'Dark mode audit').time,
      'Today · Waiting for appraisal',
    );
    expect(pagesOf(_tasks), hasLength(before + 1));
    reply.complete();
    list.complete();
    await settleIntern(tester);
  });

  /// Twenty days, on two pages.
  void serveTwentyDays() => adapter.routes[_sheets] = (request) {
    final page = int.parse(request.uri.queryParameters['pageIndex']!);
    return FakeResponse(
      200,
      internPageOf([
        for (var i = page * 10 - 9; i <= page * 10; i++)
          internTimesheetJson('sheet-dec-29', {
            'id': 'sheet-$i',
            'entry_date': '2026-12-${30 - i}',
            'description': 'Day $i',
          }),
      ], hasNext: page == 1),
    );
  };

  testWidgets('more come as the end comes into view', (tester) async {
    serveTwentyDays();
    await pump(tester, size: const Size(360, 640));
    expect(pagesOf(_sheets), ['1']);
    await tester.scrollUntilVisible(
      find.textContaining('Day 20'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    expect(pagesOf(_sheets), ['1', '2']);
    expect(pagesOf(_tasks), ['1']);
  });

  group('a pull', () {
    testWidgets('loads everything again, once', (tester) async {
      await pump(tester);
      adapter.routes[_reviews] = (_) => FakeResponse(
        200,
        internPageOf([
          internReviewJson('intern_review_pending'),
          internReviewJson('intern_review'),
        ]),
      );
      await pullToRefresh(tester, find.byType(CustomScrollView));
      expect(subjects(tester), contains('Review of December 2026'));
      for (final route in [_sheets, _reviews, _tasks]) {
        expect(pagesOf(route), ['1', '1']);
      }
    });

    testWidgets('of one kind asks only for that', (tester) async {
      await pump(tester);
      await choose(tester, 'Tasks');
      await pullToRefresh(tester, find.byType(CustomScrollView));
      expect(pagesOf(_tasks), ['1', '1']);
      expect(pagesOf(_sheets), ['1']);
      expect(pagesOf(_reviews), ['1']);
    });

    testWidgets('that fails keeps everything and says so', (tester) async {
      await pump(tester);
      adapter.routes[_tasks] = down;
      await pullToRefresh(tester, find.byType(CustomScrollView));
      expect(rows(tester), hasLength(13));
      expect(find.byIcon(LucideIcons.alertTriangle), findsOneWidget);
      // There is no more to load, so there is no end to say so.
      expect(find.text('Try again'), findsNothing);
      await letToastLeave(tester);
    });

    testWidgets('lasts until every list is there, also when one fails', (
      tester,
    ) async {
      await pump(tester);
      adapter.routes[_reviews] = down;
      final reply = Completer<void>();
      adapter.holds[_tasks] = reply.future;
      await pullToRefresh(tester, find.byType(CustomScrollView));
      expect(find.byType(RefreshProgressIndicator), findsOneWidget);
      expect(find.byIcon(LucideIcons.alertTriangle), findsNothing);

      reply.complete();
      await settleIntern(tester);
      expect(find.byType(RefreshProgressIndicator), findsNothing);
      expect(find.byIcon(LucideIcons.alertTriangle), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('that fails keeps the end from loading more', (tester) async {
      serveTwentyDays();
      await pump(tester, size: const Size(360, 640));
      final tasks = adapter.routes[_tasks]!;
      adapter.routes[_tasks] = down;
      await pullToRefresh(tester, find.byType(CustomScrollView));
      await letToastLeave(tester);
      await tester.scrollUntilVisible(
        find.text('Try again'),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      await settleIntern(tester);
      expect(pagesOf(_sheets), ['1', '1']);
      expect(pagesOf(_tasks), ['1', '1']);

      adapter.routes[_tasks] = tasks;
      await tester.tap(find.text('Try again'));
      await settleIntern(tester);
      expect(find.text('Try again'), findsNothing);
      expect(pagesOf(_tasks), ['1', '1', '1']);
    });

    testWidgets('that fails while there is more says so at the end', (
      tester,
    ) async {
      adapter.routes[_sheets] = (request) => FakeResponse(
        200,
        internPageOf([
          internTimesheetJson('sheet-dec-29'),
          internTimesheetJson('sheet-dec-28'),
        ], hasNext: true),
      );
      // Its next page never comes, so that the end can be seen.
      final works = adapter.routes[_sheets]!;
      adapter.routes[_sheets] = (request) =>
          request.uri.queryParameters['pageIndex'] == '1'
          ? works(request)
          : down(null);
      await pump(tester);
      expect(find.text('Try again'), findsOneWidget);
      expect(rows(tester), hasLength(5));

      final tasks = adapter.routes[_tasks]!;
      adapter.routes[_tasks] = down;
      await pullToRefresh(tester, find.byType(CustomScrollView));
      await letToastLeave(tester);
      expect(rows(tester), hasLength(5));
      expect(find.text('Try again'), findsOneWidget);
      // The end that is in view doesn't try by itself, over and over.
      expect(pagesOf(_tasks), ['1', '1']);

      adapter.routes[_tasks] = tasks;
      adapter.routes[_sheets] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_timesheets'));
      await tester.tap(find.text('Try again'));
      await settleIntern(tester);
      expect(rows(tester), hasLength(13));
      expect(find.text('Try again'), findsNothing);
      expect(pagesOf(_tasks), ['1', '1', '1']);
    });
  });

  testWidgets('a failed load says so, and Retry shows that it loads', (
    tester,
  ) async {
    final works = adapter.routes[_reviews]!;
    adapter.routes[_reviews] = down;
    await pump(tester);
    expect(find.byType(ErrorRetryView), findsOneWidget);
    // Another kind is there all the same.
    await choose(tester, 'Timesheets');
    expect(rows(tester), hasLength(5));
    await choose(tester, 'All');

    final reply = Completer<void>();
    adapter
      ..routes[_reviews] = works
      ..holds[_reviews] = reply.future;
    await tester.tap(find.text('Retry'));
    await settleIntern(tester);
    expect(find.text('Loading your activity…'), findsOneWidget);
    expect(find.text('Retry'), findsNothing);

    reply.complete();
    await settleIntern(tester);
    expect(rows(tester), hasLength(13));
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    adapter.routes[_tasks] = (_) => FakeResponse(
      200,
      internPageOf([
        internTaskJson('task-otp', {
          'title': 'Internationalisation of the certificate templates',
          'karma_awarded': 1250,
        }),
      ]),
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
