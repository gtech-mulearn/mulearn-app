import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/hub_group.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_status_pill.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _status = 'GET $internBase/overview/status/';

/// Tall enough for all of the home, also with large text.
const _tall = Size(360, 4800);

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
    expect(find.bySemanticsLabel('Tasks completed, 6'), findsOneWidget);
    expect(find.textContaining('isn’t active'), findsNothing);
    semantics.dispose();
  });

  for (final (wire, label, tone, meaning) in [
    (
      'AT_RISK',
      'At risk',
      MuPillTone.warning,
      'Your Lead has flagged you as at risk.',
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

  testWidgets('pull-to-refresh loads it again', (tester) async {
    final adapter = internAdapter();
    await pumpIntern(tester, adapter, '/intern');
    expect(sentTo(adapter, _status), hasLength(1));

    answer(adapter, {'total_intern_karma': 276});
    await pullToRefresh(tester, find.text('Intern workspace'));

    expect(sentTo(adapter, _status), hasLength(2));
    expect(find.text('276'), findsOneWidget);
  });

  testWidgets('one that fails keeps what is there, and says so', (
    tester,
  ) async {
    final adapter = internAdapter();
    await pumpIntern(tester, adapter, '/intern');
    adapter.routes[_status] = (_) => internRefusal('Down.', status: 500);
    await pullToRefresh(tester, find.text('Intern workspace'));

    expect(find.text('Down.'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('168'), findsOneWidget);
    expect(find.text('Retry'), findsNothing);
    // The roles are as they were.
    expect(sentTo(adapter, 'GET /api/v1/dashboard/user/info/'), hasLength(1));
    await letToastLeave(tester);
  });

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
      expect(find.text('Timesheets'), findsOneWidget);
      expect(find.text('Log today'), findsOneWidget);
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
      expect(find.text('Retry'), findsNothing);
      expect(find.text('168'), findsOneWidget);
    });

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

  testWidgets('what was just done isn’t asked for, though the rest fails', (
    tester,
  ) async {
    const month = 'GET $internBase/monthly-reviews/prefill/';
    const sheets = 'GET $internBase/timesheets/';
    final adapter = internAdapter();
    final down = internRefusal('Down.', status: 500);
    adapter
      ..routes['POST $internBase/timesheets/'] = ((_) {
        adapter.routes[sheets] = (_) => down;
        return FakeResponse(
          200,
          loadFixture('serializer/intern_timesheet_saved'),
        );
      })
      ..routes['POST $internBase/monthly-reviews/'] = (_) {
        adapter.routes[month] = (_) => down;
        return FakeResponse(200, loadFixture('serializer/intern_review_sent'));
      };
    Finder field(String label) => find.widgetWithText(MuTextField, label);
    Future<void> tap(WidgetTester tester, String text) async {
      await tester.tap(find.text(text));
      await settleIntern(tester);
    }

    await pumpIntern(tester, adapter, '/intern', size: _tall);
    expect(find.text('Log today'), findsOneWidget);
    await tap(tester, 'Timesheets');
    await tap(tester, 'Log today');
    await tester.enterText(field('Hours worked'), '6');
    await tester.enterText(
      field('What you did'),
      'Reviewed two pull requests and wrote the notes.',
    );
    await tap(tester, 'Save timesheet');
    await letToastLeave(tester);
    await goBack(tester);
    expect(find.text('Intern workspace'), findsOneWidget);
    expect(find.text('Log today'), findsNothing);
    // This has nothing to do with it.
    expect(find.text('Due Sat 2 Jan'), findsOneWidget);

    await tap(tester, 'Monthly review');
    await tap(tester, 'Write your review');
    await tester.enterText(field('What you learned'), 'Testing.');
    await tap(tester, 'Send review');
    await letToastLeave(tester);
    await goBack(tester);
    expect(find.text('Intern workspace'), findsOneWidget);
    expect(find.text('Due Sat 2 Jan'), findsNothing);
  });

  group('the monthly review’s row', () {
    const month = 'GET $internBase/monthly-reviews/prefill/';

    /// What the row says is due, in the look of what needs doing.
    MuPill? due(WidgetTester tester) => tester
        .widgetList<MuPill>(
          find.descendant(
            of: find.byType(HubGroup),
            matching: find.byType(MuPill),
          ),
        )
        .singleOrNull;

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

  testWidgets('the playbook opens in the browser', (tester) async {
    final opened = <Uri>[];
    await pumpIntern(
      tester,
      internAdapter(),
      '/intern',
      opened: opened,
      size: _tall,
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
    await pumpIntern(tester, adapter, '/intern', size: _tall, textScale: 2);

    expect(tester.takeException(), isNull);
    expect(find.text('At risk'), findsOneWidget);
    expect(find.text('Playbook'), findsOneWidget);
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
        expect(
          find.text('You do not have the required role to access this page.'),
          findsOneWidget,
        );

        takeRole(adapter);
        await tester.tap(find.text('Retry'));
        await settleIntern(tester);
        expect(find.text('Not available'), findsOneWidget);
      });
    }
  });
}
