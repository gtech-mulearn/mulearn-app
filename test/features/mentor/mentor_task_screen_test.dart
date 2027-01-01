import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/mentor_task_form_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/mentor_task_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/student_requests_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/reviewer_note_card.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'mentor_test_support.dart';

const _tasks = '$mentorBase/tasks/';
const _task = '${_tasks}task-1/';

/// One proposed task: where its review is, what the reviewer said, and
/// deleting it while it waits.
void main() {
  late FakeHttpAdapter adapter;

  /// The recorded task (waiting for approval) with [changes] applied.
  void serve([Map<String, dynamic> changes = const {}]) {
    final recorded = loadFixtureResponse('serializer/mentor_task_detail')!;
    adapter.routes['GET $_task'] = (_) => FakeResponse(
      200,
      okEnvelope({...recorded as Map<String, dynamic>, ...changes}),
    );
  }

  setUp(() {
    adapter = mentorAdapter();
    adapter.routes['GET $_tasks'] = (_) =>
        FakeResponse(200, loadFixture('serializer/mentor_tasks'));
    serve();
  });

  /// Straight to the task, as from a link: no list behind it.
  Future<void> pumpTask(WidgetTester tester) =>
      pumpMentor(tester, adapter, '/mentor/tasks/task-1');

  /// As a mentor gets there: from the hub to the list, then the task.
  Future<GoRouter> open(WidgetTester tester) async {
    final router = await pumpMentor(tester, adapter, '/mentor');
    unawaited(router.push('/mentor/tasks'));
    await settleMentor(tester);
    await tester.tap(find.text('Task 1'));
    await settleMentor(tester);
    return router;
  }

  int sent(String method, String path) => adapter.requests
      .where((r) => r.method == method && r.uri.path == path)
      .length;

  /// Pulls the page down, and checks that it asks for the task.
  Future<void> pull(WidgetTester tester) async {
    final asked = sent('GET', _task);
    await tester.fling(find.text('Task 1'), const Offset(0, 500), 1000);
    await tester.pump(const Duration(seconds: 1));
    await settleMentor(tester);
    expect(sent('GET', _task), asked + 1);
  }

  Finder fact(String label, String value) => find.byWidgetPredicate(
    (widget) =>
        widget is MuFact && widget.label == label && widget.value == value,
  );

  testWidgets('a row opens its task with every detail', (tester) async {
    await open(tester);

    expect(sent('GET', _task), 1);
    expect(find.text('#task-1'), findsOneWidget);
    expect(find.widgetWithText(MuPill, 'Awaiting approval'), findsOneWidget);
    expect(find.widgetWithText(MuPill, '10 karma'), findsOneWidget);
    expect(find.text('First line.'), findsOneWidget);
    expect(find.text('Second line.'), findsOneWidget);
    expect(fact('Interest group', 'Web Development'), findsOneWidget);
    expect(fact('Type', 'Course'), findsOneWidget);
    expect(fact('Level', 'Level 2'), findsOneWidget);
    expect(fact('Skills', 'Flutter'), findsOneWidget);
    expect(fact('Can be earned', 'Once per learner'), findsOneWidget);
    expect(fact('Proposed', '30 Dec 2026'), findsOneWidget);
  });

  group('the reviewer’s note', () {
    for (final (status, heading) in [
      ('changes_requested', 'What to change'),
      ('rejected', 'Why it was rejected'),
    ]) {
      testWidgets('shows for $status, above the description', (tester) async {
        serve({
          'approval_status': status,
          'rejection_reason': 'Add clear steps.',
          'reviewed_at': '2026-12-06T09:30:00Z',
        });
        await pumpTask(tester);

        expect(find.text(heading), findsOneWidget);
        expect(find.text('Reviewed 6 Dec 2026'), findsOneWidget);
        expect(
          tester.getTopLeft(find.text('Add clear steps.')).dy,
          lessThan(tester.getTopLeft(find.text('First line.')).dy),
        );
      });
    }

    for (final (why, status, note) in [
      ('the reviewer wrote none', 'changes_requested', ' '),
      ('the task waits again', 'pending', 'Add clear steps.'),
      ('the task is approved', 'approved', 'Add clear steps.'),
    ]) {
      testWidgets('is absent when $why', (tester) async {
        serve({'approval_status': status, 'rejection_reason': note});
        await pumpTask(tester);

        expect(find.text('Task 1'), findsOneWidget);
        expect(find.byType(ReviewerNoteCard), findsNothing);
      });
    }
  });

  testWidgets('an approved task that was switched off says learners can’t '
      'earn it', (tester) async {
    serve({'approval_status': 'approved', 'active': false});
    await pumpTask(tester);

    expect(find.widgetWithText(MuPill, 'Approved, inactive'), findsOneWidget);
    expect(find.textContaining('Learners can’t earn it'), findsOneWidget);
  });

  for (final (status, label) in [
    ('pending', 'Awaiting approval, live'),
    ('changes_requested', 'Changes requested, live'),
    ('rejected', 'Rejected, live'),
  ]) {
    testWidgets('$status but switched on: says learners can earn it', (
      tester,
    ) async {
      serve({'approval_status': status, 'active': true});
      await pumpTask(tester);

      expect(find.widgetWithText(MuPill, label), findsOneWidget);
      expect(find.textContaining('Learners can earn it now'), findsOneWidget);
    });
  }

  for (final (status, active) in [
    ('pending', false),
    ('approved', true),
    // This app can't tell what is usual for it.
    ('something_new', true),
  ]) {
    testWidgets('$status as usual: nothing about being switched on or off', (
      tester,
    ) async {
      serve({'approval_status': status, 'active': active});
      await pumpTask(tester);

      expect(find.text('Task 1'), findsOneWidget);
      expect(find.textContaining('switched'), findsNothing);
      expect(find.textContaining('live'), findsNothing);
    });
  }

  group('karma', () {
    const until = '2026-12-31T06:30:00Z';
    final ends = formatDateTime(DateTime.parse(until).toLocal());

    testWidgets('a bonus shows with its end', (tester) async {
      serve({'bonus_karma': 1500, 'bonus_time': until});
      await pumpTask(tester);

      expect(fact('Bonus karma', '+1,500 until $ends'), findsOneWidget);
      expect(find.text('Variable karma'), findsNothing);
    });

    // The bot adds none of these.
    for (final (why, changes) in [
      ('without an end', {'bonus_karma': 50, 'bonus_time': null}),
      ('of 0', {'bonus_karma': 0, 'bonus_time': until}),
      (
        'on variable karma',
        {'bonus_karma': 50, 'bonus_time': until, 'variable_karma': true},
      ),
    ]) {
      testWidgets('a bonus $why is left out', (tester) async {
        serve(changes);
        await pumpTask(tester);

        expect(find.text('Task 1'), findsOneWidget);
        expect(find.text('Bonus karma'), findsNothing);
      });
    }

    testWidgets('that the appraiser decides is marked', (tester) async {
      serve({'variable_karma': true});
      await pumpTask(tester);

      expect(find.widgetWithText(MuPill, 'Variable karma'), findsOneWidget);
      expect(find.widgetWithText(MuPill, '10 karma'), findsOneWidget);
    });
  });

  testWidgets('what the backend left out is not shown as a blank', (
    tester,
  ) async {
    serve({
      'description': null,
      'karma': null,
      'ig': null,
      'type': null,
      'level': null,
      'skills': <Object>[],
      // A monthly limit an Admin can set: the bot reads -23 as 3 a month.
      'usage_count': -23,
    });
    await pumpTask(tester);

    expect(find.text('No description yet.'), findsOneWidget);
    expect(find.textContaining('karma'), findsNothing);
    for (final label in ['Interest group', 'Type', 'Level', 'Skills']) {
      expect(fact(label, 'None'), findsOneWidget);
    }
    expect(find.text('Can be earned'), findsNothing);
  });

  testWidgets('a usage count of 0 is left out', (tester) async {
    serve({'usage_count': 0});
    await pumpTask(tester);

    expect(find.text('Task 1'), findsOneWidget);
    expect(find.text('Can be earned'), findsNothing);
  });

  testWidgets('names every skill', (tester) async {
    serve({
      'skills': [
        {'id': 'skill-git', 'name': 'Git', 'code': 'GIT'},
        {'id': 'skill-flutter', 'name': 'Flutter', 'code': 'FLUTTER'},
      ],
    });
    await pumpTask(tester);

    expect(fact('Skills', 'Git, Flutter'), findsOneWidget);
  });

  testWidgets('a screen reader hears its title as a heading, and each detail '
      'with its name', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpTask(tester);

    expect(
      tester.getSemantics(find.text('Task 1')),
      isSemantics(label: 'Task 1', isHeader: true),
    );
    expect(
      find.bySemanticsLabel('Interest group\nWeb Development'),
      findsOneWidget,
    );
    semantics.dispose();
  });

  for (final (count, text) in [
    (1, 'Once per learner'),
    (2, 'Up to 2 times per learner'),
    (-1, 'No limit'),
  ]) {
    testWidgets('usage count $count reads "$text"', (tester) async {
      serve({'usage_count': count});
      await pumpTask(tester);

      expect(fact('Can be earned', text), findsOneWidget);
    });
  }

  testWidgets('a task that is gone says so', (tester) async {
    adapter.routes['GET $_task'] = (_) =>
        FakeResponse(400, loadFixture('serializer/mentor_task_missing'));
    await pumpTask(tester);

    expect(
      tester.widget<MuStateDisplay>(find.byType(MuStateDisplay)).variant,
      MuStateVariant.notFound,
    );
    expect(find.text('Task not found'), findsOneWidget);
  });

  for (final byLink in [false, true]) {
    testWidgets('a task that is gone leads to the list, '
        '${byLink ? 'opened by link' : 'opened from it'}', (tester) async {
      adapter.routes['GET $_task'] = (_) =>
          FakeResponse(400, loadFixture('serializer/mentor_task_missing'));
      byLink ? await pumpTask(tester) : await open(tester);
      await tester.tap(find.widgetWithText(MuButton, 'Go back'));
      await tester.pumpAndSettle();

      expect(find.text('Task not found'), findsNothing);
      expect(find.text('Task requests'), findsOneWidget);
      expect(find.text('Task 2'), findsOneWidget);
      expect(
        find.byTooltip('Back'),
        byLink ? findsNothing : findsOneWidget,
        reason: 'the list it came from still leads back to the hub',
      );
    });
  }

  group('pull to refresh', () {
    testWidgets('shows where the review is now', (tester) async {
      await pumpTask(tester);
      serve({'approval_status': 'approved', 'active': true});
      await pull(tester);

      expect(find.widgetWithText(MuPill, 'Approved'), findsOneWidget);
    });

    testWidgets('that fails keeps the task on screen', (tester) async {
      await pumpTask(tester);
      adapter.routes['GET $_task'] = (_) => const FakeResponse(-1, null);
      await pull(tester);

      expect(find.widgetWithText(MuPill, 'Awaiting approval'), findsOneWidget);
    });
  });

  testWidgets('a failed load offers a retry', (tester) async {
    adapter.routes['GET $_task'] = (_) => const FakeResponse(-1, null);
    await pumpTask(tester);

    serve();
    final reply = Completer<void>();
    adapter.holds['GET $_task'] = reply.future;
    await tester.tap(find.widgetWithText(MuButton, 'Retry'));
    await settleMentor(tester);
    expect(find.byType(MuDotsLoader), findsOneWidget, reason: 'it is trying');

    reply.complete();
    await settleMentor(tester);
    expect(find.text('Task 1'), findsOneWidget);
  });

  group('edit', () {
    for (final (status, small, big) in [
      ('pending', true, false),
      ('changes_requested', false, true),
      ('rejected', false, true),
      // Any edit would take an approved task offline.
      ('approved', false, false),
      ('something_new', false, false),
    ]) {
      final where = small
          ? 'is a small button on top'
          : big
          ? 'is the main button'
          : 'is not offered';
      testWidgets('$where for $status', (tester) async {
        serve({'approval_status': status});
        await pumpTask(tester);

        expect(find.text('Task 1'), findsOneWidget);
        expect(
          find.byTooltip('Edit task'),
          small ? findsOneWidget : findsNothing,
        );
        expect(
          find.widgetWithText(MuButton, 'Edit and send again'),
          big ? findsOneWidget : findsNothing,
        );
      });
    }
  });

  group('back from the form', () {
    final note = find.text('Add clear steps.');
    final sentBack = find.widgetWithText(MuPill, 'Changes requested');
    final waiting = find.widgetWithText(MuPill, 'Awaiting approval');
    final edit = find.widgetWithText(MuButton, 'Edit and send again');
    FakeResponse offline(_) => const FakeResponse(-1, null);

    setUp(() {
      serveTaskChoices(adapter);
      serve({
        'approval_status': 'changes_requested',
        'rejection_reason': 'Add clear steps.',
      });
    });

    /// Sends the task again as it is. [then] is what the backend does from
    /// the moment it has it.
    Future<void> sendAgain(WidgetTester tester, void Function() then) async {
      adapter.routes['PUT $_task'] = (_) {
        then();
        return FakeResponse(200, loadFixture('serializer/mentor_task_updated'));
      };
      await tester.tap(edit);
      await settleMentor(tester);
      await tester.tap(find.widgetWithText(MuButton, 'Send again'));
      await settleMentor(tester);
    }

    testWidgets('sent again, nothing of before shows, and then where it is '
        'now', (tester) async {
      final reply = Completer<void>();
      await open(tester);
      await sendAgain(tester, () {
        serve();
        adapter.holds['GET $_task'] = reply.future;
      });
      for (final old in [note, sentBack, edit]) {
        expect(old, findsNothing);
      }
      expect(find.byType(MuDotsLoader), findsOneWidget);

      reply.complete();
      await settleMentor(tester);
      expect(waiting, findsOneWidget);
      expect(note, findsNothing);

      // From here it is a task like any other: a failed refresh keeps it.
      adapter.routes['GET $_task'] = offline;
      await pull(tester);
      expect(waiting, findsOneWidget);
      await tester.pump(const Duration(seconds: 5));
    });

    /// As [sendAgain], but the answer comes while another page lies on top
    /// of the form. The task is loaded under it as well.
    Future<void> sendAgainUnderAnother(
      WidgetTester tester,
      void Function() then,
    ) async {
      final reply = Completer<void>();
      adapter.holds['PUT $_task'] = reply.future;
      final router = await open(tester);
      await sendAgain(tester, then);
      unawaited(router.push('/mentor/requests'));
      await settleMentor(tester);
      final asked = sent('GET', _task);
      reply.complete();
      await tester.pump(const Duration(seconds: 5));
      expect(sent('GET', _task), asked + 1);
      router.pop();
      await tester.pumpAndSettle();
      expect(find.byType(MentorTaskFormScreen), findsNothing);
    }

    testWidgets('sent again under another page, it shows where it is now', (
      tester,
    ) async {
      await sendAgainUnderAnother(tester, serve);
      expect(waiting, findsOneWidget);

      // This is the new task, so a failed refresh keeps it.
      adapter.routes['GET $_task'] = offline;
      await pull(tester);
      expect(waiting, findsOneWidget);
    });

    testWidgets('sent again under another page but not loaded, nothing of '
        'before shows', (tester) async {
      await sendAgainUnderAnother(
        tester,
        () => adapter.routes['GET $_task'] = offline,
      );
      for (final old in [note, sentBack, edit]) {
        expect(old, findsNothing);
      }
      expect(find.widgetWithText(MuButton, 'Retry'), findsOneWidget);
    });

    testWidgets('sent again but not loaded since, it says so and can be '
        'loaded again', (tester) async {
      await open(tester);
      await sendAgain(tester, () => adapter.routes['GET $_task'] = offline);
      for (final old in [note, sentBack, edit]) {
        expect(old, findsNothing);
      }

      serve();
      await tester.tap(find.widgetWithText(MuButton, 'Retry'));
      await settleMentor(tester);
      expect(waiting, findsOneWidget);
      await tester.pump(const Duration(seconds: 5));
    });

    testWidgets('left without sending, the task is still there', (
      tester,
    ) async {
      await open(tester);
      adapter.routes['GET $_task'] = offline;
      await tester.tap(edit);
      await settleMentor(tester);
      expect(find.byType(MentorTaskFormScreen), findsOneWidget);
      await tester.tap(find.byTooltip('Back'));
      await settleMentor(tester);

      for (final shown in [note, sentBack, edit]) {
        expect(shown, findsOneWidget);
      }
    });
  });

  group('delete', () {
    Future<void> confirmDelete(WidgetTester tester) async {
      await tester.tap(find.byTooltip('Delete task'));
      await settleMentor(tester);
      await tester.tap(find.widgetWithText(MuButton, 'Delete'));
      await settleMentor(tester);
    }

    testWidgets('asks first; Cancel sends nothing', (tester) async {
      await open(tester);
      await tester.tap(find.byTooltip('Delete task'));
      await settleMentor(tester);

      expect(
        tester
            .widget<MuButton>(find.widgetWithText(MuButton, 'Delete'))
            .variant,
        MuButtonVariant.danger,
      );
      expect(
        find.text(
          '“Task 1” is removed for good. You may not be able to use its '
          'hashtag again.',
        ),
        findsOneWidget,
      );
      await tester.tap(find.widgetWithText(MuButton, 'Cancel'));
      await settleMentor(tester);

      expect(sent('DELETE', _task), 0);
      expect(find.byTooltip('Delete task'), findsOneWidget);
    });

    testWidgets('removes it and goes back to a fresh list', (tester) async {
      adapter.routes['DELETE $_task'] = (_) => FakeResponse(
        200,
        okEnvelope(<String, dynamic>{}, message: 'Task deleted successfully.'),
      );
      await open(tester);
      final listed = sent('GET', _tasks);
      adapter.routes['GET $_tasks'] = (_) =>
          FakeResponse(200, pagedEnvelope(const []));
      await confirmDelete(tester);

      expect(sent('DELETE', _task), 1);
      expect(find.text('Task deleted successfully.'), findsOneWidget);
      expect(
        find.byIcon(LucideIcons.check),
        findsOneWidget,
        reason: 'the message reads as good news',
      );
      expect(find.text('Task requests'), findsOneWidget);
      expect(
        find.byTooltip('Back'),
        findsOneWidget,
        reason: 'the list it came from still leads back to the hub',
      );
      expect(sent('GET', _tasks), listed + 1);
      expect(find.text('Task 1'), findsNothing);
      expect(
        sent('GET', _task),
        1,
        reason: 'the deleted task is not asked for again',
      );
    });

    testWidgets('opened by link, it goes to the list afterwards', (
      tester,
    ) async {
      adapter.routes['DELETE $_task'] = (_) => FakeResponse(
        200,
        okEnvelope(<String, dynamic>{}, message: 'Task deleted successfully.'),
      );
      await pumpTask(tester);
      await confirmDelete(tester);

      expect(find.text('Task requests'), findsOneWidget);
    });

    testWidgets('can’t be started twice, and can be tried again when it '
        'failed', (tester) async {
      final reply = Completer<void>();
      adapter.holds['DELETE $_task'] = reply.future;
      adapter.routes['DELETE $_task'] = (_) => const FakeResponse(-1, null);
      VoidCallback? action(String tooltip) => tester
          .widget<MuIconButton>(
            find.byWidgetPredicate(
              (w) => w is MuIconButton && w.tooltip == tooltip,
            ),
          )
          .onPressed;
      await pumpTask(tester);
      await confirmDelete(tester);

      expect(sent('DELETE', _task), 1);
      expect(action('Delete task'), isNull);
      expect(action('Edit task'), isNull);

      reply.complete();
      await settleMentor(tester);
      expect(find.textContaining('Could not reach the server'), findsOneWidget);
      expect(find.byIcon(LucideIcons.alertTriangle), findsOneWidget);
      expect(action('Delete task'), isNotNull);
      expect(action('Edit task'), isNotNull);
    });

    testWidgets('with another page opened on top: that one stays, and the '
        'task’s page is gone after it', (tester) async {
      final reply = Completer<void>();
      adapter.holds['DELETE $_task'] = reply.future;
      adapter.routes['DELETE $_task'] = (_) => FakeResponse(
        200,
        okEnvelope(<String, dynamic>{}, message: 'Task deleted successfully.'),
      );
      final router = await pumpMentor(tester, adapter, '/mentor/tasks/task-1');
      await confirmDelete(tester);
      unawaited(router.push('/mentor/requests'));
      await settleMentor(tester);
      reply.complete();
      await settleMentor(tester);
      expect(find.text('Task deleted successfully.'), findsOneWidget);
      await tester.pump(const Duration(seconds: 5));
      expect(find.byType(StudentRequestsScreen), findsOneWidget);

      router.pop();
      await tester.pumpAndSettle();
      expect(find.byType(MentorTaskScreen, skipOffstage: false), findsNothing);
      expect(router.state.uri.path, '/mentor/tasks');
    });

    testWidgets('that fails after the mentor left does no harm', (
      tester,
    ) async {
      final reply = Completer<void>();
      adapter.holds['DELETE $_task'] = reply.future;
      adapter.routes['DELETE $_task'] = (_) => const FakeResponse(-1, null);
      await open(tester);
      await confirmDelete(tester);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      reply.complete();
      await settleMentor(tester);

      expect(tester.takeException(), isNull);
      expect(find.text('Task 1'), findsOneWidget);
    });

    testWidgets('refused because an Admin decided meanwhile: says why and '
        'shows the new status', (tester) async {
      adapter.routes['DELETE $_task'] = (_) => FakeResponse(
        400,
        loadFixture('serializer/mentor_task_delete_refused'),
      );
      await open(tester);
      serve({'approval_status': 'approved', 'active': true});
      await confirmDelete(tester);

      expect(
        find.textContaining('Only pending tasks can be deleted.'),
        findsOneWidget,
      );
      expect(find.widgetWithText(MuPill, 'Approved'), findsOneWidget);
      expect(find.byTooltip('Delete task'), findsNothing);
    });

    testWidgets('refused because it is gone: the page says so', (tester) async {
      Map<String, dynamic> missing() =>
          loadFixture('serializer/mentor_task_missing');
      adapter.routes['DELETE $_task'] = (_) => FakeResponse(400, missing());
      await open(tester);
      adapter.routes['GET $_task'] = (_) => FakeResponse(400, missing());
      await confirmDelete(tester);

      expect(find.text('Task not found'), findsOneWidget);
      expect(find.byTooltip('Delete task'), findsNothing);
    });

    for (final status in ['changes_requested', 'rejected', 'approved']) {
      testWidgets('is not offered for $status', (tester) async {
        serve({'approval_status': status, 'active': status == 'approved'});
        await pumpTask(tester);

        expect(find.text('Task 1'), findsOneWidget);
        expect(find.byTooltip('Delete task'), findsNothing);
      });
    }
  });
}
