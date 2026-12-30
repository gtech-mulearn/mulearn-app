import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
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

  testWidgets('each status has its own icon and colour', (tester) async {
    final looks = [
      ('pending', false, LucideIcons.clock, MuFeedTone.pending),
      ('changes_requested', false, LucideIcons.pencil, MuFeedTone.problem),
      ('rejected', false, LucideIcons.x, MuFeedTone.problem),
      ('approved', true, LucideIcons.check, MuFeedTone.done),
      ('approved', false, LucideIcons.pause, MuFeedTone.neutral),
    ];
    adapter.routes['GET $_tasks'] = (_) => FakeResponse(
      200,
      pagedEnvelope([
        for (final (i, (status, active, _, _)) in looks.indexed)
          row({'id': 't-$i', 'approval_status': status, 'active': active}),
      ]),
    );
    await pump(tester);

    expect(
      [
        for (final look in tester.widgetList<MuFeedIcon>(
          find.byType(MuFeedIcon),
        ))
          (look.icon, look.tone),
      ],
      [for (final (_, _, icon, tone) in looks) (icon, tone)],
    );
    // Approved, then switched off: not shown as live.
    expect(
      find.text('Approved, inactive · #task-1 · Web Development'),
      findsOneWidget,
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

  testWidgets('search and status go together, whichever comes first', (
    tester,
  ) async {
    await pump(tester);
    for (final (search, chip, status) in [
      ('git', 'Rejected', 'rejected'),
      ('docker', 'Approved', 'approved'),
    ]) {
      await tester.enterText(find.byType(TextField), search);
      await tester.pump(const Duration(seconds: 1));
      await settleMentor(tester);
      await tapChip(tester, chip);

      expect(queriesTo(adapter, _tasks).last, {
        'pageIndex': '1',
        'perPage': '20',
        'sortBy': '-created_at',
        'search': search,
        'approval_status': status,
      });
    }
  });

  group('back from a task', () {
    const task = '${_tasks}task-1/';
    final recorded =
        loadFixtureResponse('serializer/mentor_task_detail')!
            as Map<String, dynamic>;

    Future<void> openAndReturn(WidgetTester tester) async {
      await pump(tester);
      await tester.tap(find.text('Task 1'));
      await settleMentor(tester);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
    }

    testWidgets('that didn’t change, the list stays as it was', (tester) async {
      adapter.routes['GET $task'] = (_) =>
          FakeResponse(200, okEnvelope(recorded));
      await openAndReturn(tester);

      expect(find.text('Task 1'), findsOneWidget);
      expect(queriesTo(adapter, _tasks), hasLength(1));
    });

    testWidgets('that could not load, the list stays as it was', (
      tester,
    ) async {
      adapter.routes['GET $task'] = (_) => const FakeResponse(-1, null);
      await openAndReturn(tester);

      expect(find.text('Task 1'), findsOneWidget);
      expect(queriesTo(adapter, _tasks), hasLength(1));
    });

    testWidgets('that was approved meanwhile, the list says so too', (
      tester,
    ) async {
      final approved = {'approval_status': 'approved', 'active': true};
      adapter.routes['GET $task'] = (_) {
        adapter.routes['GET $_tasks'] = (_) =>
            FakeResponse(200, pagedEnvelope([row(approved)]));
        return FakeResponse(200, okEnvelope({...recorded, ...approved}));
      };
      await openAndReturn(tester);

      expect(queriesTo(adapter, _tasks), hasLength(2));
      expect(find.text('Approved · #task-1 · Web Development'), findsOneWidget);
    });

    testWidgets('that is gone, it is off the list too', (tester) async {
      adapter.routes['GET $task'] = (_) {
        adapter.routes['GET $_tasks'] = (_) =>
            FakeResponse(200, pagedEnvelope(const []));
        return FakeResponse(400, loadFixture('serializer/mentor_task_missing'));
      };
      await openAndReturn(tester);

      expect(queriesTo(adapter, _tasks), hasLength(2));
      expect(find.text('Task 1'), findsNothing);
    });
  });

  // The list is kept for two minutes after it was open.
  testWidgets('opened from the hub, it is as new as the hub’s number', (
    tester,
  ) async {
    var status = 'pending';
    adapter.routes['GET $_tasks'] = (o) {
      final asked = o.uri.queryParameters['approval_status'];
      return FakeResponse(
        200,
        pagedEnvelope([
          if (asked == null || asked == status)
            row({'approval_status': status}),
        ]),
      );
    };
    final router = await pumpMentor(tester, adapter, '/mentor');
    await tester.tap(find.text('Task requests'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Awaiting approval ·'), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();

    status = 'changes_requested';
    await tester.fling(
      find.text('Mentor workspace'),
      const Offset(0, 1500),
      1000,
    );
    await tester.pumpAndSettle();
    expect(find.text('1 to change'), findsOneWidget);
    await tester.tap(find.text('Task requests'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Changes requested ·'), findsOneWidget);
  });

  testWidgets('scrolling to the end adds the next page', (tester) async {
    adapter.routes['GET $_tasks'] = (o) {
      final first = o.uri.queryParameters['pageIndex'] == '1';
      final body = pagedEnvelope([
        for (var i = first ? 1 : 21; i <= (first ? 20 : 22); i++)
          row({'id': 't-$i', 'title': 'Task no. $i'}),
      ], isNext: first);
      final page = body['response'] as Map<String, dynamic>;
      (page['pagination'] as Map<String, dynamic>)['count'] = 22;
      return FakeResponse(200, body);
    };
    await pump(tester);
    expect(
      find.text('22 tasks'),
      findsOneWidget,
      reason: 'all there are, not the 20 loaded',
    );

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

  testWidgets('a refresh while the next page loads keeps the tasks on '
      'screen', (tester) async {
    // Three tasks end above the fold, so page 2 is asked for at once. It
    // and everything after it wait for [replies].
    final replies = Completer<void>();
    adapter.routes['GET $_tasks'] = (o) {
      adapter.holds['GET $_tasks'] = replies.future;
      final first = o.uri.queryParameters['pageIndex'] == '1';
      return FakeResponse(
        200,
        pagedEnvelope([
          for (var i = first ? 1 : 4; i <= (first ? 3 : 6); i++)
            row({'id': 't-$i', 'title': 'Task no. $i'}),
        ], isNext: first),
      );
    };
    await pump(tester);
    await tester.fling(find.text('Task no. 1'), const Offset(0, 500), 1000);
    await tester.pump(const Duration(seconds: 1));
    await settleMentor(tester);

    expect(queriesTo(adapter, _tasks).map((q) => q['pageIndex']), [
      '1',
      '2',
      '1',
    ]);
    expect(find.text('Task no. 1'), findsOneWidget);

    replies.complete();
    await tester.pump(const Duration(seconds: 1));
    await settleMentor(tester);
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
    expect(find.text('0 tasks'), findsNothing);

    await tapChip(tester, 'Rejected');
    expect(
      tester.widget<MuStateDisplay>(find.byType(MuStateDisplay)).variant,
      MuStateVariant.noResults,
    );
    expect(find.text('No tasks match'), findsOneWidget);
  });
}
