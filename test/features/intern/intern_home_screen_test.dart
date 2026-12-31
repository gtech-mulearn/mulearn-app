import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/hub_section.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_status_pill.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _status = 'GET $internBase/overview/status/';

void main() {
  void answer(FakeHttpAdapter adapter, Map<String, dynamic> changes) =>
      adapter.routes[_status] = (_) =>
          FakeResponse(200, internFixture('intern_status', changes));

  /// The look of the intern's status.
  MuPillTone pill(WidgetTester tester) => tester
      .widget<MuPill>(
        find.descendant(
          of: find.byType(InternStatusPill),
          matching: find.byType(MuPill),
        ),
      )
      .tone;

  /// The row called [title].
  MuFeedRow row(WidgetTester tester, String title) =>
      tester.widget(find.widgetWithText(MuFeedRow, title));

  /// What the row [title] says there is to do, in the look that stands out.
  MuPill? pillOf(WidgetTester tester, String title) => tester
      .widgetList<MuPill>(
        find.descendant(
          of: find.widgetWithText(MuFeedRow, title),
          matching: find.byType(MuPill),
        ),
      )
      .singleOrNull;

  /// The [widget]s in the part called [title].
  Finder inPart(String title, Type widget) => find.descendant(
    of: find.byWidgetPredicate(
      (widget) => widget is HubSection && widget.title == title,
    ),
    matching: find.byType(widget),
  );

  /// What the rows in the part called [title] are about.
  List<String> rowsOf(WidgetTester tester, String title) => [
    for (final row in tester.widgetList<MuFeedRow>(inPart(title, MuFeedRow)))
      row.subject,
  ];

  testWidgets('shows status, team and totals', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpIntern(tester, internAdapter(), '/intern');

    expect(find.text('Intern workspace'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.bySemanticsLabel('Status: Active'), findsOneWidget);
    expect(pill(tester), MuPillTone.success);
    expect(find.text('Pixel Pioneers'), findsOneWidget);
    expect(find.text('Intern since November 2026'), findsOneWidget);
    expect(find.bySemanticsLabel('Intern karma, 168'), findsOneWidget);
    expect(find.bySemanticsLabel('Rank, #2'), findsOneWidget);
    expect(find.bySemanticsLabel('Tasks completed, 6'), findsOneWidget);
    expect(find.textContaining('isn’t active'), findsNothing);
    semantics.dispose();
  });

  for (final (wire, label, tone, meaning) in [
    (
      'AT_RISK',
      'At risk',
      MuPillTone.warning,
      'You’ve been flagged as at risk.',
    ),
    ('ON_LEAVE', 'On leave', MuPillTone.cobalt, 'You’re on approved leave.'),
    (
      'INACTIVE',
      'Inactive',
      MuPillTone.neutral,
      'Your internship isn’t active.',
    ),
  ]) {
    testWidgets('$wire says what it means', (tester) async {
      final adapter = internAdapter();
      answer(adapter, {'status': wire});
      await pumpIntern(tester, adapter, '/intern');

      expect(find.text(label), findsOneWidget);
      expect(pill(tester), tone);
      expect(find.text(meaning), findsOneWidget);
    });
  }

  testWidgets('before the internship starts it says when it does', (
    tester,
  ) async {
    // The backend calls them active, since the day they were added.
    final adapter = internAdapter();
    adapter.routes['GET $internBase/timesheets/prefill/'] = (_) => FakeResponse(
      400,
      loadFixture('serializer/intern_timesheet_prefill_upcoming'),
    );
    await pumpIntern(tester, adapter, '/intern');

    expect(find.text('Your internship starts on 01 Feb 2027.'), findsOneWidget);
    expect(find.text('Pixel Pioneers'), findsOneWidget);
    expect(find.textContaining('Intern since'), findsNothing);
    // Neither a status nor anything to do.
    expect(find.byType(MuPill), findsNothing);
  });

  testWidgets('after the internship it says when it ended', (tester) async {
    final adapter = internAdapter();
    answer(adapter, {'status': 'INACTIVE'});
    adapter.routes['GET $internBase/timesheets/prefill/'] = (_) => FakeResponse(
      400,
      loadFixture('serializer/intern_timesheet_prefill_ended'),
    );
    await pumpIntern(tester, adapter, '/intern');

    expect(find.text('Your internship ended on 05 Jan 2027.'), findsOneWidget);
    expect(find.text('Inactive'), findsOneWidget);
    expect(find.text('Intern since November 2026'), findsOneWidget);
  });

  testWidgets('a status the app doesn’t know is left out, not shown raw', (
    tester,
  ) async {
    final adapter = internAdapter();
    answer(adapter, {'status': 'SABBATICAL', 'join_date': null});
    await pumpIntern(tester, adapter, '/intern');

    expect(find.text('Pixel Pioneers'), findsOneWidget);
    expect(find.textContaining('SABBATICAL'), findsNothing);
    expect(find.textContaining('Intern since'), findsNothing);
    expect(find.text('168'), findsOneWidget);
  });

  testWidgets('someone in no team reads what to do about it', (tester) async {
    final adapter = internAdapter();
    adapter.routes[_status] = (_) =>
        FakeResponse(400, loadFixture('serializer/intern_status_no_team'));
    await pumpIntern(tester, adapter, '/intern');

    expect(find.text('You’re not in an intern team yet'), findsOneWidget);
    expect(find.textContaining('Ask a Lead or an admin'), findsOneWidget);
    expect(find.text('Retry'), findsNothing);
    expect(find.text('INTERN KARMA'), findsNothing);
    // The rest of the workspace is still there.
    expect(find.text('Playbook'), findsOneWidget);
  });

  testWidgets('a failed load says so, and Retry loads again', (tester) async {
    final adapter = internAdapter();
    final works = adapter.routes[_status]!;
    adapter.routes[_status] = (_) => internRefusal('Down.', status: 500);
    await pumpIntern(tester, adapter, '/intern');

    expect(find.text('Retry'), findsOneWidget);
    expect(find.text('You’re not in an intern team yet'), findsNothing);

    final reply = Completer<void>();
    adapter
      ..routes[_status] = works
      ..holds[_status] = reply.future;
    await tester.tap(find.text('Retry'));
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.text('Retry'), findsNothing);
    expect(find.byType(MuDotsLoader), findsOneWidget);
    reply.complete();
    await settleIntern(tester);
    expect(find.text('168'), findsOneWidget);
    expect(find.text('Retry'), findsNothing);
  });

  for (final (what, reply, labels) in [
    (
      'how things stand',
      FakeResponse(200, internFixture('intern_status', {'status': 'AT_RISK'})),
      [
        'Status: At risk',
        'Pixel Pioneers',
        'You’ve been flagged as at risk.',
        'Intern since November 2026',
        'Intern karma, 168',
        'Rank, #2',
        'Tasks completed, 6',
      ],
    ),
    (
      'that it can’t be loaded',
      internRefusal('Down.', status: 500),
      ['Down.', 'Retry'],
    ),
  ]) {
    testWidgets('a screen reader hears $what in the order it is shown', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      final adapter = internAdapter();
      adapter.routes[_status] = (_) => reply;
      await pumpIntern(tester, adapter, '/intern');
      final heard = [
        for (final node in tester.semantics.simulatedAccessibilityTraversal())
          node.label,
      ];
      expect(
        heard.sublist(
          heard.indexOf('Intern workspace') + 1,
          heard.indexOf('YOUR WORK'),
        ),
        labels,
      );
      semantics.dispose();
    });
  }

  testWidgets('pull-to-refresh loads it again', (tester) async {
    final adapter = internAdapter();
    await pumpIntern(tester, adapter, '/intern');
    expect(sentTo(adapter, _status), hasLength(1));

    answer(adapter, {'total_intern_karma': 276});
    await pullToRefresh(tester, find.text('Intern workspace'));

    expect(sentTo(adapter, _status), hasLength(2));
    expect(find.text('276'), findsOneWidget);
  });

  // Each part, and the request that only it sends.
  for (final (part, path, search) in [
    ('the standing', 'overview/status/', null),
    ('the rank', 'leaderboard/me/', null),
    ('what is logged', 'timesheets/', '2026-12'),
    ('the month to review', 'monthly-reviews/prefill/', null),
    ('the activity', 'timesheets/', null),
    ('the top interns', 'leaderboard/', null),
  ]) {
    testWidgets('one that fails for $part keeps what is there, and says so', (
      tester,
    ) async {
      final adapter = internAdapter();
      await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
      List<String> shown() => [
        for (final text in tester.widgetList<RichText>(
          find.descendant(
            of: find.byType(MuWorkspacePage),
            matching: find.byType(RichText),
          ),
        ))
          text.text.toPlainText(),
      ];
      final before = shown();

      final route = 'GET $internBase/$path';
      final works = adapter.routes[route]!;
      adapter.routes[route] = (request) =>
          request.uri.queryParameters['search'] == search
          ? internRefusal('Down.', status: 500)
          : works(request);
      await pullToRefresh(tester, find.text('Intern workspace'));

      expect(find.text('Down.'), findsOneWidget);
      expect(shown(), before);
      // The roles are as they were.
      expect(sentTo(adapter, 'GET /api/v1/dashboard/user/info/'), hasLength(1));
      await letToastLeave(tester);
    });
  }

  for (final (who, reply) in [
    (
      'isn’t on the board',
      FakeResponse(400, loadFixture('serializer/intern_rank_none')),
    ),
    ('can’t see it now', internRefusal('Down.', status: 500)),
  ]) {
    testWidgets('someone who $who has a dash for their rank', (tester) async {
      final semantics = tester.ensureSemantics();
      final adapter = internAdapter();
      adapter.routes['GET $internBase/leaderboard/me/'] = (_) => reply;
      await pumpIntern(tester, adapter, '/intern');
      expect(find.bySemanticsLabel('Rank, –'), findsOneWidget);
      expect(find.text('168'), findsOneWidget);
      expect(find.text('Retry'), findsNothing);
      semantics.dispose();
    });
  }

  testWidgets('someone who has completed nothing yet has zeros', (
    tester,
  ) async {
    final adapter = internAdapter();
    answer(adapter, {'total_intern_karma': null, 'completed_tasks': null});
    await pumpIntern(tester, adapter, '/intern');
    expect(find.text('0'), findsNWidgets(2));
  });

  group('the timesheets’ row', () {
    const list = 'GET $internBase/timesheets/';

    /// Noon in India.
    DateTime noon(int year, int month, int day) =>
        DateTime.utc(year, month, day, 6, 30);

    testWidgets('says when today isn’t logged yet', (tester) async {
      await pumpIntern(tester, internAdapter(), '/intern');
      expect(row(tester, 'Timesheets').trailingLabel, 'Log today');
      // There is all day for it.
      expect(pillOf(tester, 'Timesheets'), isNull);
    });

    testWidgets('not on a weekend, when nobody has to', (tester) async {
      await pumpIntern(
        tester,
        internAdapter(),
        '/intern',
        // A Saturday.
        clock: () => noon(2027, 1, 2),
      );
      expect(find.text('Timesheets'), findsOneWidget);
      expect(find.text('Log today'), findsNothing);
    });

    testWidgets('nor the Friday before it, before the day is loaded', (
      tester,
    ) async {
      final adapter = internAdapter();
      var now = noon(2027, 1, 1);
      await pumpIntern(tester, adapter, '/intern', clock: () => now);
      expect(row(tester, 'Timesheets').trailingLabel, 'Log today');

      now = noon(2027, 1, 2);
      final works = adapter.routes[list]!;
      final reply = Completer<void>();
      adapter.holds[list] = reply.future;
      await leaveAndComeBack(tester);
      expect(row(tester, 'Timesheets').trailingLabel, isNull);
      // Nor when it can't be.
      adapter.routes[list] = (_) => internRefusal('Down.', status: 500);
      reply.complete();
      await settleIntern(tester);
      expect(row(tester, 'Timesheets').trailingLabel, isNull);

      // On Monday it is asked for again.
      now = noon(2027, 1, 4);
      adapter.routes[list] = works;
      await leaveAndComeBack(tester);
      expect(row(tester, 'Timesheets').trailingLabel, 'Log today');
    });

    testWidgets('not on leave', (tester) async {
      final adapter = internAdapter();
      adapter.routes['GET $internBase/timesheets/prefill/'] = (_) =>
          FakeResponse(
            200,
            loadFixture('serializer/intern_timesheet_prefill_on_leave'),
          );
      await pumpIntern(tester, adapter, '/intern');
      expect(find.text('Log today'), findsNothing);
    });

    testWidgets('is there without it when that isn’t known', (tester) async {
      final adapter = internAdapter();
      adapter.routes[list] = (_) => internRefusal('Down.', status: 500);
      await pumpIntern(tester, adapter, '/intern');
      expect(find.text('Timesheets'), findsOneWidget);
      expect(find.text('Log today'), findsNothing);
      expect(find.text('168'), findsOneWidget);
    });

    final inactive = FakeResponse(
      200,
      internFixture('intern_status', {'status': 'INACTIVE'}),
    );
    final noTeam = FakeResponse(
      400,
      loadFixture('serializer/intern_status_no_team'),
    );
    for (final (who, status) in [
      ('someone who works', null),
      ('someone who isn’t active', inactive),
      ('someone in no team', noTeam),
    ]) {
      for (final (what, reply) in [
        if (status != null)
          ('and can’t log', internRefusal('Not an active intern.')),
        (
          'while it isn’t known whether they can',
          internRefusal('Down.', status: 500),
        ),
      ]) {
        testWidgets('doesn’t ask $who $what', (tester) async {
          final adapter = internAdapter();
          adapter.routes['GET $internBase/timesheets/prefill/'] = (_) => reply;
          if (status != null) adapter.routes[_status] = (_) => status;
          await pumpIntern(tester, adapter, '/intern');
          expect(row(tester, 'Timesheets').trailingLabel, isNull);
        });
      }
    }

    testWidgets('follows once today is logged elsewhere', (tester) async {
      final adapter = internAdapter();
      await pumpIntern(tester, adapter, '/intern');
      adapter.routes[list] = (_) {
        final month = internFixture('intern_timesheets_december');
        final sheets = (month['response'] as Map<String, dynamic>)['data'];
        return FakeResponse(
          200,
          internPageOf([
            for (final sheet
                in (sheets as List<dynamic>).cast<Map<String, dynamic>>())
              {...sheet, 'entry_date': '2026-12-30'},
          ]),
        );
      };
      await pullToRefresh(tester, find.text('Intern workspace'));
      expect(find.text('Log today'), findsNothing);
    });
  });

  group('what was just done isn’t asked for, though the rest fails:', () {
    const month = 'GET $internBase/monthly-reviews/prefill/';
    const tasks = 'GET $internBase/tasks/mine/';
    late FakeHttpAdapter adapter;

    setUp(() => adapter = internAdapter());

    void saves(String route, String answer, {required List<String> lists}) =>
        savesButLoses(adapter, route, answer, lists: lists);

    Finder field(String label) => find.widgetWithText(MuTextField, label);
    Future<void> tap(WidgetTester tester, String text) async {
      await tester.tap(find.textContaining(text));
      await settleIntern(tester);
    }

    Future<void> press(WidgetTester tester, String button) async {
      await tester.tap(find.widgetWithText(MuButton, button));
      await settleIntern(tester);
    }

    testWidgets('logging today', (tester) async {
      saves(
        'POST $internBase/timesheets/',
        'intern_timesheet_saved',
        lists: ['GET $internBase/timesheets/'],
      );
      await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
      expect(row(tester, 'Timesheets').trailingLabel, 'Log today');
      expect(find.text('Retry'), findsNothing);
      await tap(tester, 'What you did each day');
      await press(tester, 'Log today');
      await tester.enterText(field('Hours worked'), '6');
      await tester.enterText(
        field('What you did'),
        'Reviewed two pull requests and wrote the notes.',
      );
      await press(tester, 'Save timesheet');
      await letToastLeave(tester);
      await goBack(tester);

      expect(find.text('Intern workspace'), findsOneWidget);
      expect(row(tester, 'Timesheets').trailingLabel, isNull);
      // Without that timesheet, the activity would be the one from before.
      expect(rowsOf(tester, 'Recent activity'), isEmpty);
      expect(find.text('Retry'), findsOneWidget);
      // These have nothing to do with it.
      expect(row(tester, 'Tasks').trailingLabel, 'Sent back');
      expect(row(tester, 'Monthly review').trailingLabel, 'Due Sat 2 Jan');
    });

    testWidgets('sending the review', (tester) async {
      saves(
        'POST $internBase/monthly-reviews/',
        'intern_review_sent',
        lists: [month],
      );
      await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
      await tap(tester, 'Look back at your month');
      await press(tester, 'Write your review');
      await tester.enterText(field('What you learned'), 'Testing.');
      await press(tester, 'Send review');
      await letToastLeave(tester);
      await goBack(tester);

      expect(find.text('Intern workspace'), findsOneWidget);
      expect(row(tester, 'Monthly review').trailingLabel, isNull);
      expect(row(tester, 'Timesheets').trailingLabel, 'Log today');
    });

    testWidgets('sending the review on a page that was put on top', (
      tester,
    ) async {
      saves(
        'POST $internBase/monthly-reviews/',
        'intern_review_sent',
        lists: [month],
      );
      final router = await pumpIntern(
        tester,
        adapter,
        '/intern',
        size: internHomeSize,
      );
      // As a notification does it.
      unawaited(router.push<void>('/intern/monthly-review'));
      await settleIntern(tester);
      await press(tester, 'Write your review');
      await tester.enterText(field('What you learned'), 'Testing.');
      await press(tester, 'Send review');
      await letToastLeave(tester);
      await goBack(tester);

      expect(find.text('Intern workspace'), findsOneWidget);
      expect(row(tester, 'Monthly review').trailingLabel, isNull);
    });

    testWidgets('marking a task as on hold', (tester) async {
      serveInternTask(adapter, 'task-search');
      saves(
        'PATCH $internBase/tasks/task-search/',
        'intern_task_saved',
        lists: [tasks],
      );
      await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
      await tap(tester, 'What’s assigned to you');
      await tap(tester, 'Search results page');
      await tester.tap(find.widgetWithText(MuFilterChip, 'On hold'));
      await settleIntern(tester);
      await goBack(tester);
      await goBack(tester);

      expect(find.text('Intern workspace'), findsOneWidget);
      // The list took its new state over from its page. Another one is late.
      expect(row(tester, 'Tasks').trailingLabel, 'Overdue');
    });

    testWidgets('submitting a task again', (tester) async {
      serveInternTask(adapter, 'task-search');
      saves(
        'PATCH $internBase/tasks/task-search/',
        'intern_task_saved',
        lists: [tasks],
      );
      await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
      await tap(tester, 'What’s assigned to you');
      await tap(tester, 'Search results page');
      await press(tester, 'Submit task');
      await press(tester, 'Submit task');
      await letToastLeave(tester);
      await goBack(tester);
      await goBack(tester);

      expect(find.text('Intern workspace'), findsOneWidget);
      expect(row(tester, 'Tasks').trailingLabel, isNull);
      expect(rowsOf(tester, 'Recent activity'), isEmpty);
    });

    testWidgets('changing a review from the activity', (tester) async {
      final rejected = internReviewJson('intern_review_pending', {
        'status': 'REJECTED',
      });
      adapter
        ..routes[month] = ((_) => FakeResponse(
          200,
          loadFixture('serializer/intern_review_month_rejected'),
        ))
        ..routes['GET $internBase/monthly-reviews/'] = ((_) =>
            FakeResponse(200, internPageOf([rejected])))
        ..routes['GET $internBase/monthly-reviews/review-dec/'] = (_) =>
            FakeResponse(200, internEnvelope(rejected));
      saves(
        'POST $internBase/monthly-reviews/',
        'intern_review_sent_again',
        lists: [month],
      );
      await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
      expect(row(tester, 'Monthly review').trailingLabel, 'Send again');
      await tap(tester, 'Review of December 2026');
      await press(tester, 'Change and send again');
      await tester.enterText(field('What you learned'), 'Testing on phones.');
      await press(tester, 'Send again');
      await letToastLeave(tester);
      await goBack(tester);

      expect(find.text('Intern workspace'), findsOneWidget);
      expect(row(tester, 'Monthly review').trailingLabel, isNull);
      expect(
        rowsOf(tester, 'Recent activity').first,
        'Review of December 2026',
      );
    });

    testWidgets('and the activity isn’t the one from before', (tester) async {
      const reviews = 'GET $internBase/monthly-reviews/';
      final waiting = internReviewJson('intern_review_pending');
      adapter
        ..routes[month] = ((_) => FakeResponse(
          200,
          loadFixture('serializer/intern_review_month_pending'),
        ))
        ..routes[reviews] = ((_) => FakeResponse(200, internPageOf([waiting])))
        ..routes['GET $internBase/monthly-reviews/review-dec/'] = (_) =>
            FakeResponse(200, internEnvelope(waiting));
      saves(
        'PATCH $internBase/monthly-reviews/review-dec/',
        'intern_review_changed',
        lists: [reviews],
      );
      await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
      expect(rowsOf(tester, 'Recent activity'), hasLength(5));
      await tap(tester, 'Review of December 2026');
      await press(tester, 'Change your review');
      await tester.enterText(field('What you learned'), 'Testing on phones.');
      await press(tester, 'Save changes');
      await letToastLeave(tester);
      await goBack(tester);

      expect(rowsOf(tester, 'Recent activity'), isEmpty);
      expect(find.text('Retry'), findsOneWidget);
    });
  });

  testWidgets('a refresh that fails on another page leaves it as it was', (
    tester,
  ) async {
    final adapter = internAdapter();
    await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
    for (final (caption, pulled, status) in [
      ('What you did each day', MuMonthCalendar, 'Log today'),
      ('What’s assigned to you', CustomScrollView, 'Sent back'),
      ('Look back at your month', CustomScrollView, 'Due Sat 2 Jan'),
    ]) {
      final works = {...adapter.routes};
      await tester.tap(find.text(caption));
      await settleIntern(tester);
      adapter.routes.updateAll(
        (route, reply) => route.contains(internBase)
            ? (_) => internRefusal('Down.', status: 500)
            : reply,
      );
      await pullToRefresh(tester, find.byType(pulled).last);
      expect(find.text('Down.'), findsOneWidget);
      await letToastLeave(tester);
      await goBack(tester);
      adapter.routes.addAll(works);

      expect(find.text(status), findsOneWidget);
      expect(find.text('Retry'), findsNothing);
      expect(rowsOf(tester, 'Recent activity'), hasLength(5));
    }
  });

  group('the tasks’ row', () {
    const list = 'GET $internBase/tasks/mine/';

    void answerTasks(
      FakeHttpAdapter adapter,
      List<Map<String, dynamic>> tasks,
    ) => adapter.routes[list] = (_) => FakeResponse(200, internPageOf(tasks));

    testWidgets('says that one was sent back, and leads there', (tester) async {
      await pumpIntern(tester, internAdapter(), '/intern');
      expect(pillOf(tester, 'Tasks')?.label, 'Sent back');

      await tester.tap(find.text('What’s assigned to you'));
      await settleIntern(tester);
      expect(row(tester, 'Search results page').time, contains('Sent back'));
    });

    testWidgets('goes by the day it is in India', (tester) async {
      var now = internTestNow;
      final adapter = internAdapter();
      answerTasks(adapter, [
        internTaskJson('task-icons', {'deadline': '2027-01-01'}),
      ]);
      await pumpIntern(tester, adapter, '/intern', clock: () => now);
      expect(pillOf(tester, 'Tasks'), isNull);

      // Half past midnight there each time, and the day before in London.
      now = DateTime.utc(2026, 12, 31, 19);
      await pullToRefresh(tester, find.text('Intern workspace'));
      expect(pillOf(tester, 'Tasks')?.label, 'Due today');

      now = DateTime.utc(2027, 1, 1, 19);
      await pullToRefresh(tester, find.text('Intern workspace'));
      final tasks = row(tester, 'Tasks');
      // Too long to stand beside the title on this screen.
      expect(tasks.time, 'What’s assigned to you · Was due yesterday');
      expect(pillOf(tester, 'Tasks'), isNull);
      expect((tasks.leading as MuFeedIcon).tone, MuFeedTone.pending);
    });

    testWidgets('says of a late one what the list says, whichever it is', (
      tester,
    ) async {
      final adapter = internAdapter();
      answerTasks(adapter, [
        internTaskJson('task-icons', {'deadline': '2027-01-05'}),
        // The intern goes on with it, so the backend doesn't call it overdue.
        internTaskJson('task-checklist', {'deadline': '2026-12-29'}),
      ]);
      await pumpIntern(tester, adapter, '/intern');
      await tester.tap(find.textContaining('Was due yesterday'));
      await settleIntern(tester);
      expect(
        row(tester, 'Onboarding checklist').time,
        'In progress · Was due yesterday',
      );
    });

    testWidgets('says nothing when the next move isn’t theirs', (tester) async {
      final adapter = internAdapter();
      answerTasks(adapter, [
        for (final id in ['footer', 'dark', 'empty', 'card', 'otp'])
          internTaskJson('task-$id'),
      ]);
      await pumpIntern(tester, adapter, '/intern');
      expect(find.text('Tasks'), findsOneWidget);
      expect(pillOf(tester, 'Tasks'), isNull);
    });

    testWidgets('says nothing after the internship', (tester) async {
      final adapter = internAdapter();
      answer(adapter, {'status': 'INACTIVE'});
      await pumpIntern(tester, adapter, '/intern');
      expect(find.text('Tasks'), findsOneWidget);
      expect(pillOf(tester, 'Tasks'), isNull);
    });

    testWidgets('is there without it when that isn’t known', (tester) async {
      final adapter = internAdapter();
      adapter.routes[list] = (_) => internRefusal('Down.', status: 500);
      await pumpIntern(tester, adapter, '/intern');
      expect(find.text('Tasks'), findsOneWidget);
      expect(pillOf(tester, 'Tasks'), isNull);
    });
  });

  group('the monthly review’s row', () {
    const month = 'GET $internBase/monthly-reviews/prefill/';

    MuPill? due(WidgetTester tester) => pillOf(tester, 'Monthly review');

    void answerMonth(FakeHttpAdapter adapter, String name) =>
        adapter.routes[month] = (_) =>
            FakeResponse(200, loadFixture('serializer/$name'));

    testWidgets('says until when it can be sent, and leads there', (
      tester,
    ) async {
      await pumpIntern(tester, internAdapter(), '/intern');
      expect(find.text('Monthly review'), findsOneWidget);
      expect(due(tester)?.label, 'Due Sat 2 Jan');

      await tester.tap(find.text('Look back at your month'));
      await settleIntern(tester);
      expect(find.text('YOUR REVIEWS'), findsOneWidget);
    });

    testWidgets('says so more clearly on the last day in India', (
      tester,
    ) async {
      await pumpIntern(
        tester,
        internAdapter(),
        '/intern',
        // Half past midnight there, on the 2nd; still the 1st in London.
        clock: () => DateTime.utc(2027, 1, 1, 19),
      );
      expect(due(tester)?.label, 'Due today');
    });

    testWidgets('says nothing once that is over, also offline', (tester) async {
      var now = internTestNow;
      final adapter = internAdapter();
      await pumpIntern(tester, adapter, '/intern', clock: () => now);
      expect(due(tester)?.label, 'Due Sat 2 Jan');

      // On the 3rd, with what was loaded on 30 December.
      now = DateTime.utc(2027, 1, 3, 5);
      adapter.routes.updateAll(
        (route, reply) => route.contains(internBase)
            ? (_) => const FakeResponse(-1, null)
            : reply,
      );
      await leaveAndComeBack(tester);
      expect(row(tester, 'Monthly review').time, 'Look back at your month');
      expect(due(tester), isNull);
    });

    testWidgets('says when the Lead wants another one', (tester) async {
      final adapter = internAdapter();
      answerMonth(adapter, 'intern_review_month_rejected');
      await pumpIntern(tester, adapter, '/intern');
      expect(due(tester)?.label, 'Send again');
    });

    for (final (state, fixture) in [
      ('it waits for the Lead', 'intern_review_month_pending'),
      ('the month isn’t over', 'intern_review_month_closed'),
    ]) {
      testWidgets('says nothing while $state', (tester) async {
        final adapter = internAdapter();
        answerMonth(adapter, fixture);
        await pumpIntern(tester, adapter, '/intern');
        expect(find.text('Monthly review'), findsOneWidget);
        expect(due(tester), isNull);
      });
    }

    testWidgets('says nothing after the internship', (tester) async {
      final adapter = internAdapter();
      answer(adapter, {'status': 'INACTIVE'});
      await pumpIntern(tester, adapter, '/intern');
      expect(find.text('Monthly review'), findsOneWidget);
      expect(due(tester), isNull);
    });

    testWidgets('is there without it when that isn’t known', (tester) async {
      final adapter = internAdapter();
      adapter.routes[month] = (_) => internRefusal('Down.', status: 500);
      await pumpIntern(tester, adapter, '/intern');
      expect(find.text('Monthly review'), findsOneWidget);
      expect(due(tester), isNull);
      expect(find.text('Retry'), findsNothing);
    });

    testWidgets('follows once it was sent elsewhere', (tester) async {
      final adapter = internAdapter();
      await pumpIntern(tester, adapter, '/intern');
      answerMonth(adapter, 'intern_review_month_pending');
      await pullToRefresh(tester, find.text('Intern workspace'));
      expect(due(tester), isNull);
    });
  });

  group('the latest activity', () {
    const part = 'Recent activity';
    const sheets = 'GET $internBase/timesheets/';
    const reviews = 'GET $internBase/monthly-reviews/';
    const tasks = 'GET $internBase/tasks/mine/';

    testWidgets('has the five newest, and leads to all of it', (tester) async {
      await pumpIntern(
        tester,
        internAdapter(),
        '/intern',
        size: internHomeSize,
      );
      expect(rowsOf(tester, part), [
        'Timesheet',
        'Community survey',
        'Fix the footer links',
        'Dark mode audit',
        'Timesheet',
      ]);
      expect(
        [
          for (final row in tester.widgetList<MuFeedRow>(
            inPart(part, MuFeedRow),
          ))
            row.divider,
        ],
        [true, true, true, true, false],
      );

      await tester.tap(find.text('All activity'));
      await settleIntern(tester);
      expect(find.widgetWithText(MuFilterChip, 'Reviews'), findsOneWidget);
      expect(find.text('Review of November 2026'), findsOneWidget);
    });

    testWidgets('opens each, and follows when that is something else now', (
      tester,
    ) async {
      final adapter = internAdapter();
      void answerTasks(Map<String, dynamic> dark) =>
          adapter.routes[tasks] = (_) => FakeResponse(
            200,
            internPageOf([dark, internTaskJson('task-footer')]),
          );
      answerTasks(internTaskJson('task-dark'));
      await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
      expect(rowsOf(tester, part), contains('Dark mode audit'));
      expect(pillOf(tester, 'Tasks'), isNull);

      // The Lead has sent it back since.
      const sentBack = {'status': 'IN_PROGRESS'};
      serveInternTask(adapter, 'task-dark', sentBack);
      answerTasks(internTaskJson('task-dark', sentBack));
      await tester.tap(find.textContaining('Dark mode audit'));
      await settleIntern(tester);
      expect(find.widgetWithText(MuButton, 'Submit task'), findsOneWidget);

      await goBack(tester);
      expect(rowsOf(tester, part), isNot(contains('Dark mode audit')));
      expect(rowsOf(tester, part), hasLength(5));
      expect(pillOf(tester, 'Tasks')?.label, 'Sent back');
    });

    testWidgets('is there, though older pages could still have some', (
      tester,
    ) async {
      final adapter = internAdapter();
      adapter.routes[tasks] = (_) => FakeResponse(
        200,
        internPageOf([internTaskJson('task-icons')], hasNext: true, count: 21),
      );
      await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
      expect(rowsOf(tester, part), [
        for (var i = 0; i < 3; i++) 'Timesheet',
        'Review of November 2026',
        'Timesheet',
      ]);
      expect(sentTo(adapter, tasks), hasLength(1));
    });

    testWidgets('says what will be here when there is none', (tester) async {
      final adapter = internAdapter();
      for (final list in [sheets, reviews, tasks]) {
        adapter.routes[list] = (_) => FakeResponse(200, internPageOf(const []));
      }
      await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
      expect(
        find.text('What you log, send and submit shows up here.'),
        findsOneWidget,
      );
      expect(find.text('All activity'), findsOneWidget);
    });
  });

  group('the top interns', () {
    const part = 'Top interns';
    const board = 'GET $internBase/leaderboard/';

    List<MuRankRow> rows(WidgetTester tester) =>
        tester.widgetList<MuRankRow>(inPart(part, MuRankRow)).toList();

    testWidgets('are the first three, and lead to the board', (tester) async {
      await pumpIntern(
        tester,
        internAdapter(),
        '/intern',
        size: internHomeSize,
      );
      expect(
        [
          for (final row in rows(tester))
            (row.rank, row.entry.name, row.entry.subtitle, row.isMe),
        ],
        [
          (1, 'Meera Nair', 'Pixel Pioneers', false),
          (2, 'Arjun Menon', 'Pixel Pioneers', true),
          (3, 'Diya Joseph', 'Pixel Pioneers', false),
        ],
      );
      expect({for (final row in rows(tester)) row.maxKarma}, {300});

      await tester.tap(find.text('Full board'));
      await settleIntern(tester);
      expect(find.text('You’re #2 with 168 karma.'), findsOneWidget);
    });

    testWidgets('and the intern, who is further down', (tester) async {
      final adapter = internAdapter();
      final all = internFixture('intern_leaderboard')['response'];
      final people = (all as Map<String, dynamic>)['data'] as List<dynamic>;
      adapter
        ..routes[board] = ((_) => FakeResponse(
          200,
          internPageOf([
            for (final each in people.cast<Map<String, dynamic>>())
              if (each['muid'] != 'arjun@mulearn') each,
          ]),
        ))
        ..routes['GET $internBase/leaderboard/me/'] = (_) => FakeResponse(
          200,
          internFixture('intern_rank', {'rank': 14, 'karma': 20}),
        );
      await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
      expect(
        [for (final row in rows(tester)) (row.rank, row.isMe)],
        [(1, false), (3, false), (4, false), (14, true)],
      );
    });

    testWidgets('open their profile', (tester) async {
      await pumpIntern(
        tester,
        internAdapter(),
        '/intern',
        size: internHomeSize,
      );
      await tester.tap(find.textContaining('Diya Joseph'));
      await settleIntern(tester);
      expect(find.text('profile of diya@mulearn'), findsOneWidget);
    });

    testWidgets('an empty board says so', (tester) async {
      final adapter = internAdapter();
      adapter.routes[board] = (_) => FakeResponse(200, internPageOf(const []));
      adapter.routes['GET $internBase/leaderboard/me/'] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_rank_none'));
      await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
      expect(find.text('No one is on the board yet.'), findsOneWidget);
      expect(rows(tester), isEmpty);
    });
  });

  testWidgets('a pull asks once more for each list', (tester) async {
    final adapter = internAdapter();
    // On a taller screen the pull would be too short.
    await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
    List<String> asked() => [
      for (final request in adapter.requests)
        if (request.uri.path.startsWith(internBase)) '${request.uri}',
    ]..sort();
    final once = asked();
    expect(once.toSet(), hasLength(once.length));

    await pullToRefresh(tester, find.text('Intern workspace'));
    expect(asked(), [
      for (final each in once) ...[each, each],
    ]);
  });

  for (final fails in ['timesheets', 'monthly-reviews']) {
    testWidgets('a pull lasts until the slowest list is there, also when '
        '$fails fail', (tester) async {
      final adapter = internAdapter();
      await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
      final reply = Completer<void>();
      adapter.holds['GET $internBase/timesheets/'] = reply.future;
      final route = 'GET $internBase/$fails/';
      final works = adapter.routes[route]!;
      // Only for the activity.
      adapter.routes[route] = (request) =>
          request.uri.queryParameters['search'] == null
          ? internRefusal('Down.', status: 500)
          : works(request);
      await pullToRefresh(tester, find.text('Intern workspace'));
      // Only the timesheets aren't there yet.
      expect(find.byType(RefreshProgressIndicator), findsOneWidget);
      expect(find.byIcon(LucideIcons.alertTriangle), findsNothing);

      reply.complete();
      await settleIntern(tester);
      expect(find.byType(RefreshProgressIndicator), findsNothing);
      expect(find.byIcon(LucideIcons.alertTriangle), findsOneWidget);
      expect(rowsOf(tester, 'Recent activity'), hasLength(5));
      await letToastLeave(tester);
    });
  }

  testWidgets('a Retry anywhere loads all that is missing', (tester) async {
    final adapter = internAdapter();
    final works = {...adapter.routes};
    adapter.routes.updateAll(
      (route, reply) => route.contains(internBase)
          ? (_) => internRefusal('Down.', status: 500)
          : reply,
    );
    await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
    // The standing, the activity and the top interns.
    expect(find.text('Down.'), findsNWidgets(3));
    expect(find.text('Leave'), findsOneWidget);

    final reply = Completer<void>();
    adapter.routes.addAll(works);
    for (final route in works.keys) {
      if (route.contains(internBase)) adapter.holds[route] = reply.future;
    }
    await tester.tap(find.text('Retry').last);
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.text('Retry'), findsNothing);
    expect(find.byType(MuDotsLoader), findsNWidgets(3));

    reply.complete();
    await settleIntern(tester);
    expect(find.byType(MuDotsLoader), findsNothing);
    expect(find.text('Down.'), findsNothing);
    expect(find.text('Active'), findsOneWidget);
    expect(rowsOf(tester, 'Recent activity'), hasLength(5));
    expect(inPart('Top interns', MuRankRow), findsNWidgets(3));
    expect(pillOf(tester, 'Tasks')?.label, 'Sent back');
  });

  testWidgets('the playbook opens in the browser', (tester) async {
    final opened = <Uri>[];
    await pumpIntern(
      tester,
      internAdapter(),
      '/intern',
      opened: opened,
      size: internHomeSize,
    );

    await tester.tap(find.text('Playbook'));
    await tester.pump();
    expect(opened, [Uri.parse('https://mulearn.org/r/internplaybook')]);
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    final adapter = internAdapter();
    answer(adapter, {
      'status': 'AT_RISK',
      'team': {
        'id': 't',
        'name': 'The Very Long Named Team Of Backend Builders And Friends',
        'code': 'LONG',
      },
      'total_intern_karma': 1234567,
    });
    await pumpIntern(
      tester,
      adapter,
      '/intern',
      size: const Size(360, 7000),
      textScale: 2,
    );

    expect(tester.takeException(), isNull);
    expect(find.text('At risk'), findsOneWidget);
    expect(find.text('Playbook'), findsOneWidget);
    expect(find.textContaining('Diya Joseph'), findsOneWidget);
  });

  group('who gets in', () {
    /// The backend refuses all of the workspace to someone without the role.
    void refuse(FakeHttpAdapter adapter) {
      final refusal = loadFixture('serializer/intern_no_role');
      adapter.routes.updateAll(
        (route, reply) => route.contains(internBase)
            ? (_) => FakeResponse(403, refusal)
            : reply,
      );
    }

    Iterable<String> internCalls(FakeHttpAdapter adapter) => adapter.requests
        .map((r) => r.uri.path)
        .where((path) => path.startsWith(internBase));

    testWidgets('an unverified Intern waits, and nothing is asked', (
      tester,
    ) async {
      final adapter = internAdapter(verified: false);
      await pumpIntern(tester, adapter, '/intern');

      expect(find.text('Intern account pending verification'), findsOneWidget);
      expect(find.text('Timesheets'), findsNothing);
      expect(internCalls(adapter), isEmpty);
    });

    testWidgets('someone without the role is told so, and nothing is asked', (
      tester,
    ) async {
      final adapter = internAdapter();
      final info = loadFixture('serializer/user_info_intern');
      adapter.routes['GET /api/v1/dashboard/user/info/'] = (_) =>
          FakeResponse(200, {
            ...info,
            'response': {
              ...info['response'] as Map<String, dynamic>,
              'roles': ['Student', 'Intern Lead', 'Admins'],
            },
          });
      await pumpIntern(tester, adapter, '/intern');

      expect(find.text('Not available'), findsOneWidget);
      expect(internCalls(adapter), isEmpty);

      await tester.tap(find.text('Back'));
      await settleIntern(tester);
      expect(find.text('app home'), findsOneWidget);
    });

    /// The role is taken away: every request is refused, and the account no
    /// longer has it.
    void takeRole(FakeHttpAdapter adapter) {
      final info = internFixture('user_info_intern', {
        'roles': ['Student'],
      });
      adapter.routes['GET /api/v1/dashboard/user/info/'] = (_) =>
          FakeResponse(200, info);
      refuse(adapter);
    }

    FakeHttpAdapter withPages() {
      final adapter = internAdapter();
      serveInternTask(adapter, 'task-otp');
      serveInternLeave(adapter, 'leave-trip');
      adapter
        ..routes['GET $internBase/timesheets/sheet/'] = ((_) =>
            FakeResponse(200, loadFixture('serializer/intern_timesheet')))
        ..routes['GET $internBase/monthly-reviews/review-nov/'] = (_) =>
            FakeResponse(200, loadFixture('serializer/intern_review'));
      return adapter;
    }

    for (final page in [
      '/intern',
      '/intern/tasks',
      '/intern/tasks/task-otp',
      '/intern/timesheets',
      '/intern/timesheets/sheet',
      '/intern/leave',
      '/intern/leave/leave-trip',
      '/intern/monthly-review',
      '/intern/monthly-review/review-nov',
      '/intern/team',
      '/intern/activity',
      '/intern/karma',
      '/intern/leaderboard',
    ]) {
      testWidgets('$page closes on a pull when the role is gone', (
        tester,
      ) async {
        final adapter = withPages();
        await pumpIntern(tester, adapter, page);
        expect(find.text('Not available'), findsNothing);

        takeRole(adapter);
        await pullToRefresh(tester, find.byType(RefreshIndicator));
        expect(find.text('Not available'), findsOneWidget);
        await letToastLeave(tester);
      });

      testWidgets('$page closes on a Retry when the role is gone', (
        tester,
      ) async {
        final adapter = withPages();
        refuse(adapter);
        await pumpIntern(tester, adapter, page);
        // Each part of the home says so itself.
        expect(
          find.text('You do not have the required role to access this page.'),
          page == '/intern' ? findsWidgets : findsOneWidget,
        );

        takeRole(adapter);
        await tester.tap(find.text('Retry').first);
        await settleIntern(tester);
        expect(find.text('Not available'), findsOneWidget);
      });
    }
  });
}
