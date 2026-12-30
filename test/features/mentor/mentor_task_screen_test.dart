import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';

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

  Future<GoRouter> pump(WidgetTester tester, {String at = '/mentor/tasks'}) =>
      pumpMentor(tester, adapter, at);

  Future<void> open(WidgetTester tester) async {
    await pump(tester);
    await tester.tap(find.text('Task 1'));
    await settleMentor(tester);
  }

  int sent(String method, String path) => adapter.requests
      .where((r) => r.method == method && r.uri.path == path)
      .length;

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
        await pump(tester, at: '/mentor/tasks/task-1');

        expect(find.text(heading), findsOneWidget);
        expect(find.text('Reviewed 6 Dec 2026'), findsOneWidget);
        expect(
          tester.getTopLeft(find.text('Add clear steps.')).dy,
          lessThan(tester.getTopLeft(find.text('First line.')).dy),
        );
      });
    }

    testWidgets('is absent while the task waits', (tester) async {
      await pump(tester, at: '/mentor/tasks/task-1');

      expect(find.text('What to change'), findsNothing);
      expect(find.text('Why it was rejected'), findsNothing);
    });
  });

  testWidgets('an approved task that was switched off says learners can’t '
      'earn it', (tester) async {
    serve({'approval_status': 'approved', 'active': false});
    await pump(tester, at: '/mentor/tasks/task-1');

    expect(find.widgetWithText(MuPill, 'Approved, inactive'), findsOneWidget);
    expect(find.textContaining('Learners can’t earn it'), findsOneWidget);
  });

  testWidgets('what the backend left out is not shown as a blank', (
    tester,
  ) async {
    serve({
      'description': null,
      'karma': null,
      'level': null,
      'skills': <Object>[],
      // A monthly limit an Admin can set: the bot reads -23 as 3 a month.
      'usage_count': -23,
    });
    await pump(tester, at: '/mentor/tasks/task-1');

    expect(find.text('No description yet.'), findsOneWidget);
    expect(find.textContaining('karma'), findsNothing);
    expect(fact('Level', 'None'), findsOneWidget);
    expect(fact('Skills', 'None'), findsOneWidget);
    expect(find.text('Can be earned'), findsNothing);
  });

  for (final (count, text) in [
    (1, 'Once per learner'),
    (3, 'Up to 3 times per learner'),
    (-1, 'No limit'),
  ]) {
    testWidgets('usage count $count reads "$text"', (tester) async {
      serve({'usage_count': count});
      await pump(tester, at: '/mentor/tasks/task-1');

      expect(fact('Can be earned', text), findsOneWidget);
    });
  }

  testWidgets('a task that is gone says so', (tester) async {
    adapter.routes['GET $_task'] = (_) =>
        FakeResponse(400, loadFixture('serializer/mentor_task_missing'));
    await pump(tester, at: '/mentor/tasks/task-1');

    expect(
      tester.widget<MuStateDisplay>(find.byType(MuStateDisplay)).variant,
      MuStateVariant.notFound,
    );
    expect(find.text('Task not found'), findsOneWidget);
  });

  testWidgets('a failed load offers a retry', (tester) async {
    adapter.routes['GET $_task'] = (_) => const FakeResponse(-1, null);
    await pump(tester, at: '/mentor/tasks/task-1');

    serve();
    await tester.tap(find.widgetWithText(MuButton, 'Retry'));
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
        await pump(tester, at: '/mentor/tasks/task-1');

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
      expect(find.text('Task requests'), findsOneWidget);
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
      await pump(tester, at: '/mentor/tasks/task-1');
      await confirmDelete(tester);

      expect(find.text('Task requests'), findsOneWidget);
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
        await pump(tester, at: '/mentor/tasks/task-1');

        expect(find.text('Task 1'), findsOneWidget);
        expect(find.byTooltip('Delete task'), findsNothing);
      });
    }
  });
}
