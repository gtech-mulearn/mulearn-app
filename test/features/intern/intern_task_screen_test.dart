import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/lead_remark_card.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _status = 'GET $internBase/overview/status/';

void main() {
  late FakeHttpAdapter adapter;

  setUp(() => adapter = internAdapter());

  String detail(String id) => 'GET $internBase/tasks/$id/detail/';
  String change(String id) => 'PATCH $internBase/tasks/$id/';

  /// Opens the page of the recorded task [id], [changes] applied.
  Future<void> pump(
    WidgetTester tester,
    String id, {
    Map<String, dynamic> changes = const {},
    List<Uri>? opened,
    Size size = const Size(360, 1600),
    double textScale = 1,
  }) async {
    serveInternTask(adapter, id, changes);
    await pumpIntern(
      tester,
      adapter,
      '/intern/tasks/$id',
      opened: opened,
      size: size,
      textScale: textScale,
    );
  }

  Finder pill(String text) => find.widgetWithText(MuPill, text);

  bool marked(WidgetTester tester, String chip) => tester
      .widget<MuFilterChip>(find.widgetWithText(MuFilterChip, chip))
      .selected;

  /// The value next to the label [label], under [section].
  Finder fact(String label, String value) => find.byWidgetPredicate(
    (widget) =>
        widget is MuFact && widget.label == label && widget.value == value,
  );

  group('shows', () {
    testWidgets('all about a task that is through', (tester) async {
      await pump(tester, 'task-otp');

      expect(find.text('Login page with OTP'), findsOneWidget);
      expect(find.text('#intern-pix-otp'), findsOneWidget);
      expect(pill('Appraised'), findsOneWidget);
      expect(pill('+108 karma'), findsOneWidget);
      expect(
        find.textContaining('Phone number, then the code'),
        findsOneWidget,
      );
      expect(find.text('Done looks like'.toUpperCase()), findsOneWidget);
      expect(
        find.textContaining('A wrong code shows an error.'),
        findsOneWidget,
      );

      expect(find.text('Link to your work'), findsOneWidget);
      expect(
        find.text('https://github.com/pixel-pioneers/web/pull/12'),
        findsOneWidget,
      );
      expect(
        fact('Reason for the delay', 'Power cut at home on the 8th.'),
        findsOneWidget,
      );

      expect(fact('Karma', '108'), findsOneWidget);
      expect(fact('Rating', 'Excellent'), findsOneWidget);
      // The Appraiser set another complexity than the Lead.
      expect(fact('Complexity', 'Medium'), findsOneWidget);
      expect(fact('Complexity', 'High'), findsOneWidget);
      expect(fact('Late', '1 day, 10% taken off'), findsOneWidget);
      expect(
        fact(
          'Why it was changed',
          'Most of it was reused from the sign-up page.',
        ),
        findsOneWidget,
      );

      expect(fact('Deadline', 'Tue 8 Dec'), findsOneWidget);
      expect(fact('Category', 'Development'), findsOneWidget);
      expect(fact('Team', 'Pixel Pioneers'), findsOneWidget);
      expect(fact('Assigned by', 'Meera Nair'), findsOneWidget);
      expect(fact('Assigned', '2 Dec 2026'), findsOneWidget);

      // Verified: nothing can be changed any more.
      expect(find.byType(MuFilterChip), findsNothing);
      expect(find.byType(MuButton), findsNothing);
    });

    testWidgets('on which day it was handed in, in India like the deadline', (
      tester,
    ) async {
      // At half past one at night there; in London it is the day before.
      await pump(
        tester,
        'task-otp',
        changes: {
          'created_at': '2026-12-01T20:00:00Z',
          'submitted_at': '2026-12-08T20:00:00Z',
          'appraisal': {
            ...internTaskJson('task-otp')['appraisal'] as Map<String, dynamic>,
            'appraised_at': '2026-12-10T20:00:00Z',
          },
        },
      );
      expect(fact('Assigned', '2 Dec 2026'), findsOneWidget);
      expect(fact('Deadline', 'Tue 8 Dec'), findsOneWidget);
      expect(fact('Submitted', '9 Dec 2026, 1 day late'), findsOneWidget);
      expect(fact('Appraised', '11 Dec 2026'), findsOneWidget);
    });

    testWidgets('nothing of late about one that was in time', (tester) async {
      await pump(tester, 'task-staging');
      expect(find.text('APPRAISAL'), findsOneWidget);
      expect(
        find.textContaining(RegExp('late', caseSensitive: false)),
        findsNothing,
      );
    });

    testWidgets('an old task that has only a link, or only a remark', (
      tester,
    ) async {
      await pump(tester, 'task-survey');
      expect(find.text('SUBMISSION'), findsOneWidget);
      expect(
        find.text('https://github.com/pixel-pioneers/web/pull/3'),
        findsOneWidget,
      );
      expect(find.text('Submitted'), findsNothing);
      await tester.pumpWidget(const SizedBox());

      await pump(
        tester,
        'task-survey',
        changes: {'output_link': null, 'remark': 'Thanks for helping out.'},
      );
      expect(find.text('SUBMISSION'), findsOneWidget);
      expect(find.text('Link to your work'), findsNothing);
      expect(fact('Note', 'Thanks for helping out.'), findsOneWidget);
    });

    for (final (status, says) in [
      ('ACCEPTED', 'Accepted, no karma taken off'),
      ('NOT_ACCEPTED', 'Not accepted, karma is reduced'),
    ]) {
      testWidgets('what was decided about a delay ($status), until the task is '
          'appraised', (tester) async {
        final decided = {'late_reason_status': status};
        await pump(
          tester,
          'task-otp',
          changes: {...decided, 'appraisal': null},
        );
        expect(fact('Decision', says), findsOneWidget);
        await tester.pumpWidget(const SizedBox());

        // Whoever appraised it decided for good, perhaps otherwise.
        await pump(tester, 'task-otp', changes: decided);
        expect(find.text('Decision'), findsNothing);
        expect(fact('Late', '1 day, 10% taken off'), findsOneWidget);
      });
    }

    testWidgets('a delay that cost nothing', (tester) async {
      await pump(
        tester,
        'task-otp',
        changes: {
          'appraisal': {
            ...internTaskJson('task-otp')['appraisal'] as Map<String, dynamic>,
            'late_cut': 0,
          },
        },
      );
      expect(fact('Late', '1 day, nothing taken off'), findsOneWidget);
    });

    testWidgets('no decision about a delay that isn’t one any more', (
      tester,
    ) async {
      // A leave approved later covers the days: the backend counts none.
      await pump(tester, 'task-otp', changes: {'days_late': 0});
      expect(find.text('Decision'), findsNothing);
      expect(
        tester
            .widgetList<MuFact>(find.byType(MuFact))
            .singleWhere((fact) => fact.label == 'Submitted')
            .value,
        isNot(contains('late')),
      );
    });

    testWidgets('what the Lead wants changed, first', (tester) async {
      await pump(tester, 'task-search');

      expect(pill('Sent back'), findsOneWidget);
      expect(find.text('Note'), findsOneWidget);
      final remark = find.text('Handle a search that finds nothing.');
      expect(remark, findsOneWidget);
      expect(
        tester.getTopLeft(remark).dy,
        lessThan(tester.getTopLeft(find.textContaining('What to do for')).dy),
      );
      expect(find.widgetWithText(MuButton, 'Submit task'), findsOneWidget);
      expect(marked(tester, 'In progress'), isTrue);
      expect(marked(tester, 'On hold'), isFalse);
    });

    testWidgets('a remark on a task that is handed in as a detail', (
      tester,
    ) async {
      await pump(tester, 'task-dark', changes: {'remark': 'Looks good.'});
      expect(find.byType(LeadRemarkCard), findsNothing);
      expect(fact('Note', 'Looks good.'), findsOneWidget);
      expect(find.widgetWithText(MuButton, 'Edit submission'), findsOneWidget);
      expect(find.byType(MuFilterChip), findsNothing);
    });

    testWidgets('that a deadline has passed', (tester) async {
      await pump(tester, 'task-notes');
      expect(pill('Overdue'), findsOneWidget);
      expect(
        find.textContaining('with a reason for the delay'),
        findsOneWidget,
      );
      expect(find.widgetWithText(MuButton, 'Submit task'), findsOneWidget);
      expect(marked(tester, 'In progress'), isFalse);
      expect(marked(tester, 'On hold'), isFalse);
      expect(find.text('SUBMISSION'), findsNothing);
      expect(find.text('APPRAISAL'), findsNothing);
    });

    testWidgets('what is missing as missing', (tester) async {
      await pump(
        tester,
        'task-icons',
        changes: {
          'description': null,
          'acceptance_criteria': '',
          'status': 'ARCHIVED',
          'deadline': null,
          'complexity': null,
          'category': null,
          'team': null,
          'hashtag': null,
        },
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Icon set clean-up'), findsOneWidget);
      expect(find.byType(MuPill), findsNothing);
      expect(find.textContaining('ARCHIVED'), findsNothing);
      expect(find.text('No description provided.'), findsOneWidget);
      expect(find.text('DONE LOOKS LIKE'), findsNothing);
      expect(find.widgetWithText(MuButton, 'Submit task'), findsOneWidget);
    });

    testWidgets('on a small phone with twice the text size', (tester) async {
      for (final id in ['task-otp', 'task-search', 'task-card']) {
        await pump(tester, id, size: const Size(360, 4000), textScale: 2);
        expect(tester.takeException(), isNull, reason: id);
        await tester.pumpWidget(const SizedBox());
      }
    });
  });

  group('the link to the work', () {
    final row = find.ancestor(
      of: find.text('Link to your work'),
      matching: find.byType(MuFeedRow),
    );

    testWidgets('opens in the browser, and is easy to hit', (tester) async {
      final opened = <Uri>[];
      await pump(tester, 'task-otp', opened: opened);
      expect(tester.getSize(row).height, greaterThanOrEqualTo(48));
      await tester.tap(row);
      await tester.pump();

      expect(opened, [
        Uri.parse('https://github.com/pixel-pioneers/web/pull/12'),
      ]);
    });

    testWidgets('is shown and opened whole, as the Lead’s browser does it', (
      tester,
    ) async {
      final opened = <Uri>[];
      for (final (link, opens) in [
        // Two links in one can be handed in on the web. They lead nowhere.
        ('https://x.in/a https://y.in/b', 'https://x.in/a%20https://y.in/b'),
        ('https://x.in/work.', 'https://x.in/work.'),
      ]) {
        await pump(
          tester,
          'task-dark',
          changes: {'output_link': link},
          opened: opened,
        );
        expect(find.text(link), findsOneWidget);
        await tester.tap(row);
        await tester.pump();
        expect('${opened.last}', opens);
        await tester.pumpWidget(const SizedBox());
      }
    });

    testWidgets('that isn’t one is only text', (tester) async {
      await pump(
        tester,
        'task-dark',
        changes: {'output_link': 'javascript:alert(1)'},
      );
      expect(row, findsNothing);
      expect(fact('Link to your work', 'javascript:alert(1)'), findsOneWidget);
    });
  });

  group('marking it', () {
    testWidgets('as on hold saves that, and shows it at once', (tester) async {
      adapter.routes[change('task-checklist')] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_task_saved'));
      final reply = Completer<void>();
      adapter.holds[change('task-checklist')] = reply.future;
      await pump(tester, 'task-checklist');

      await tester.tap(find.widgetWithText(MuFilterChip, 'On hold'));
      await tester.pump();
      expect(marked(tester, 'On hold'), isTrue);
      expect(marked(tester, 'In progress'), isFalse);
      // Another tap, the other chip and the form wait.
      await tester.tap(find.widgetWithText(MuFilterChip, 'On hold'));
      await tester.tap(find.widgetWithText(MuFilterChip, 'In progress'));
      await tester.tap(find.text('Submit task'));
      await settleIntern(tester);

      reply.complete();
      await settleIntern(tester);
      expect(adapter.requests.last.data, {'status': 'ON_HOLD'});
      expect(sentTo(adapter, change('task-checklist')), hasLength(1));
      expect(pill('On hold'), findsOneWidget);
      expect(marked(tester, 'On hold'), isTrue);
      expect(sentTo(adapter, detail('task-checklist')), hasLength(1));

      // And back again; then the form opens.
      await tester.tap(find.widgetWithText(MuFilterChip, 'In progress'));
      await settleIntern(tester);
      expect(adapter.requests.last.data, {'status': 'IN_PROGRESS'});
      expect(pill('In progress'), findsOneWidget);
      await tester.tap(find.text('Submit task'));
      await settleIntern(tester);
      expect(find.text('Link to your work'), findsOneWidget);
    });

    testWidgets('as what it is already does nothing', (tester) async {
      await pump(tester, 'task-checklist');
      await tester.tap(find.widgetWithText(MuFilterChip, 'In progress'));
      await settleIntern(tester);
      expect(sentTo(adapter, change('task-checklist')), isEmpty);
    });

    testWidgets('a refusal is shown, with the task as it is now', (
      tester,
    ) async {
      adapter.routes[change('task-checklist')] = (_) {
        // Handed in on the web a moment ago.
        serveInternTask(adapter, 'task-checklist', {
          'status': 'COMPLETED',
          'submitted_at': '2026-12-30T04:59:00Z',
          'output_link': 'https://x.in/1',
        });
        return internRefusal('This task is already submitted.');
      };
      await pump(tester, 'task-checklist');
      await tester.tap(find.widgetWithText(MuFilterChip, 'On hold'));
      await settleIntern(tester);

      expect(find.text('This task is already submitted.'), findsOneWidget);
      expect(pill('Waiting for review'), findsOneWidget);
      expect(find.byType(MuFilterChip), findsNothing);
      await letToastLeave(tester);
    });

    testWidgets('during a refresh keeps what was marked', (tester) async {
      adapter.routes[change('task-checklist')] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_task_saved'));
      await pump(tester, 'task-checklist', size: const Size(360, 700));
      final before = Completer<void>();
      adapter.holds[detail('task-checklist')] = before.future;
      await pullToRefresh(tester, find.text('Onboarding checklist'));

      final after = Completer<void>();
      adapter.holds[detail('task-checklist')] = after.future;
      serveInternTask(adapter, 'task-checklist', {'status': 'ON_HOLD'});
      await tester.tap(find.widgetWithText(MuFilterChip, 'On hold'));
      await settleIntern(tester);
      expect(marked(tester, 'On hold'), isTrue);

      // The refresh was asked for before the change.
      before.complete();
      await settleIntern(tester);
      expect(marked(tester, 'On hold'), isTrue);

      after.complete();
      await settleIntern(tester);
      expect(marked(tester, 'On hold'), isTrue);
      expect(pill('On hold'), findsOneWidget);
    });

    testWidgets('a refresh meanwhile waits for it', (tester) async {
      await pump(tester, 'task-checklist');
      final reply = Completer<void>();
      adapter
        ..routes[change('task-checklist')] = ((_) {
          serveInternTask(adapter, 'task-checklist', {
            'status': 'ON_HOLD',
            'title': 'Onboarding checklist, part 1',
          });
          return FakeResponse(200, loadFixture('serializer/intern_task_saved'));
        })
        ..holds[change('task-checklist')] = reply.future;
      await tester.tap(find.widgetWithText(MuFilterChip, 'On hold'));
      await tester.pump();
      await pullToRefresh(tester, find.text('Onboarding checklist'));
      expect(sentTo(adapter, detail('task-checklist')), hasLength(1));

      reply.complete();
      await settleIntern(tester);
      expect(sentTo(adapter, detail('task-checklist')), hasLength(2));
      expect(find.text('Onboarding checklist, part 1'), findsOneWidget);
      expect(marked(tester, 'On hold'), isTrue);
    });

    testWidgets('the list shows it on the way back', (tester) async {
      adapter.routes[change('task-checklist')] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_task_saved'));
      serveInternTask(adapter, 'task-checklist');
      await pumpIntern(
        tester,
        adapter,
        '/intern/tasks',
        size: const Size(360, 1800),
      );
      await tester.tap(find.text('Onboarding checklist'));
      await settleIntern(tester);
      await tester.tap(find.widgetWithText(MuFilterChip, 'On hold'));
      await settleIntern(tester);

      const list = 'GET $internBase/tasks/mine/';
      final reply = Completer<void>();
      adapter
        ..routes[list] = ((_) => internRefusal('Down.', status: 500))
        ..holds[list] = reply.future;
      await goBack(tester);
      expect(find.text('On hold · Due Sat 2 Jan'), findsOneWidget);

      // Even if the list can't be loaded again.
      reply.complete();
      await settleIntern(tester);
      expect(find.text('On hold · Due Sat 2 Jan'), findsOneWidget);
    });
  });

  group('when the internship isn’t active', () {
    void answer(Map<String, dynamic> changes) =>
        adapter.routes[_status] = (_) =>
            FakeResponse(200, internFixture('intern_status', changes));

    testWidgets('a task can only be read', (tester) async {
      answer({'status': 'INACTIVE'});
      await pump(tester, 'task-search');

      expect(
        find.text(
          'Your internship isn’t active. You can’t change this task now.',
        ),
        findsOneWidget,
      );
      expect(find.text('Handle a search that finds nothing.'), findsOneWidget);
      expect(find.byType(MuFilterChip), findsNothing);
      expect(find.byType(MuButton), findsNothing);
    });

    testWidgets('a verified one doesn’t say so: nobody can change it', (
      tester,
    ) async {
      answer({'status': 'INACTIVE'});
      await pump(tester, 'task-otp');
      expect(find.textContaining('isn’t active'), findsNothing);
    });

    testWidgets('until it is again: a refresh asks for that, too', (
      tester,
    ) async {
      answer({'status': 'INACTIVE'});
      await pump(tester, 'task-search');
      expect(find.text('Submit task'), findsNothing);

      answer({'status': 'ACTIVE'});
      await pullToRefresh(tester, find.text('Search results page'));
      expect(find.text('Submit task'), findsOneWidget);
      expect(find.textContaining('isn’t active'), findsNothing);
    });

    testWidgets('nor before it has started', (tester) async {
      adapter.routes['GET $internBase/timesheets/prefill/'] = (_) =>
          FakeResponse(
            400,
            loadFixture('serializer/intern_timesheet_prefill_upcoming'),
          );
      await pump(tester, 'task-search');
      expect(
        find.text(
          'Your internship starts on 01 Feb 2027. '
          'You can’t change this task now.',
        ),
        findsOneWidget,
      );
      expect(find.byType(MuFilterChip), findsNothing);
      expect(find.byType(MuButton), findsNothing);
    });

    testWidgets('someone in no team can only read either', (tester) async {
      adapter.routes[_status] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_status_no_team'));
      await pump(tester, 'task-search');
      expect(find.byType(MuButton), findsNothing);
    });

    for (final (what, reply) in [
      (
        'on leave',
        FakeResponse(
          200,
          internFixture('intern_status', {'status': 'ON_LEAVE'}),
        ),
      ),
      ('not known', internRefusal('Down.', status: 500)),
    ]) {
      testWidgets('but $what, everything is there', (tester) async {
        adapter.routes[_status] = (_) => reply;
        await pump(tester, 'task-search');
        expect(find.text('Submit task'), findsOneWidget);
        expect(find.byType(MuFilterChip), findsNWidgets(2));
      });
    }
  });

  group('when it can’t be shown', () {
    testWidgets('a task that is gone leads to the others', (tester) async {
      adapter.routes[detail('task-gone')] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_task_missing'));
      await pumpIntern(tester, adapter, '/intern/tasks/task-gone');
      expect(find.text('Task not found'), findsOneWidget);
      expect(find.text('Retry'), findsNothing);

      await tester.tap(find.text('Go back'));
      await settleIntern(tester);
      expect(find.text('13 tasks'), findsOneWidget);
    });

    testWidgets('also when it goes while it is on screen', (tester) async {
      await pump(tester, 'task-dark', size: const Size(360, 700));
      expect(find.text('Dark mode audit'), findsOneWidget);
      adapter.routes[detail('task-dark')] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_task_missing'));
      await pullToRefresh(tester, find.text('Dark mode audit'));

      expect(find.text('Task not found'), findsOneWidget);
      expect(find.text('Dark mode audit'), findsNothing);
      expect(find.text('Edit submission'), findsNothing);
    });

    testWidgets('a failed load can be tried again, and shows that it loads', (
      tester,
    ) async {
      adapter.routes[detail('task-dark')] = (_) =>
          internRefusal('Down.', status: 500);
      await pumpIntern(tester, adapter, '/intern/tasks/task-dark');
      expect(find.text('Retry'), findsOneWidget);

      serveInternTask(adapter, 'task-dark');
      final reply = Completer<void>();
      adapter.holds[detail('task-dark')] = reply.future;
      await tester.tap(find.text('Retry'));
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text('Retry'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);

      reply.complete();
      await settleIntern(tester);
      expect(find.text('Dark mode audit'), findsOneWidget);
    });

    testWidgets('a refresh that fails keeps the task', (tester) async {
      await pump(tester, 'task-dark', size: const Size(360, 700));
      adapter.routes[detail('task-dark')] = (_) =>
          internRefusal('Down.', status: 500);
      await pullToRefresh(tester, find.text('Dark mode audit'));
      expect(sentTo(adapter, detail('task-dark')), hasLength(2));
      expect(find.text('Dark mode audit'), findsOneWidget);
      expect(find.text('Down.'), findsOneWidget);
      await letToastLeave(tester);
    });
  });
}
