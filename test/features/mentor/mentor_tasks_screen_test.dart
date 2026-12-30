import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'mentor_test_support.dart';

const _tasks = '$mentorBase/tasks/';

/// The tasks a mentor proposed: each with where its review is, a search and
/// a chip per status.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() {
    adapter = mentorAdapter();
    adapter.routes['GET $_tasks'] = (_) =>
        FakeResponse(200, loadFixture('serializer/mentor_tasks'));
  });

  /// A recorded row with [changes] applied.
  Map<String, dynamic> row([Map<String, dynamic> changes = const {}]) {
    final page = loadFixtureResponse('serializer/mentor_tasks')! as Map;
    return {...(page['data'] as List).last as Map<String, dynamic>, ...changes};
  }

  Future<void> pump(WidgetTester tester) =>
      pumpMentor(tester, adapter, '/mentor/tasks');

  /// The chips scroll sideways on a phone.
  Future<void> tapChip(WidgetTester tester, String label) async {
    final chip = find.widgetWithText(MuFilterChip, label, skipOffstage: false);
    await tester.ensureVisible(chip);
    await tester.pump();
    await tester.tap(chip);
    await settleMentor(tester);
  }

  testWidgets('shows every task with its status, hashtag, group and karma', (
    tester,
  ) async {
    await pump(tester);

    expect(queriesTo(adapter, _tasks), [
      {'pageIndex': '1', 'perPage': '20', 'sortBy': '-created_at'},
    ]);
    expect(find.text('4 tasks'), findsOneWidget);
    for (final (title, line) in [
      ('Task 1', 'Awaiting approval · #task-1 · Web Development'),
      ('Task 2', 'Approved · #task-2 · Web Development'),
      ('Task 3', 'Rejected · #task-3 · Web Development'),
      ('Task 4', 'Changes requested · #task-4 · Web Development'),
    ]) {
      expect(find.text(title), findsOneWidget);
      expect(find.text(line), findsOneWidget);
    }
    expect(find.text('+10'), findsOneWidget);
    expect(
      find.byType(MuFeedAmount),
      findsNWidgets(3),
      reason: 'task 4 has no karma yet',
    );
  });

  testWidgets('a screen reader hears the status and the karma', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester);

    expect(
      find.bySemanticsLabel(
        'Task 1, Awaiting approval · #task-1 · Web Development, 10 karma',
      ),
      findsOneWidget,
    );
    semantics.dispose();
  });

  testWidgets('an approved task that was switched off is not shown as live', (
    tester,
  ) async {
    adapter.routes['GET $_tasks'] = (_) => FakeResponse(
      200,
      pagedEnvelope([
        row({'approval_status': 'approved', 'active': false}),
      ]),
    );
    await pump(tester);

    expect(
      find.text('Approved, inactive · #task-1 · Web Development'),
      findsOneWidget,
    );
    expect(
      tester.widget<MuFeedIcon>(find.byType(MuFeedIcon)).tone,
      MuFeedTone.neutral,
    );
  });

  testWidgets('a status this app does not know leaves the rest readable', (
    tester,
  ) async {
    adapter.routes['GET $_tasks'] = (_) => FakeResponse(
      200,
      pagedEnvelope([
        row({'approval_status': 'on_hold', 'ig': null}),
      ]),
    );
    await pump(tester);

    expect(find.text('Task 1'), findsOneWidget);
    expect(find.text('#task-1'), findsOneWidget);
  });

  testWidgets('each chip asks the backend for its status', (tester) async {
    await pump(tester);

    for (final (label, status) in [
      ('Awaiting approval', 'pending'),
      ('Changes requested', 'changes_requested'),
      ('Rejected', 'rejected'),
      ('Approved', 'approved'),
    ]) {
      await tapChip(tester, label);
      expect(queriesTo(adapter, _tasks).last, {
        'pageIndex': '1',
        'perPage': '20',
        'sortBy': '-created_at',
        'approval_status': status,
      });
      expect(
        tester
            .widget<MuFilterChip>(find.widgetWithText(MuFilterChip, label))
            .selected,
        isTrue,
      );
    }

    // All again: the first list, kept from before.
    final asked = queriesTo(adapter, _tasks).length;
    await tapChip(tester, 'All');
    expect(queriesTo(adapter, _tasks), hasLength(asked));
    expect(find.text('4 tasks'), findsOneWidget);
  });

  testWidgets('search and status go together', (tester) async {
    await pump(tester);
    await tapChip(tester, 'Rejected');

    await tester.enterText(find.byType(TextField), 'git');
    await tester.pump(const Duration(seconds: 1));
    await settleMentor(tester);

    expect(queriesTo(adapter, _tasks).last, {
      'pageIndex': '1',
      'perPage': '20',
      'sortBy': '-created_at',
      'search': 'git',
      'approval_status': 'rejected',
    });
  });

  testWidgets('scrolling to the end adds the next page', (tester) async {
    adapter.routes['GET $_tasks'] = (o) {
      final first = o.uri.queryParameters['pageIndex'] == '1';
      return FakeResponse(
        200,
        pagedEnvelope([
          for (var i = first ? 1 : 21; i <= (first ? 20 : 22); i++)
            row({'id': 't-$i', 'title': 'Task no. $i'}),
        ], isNext: first),
      );
    };
    await pump(tester);

    await tester.scrollUntilVisible(
      find.text('Task no. 22'),
      400,
      scrollable: find.byType(Scrollable).last,
    );
    await settleMentor(tester);

    expect(queriesTo(adapter, _tasks).map((q) => q['pageIndex']), ['1', '2']);
  });

  testWidgets('a failed load offers a retry that loads again', (tester) async {
    adapter.routes['GET $_tasks'] = (_) => const FakeResponse(-1, null);
    await pump(tester);
    expect(find.text('Task 1'), findsNothing);

    adapter.routes['GET $_tasks'] = (_) =>
        FakeResponse(200, loadFixture('serializer/mentor_tasks'));
    await tester.tap(find.widgetWithText(MuButton, 'Retry'));
    await settleMentor(tester);

    expect(find.text('Task 1'), findsOneWidget);
  });

  testWidgets('a failed refresh keeps the tasks on screen', (tester) async {
    await pump(tester);

    adapter.routes['GET $_tasks'] = (_) => const FakeResponse(-1, null);
    await tester.fling(find.text('Task 4'), const Offset(0, 500), 1000);
    await tester.pump(const Duration(seconds: 1));
    await settleMentor(tester);

    expect(queriesTo(adapter, _tasks), hasLength(2));
    expect(find.text('Task 1'), findsOneWidget);
  });

  testWidgets('no tasks at all says what a request is', (tester) async {
    adapter.routes['GET $_tasks'] = (_) =>
        FakeResponse(200, pagedEnvelope(const []));
    await pump(tester);

    expect(
      tester.widget<MuStateDisplay>(find.byType(MuStateDisplay)).variant,
      MuStateVariant.noTasks,
    );
    expect(find.text('No task requests yet'), findsOneWidget);

    await tapChip(tester, 'Rejected');
    expect(
      tester.widget<MuStateDisplay>(find.byType(MuStateDisplay)).variant,
      MuStateVariant.noResults,
    );
    expect(find.text('No tasks match'), findsOneWidget);
  });
}
