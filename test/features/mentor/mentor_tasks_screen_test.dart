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

  /// Answers from [stored] like the backend: by status and search.
  void serveStored(List<Map<String, dynamic>> stored) =>
      adapter.routes['GET $_tasks'] = (o) {
        final asked = o.uri.queryParameters;
        final (status, search) = (asked['approval_status'], asked['search']);
        return FakeResponse(
          200,
          pagedEnvelope([
            for (final task in stored)
              if ((status == null || task['approval_status'] == status) &&
                  '${task['title']}'.contains(search ?? ''))
                task,
          ]),
        );
      };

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

  Future<void> search(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.pump(const Duration(seconds: 1));
    await settleMentor(tester);
  }

  bool selected(WidgetTester tester, String chip) => tester
      .widget<MuFilterChip>(
        find.widgetWithText(MuFilterChip, chip, skipOffstage: false),
      )
      .selected;

  Future<void> scrollDown(WidgetTester tester) async {
    await tester.fling(
      find.byType(MuFeedRow).at(3),
      const Offset(0, -900),
      3000,
    );
    await tester.pumpAndSettle();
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
    expect(
      tester
          .widgetList<MuFeedRow>(find.byType(MuFeedRow))
          .map((row) => row.divider),
      [true, true, true, false],
      reason: 'a line between the tasks, none under the last',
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
    for (final (text, chip, status) in [
      ('git', 'Rejected', 'rejected'),
      ('docker', 'Approved', 'approved'),
    ]) {
      await search(tester, text);
      await tapChip(tester, chip);

      expect(queriesTo(adapter, _tasks).last, {
        'pageIndex': '1',
        'perPage': '20',
        'sortBy': '-created_at',
        'search': text,
        'approval_status': status,
      });
    }
  });

  testWidgets('the keyboard’s search key searches at once', (tester) async {
    await pump(tester);
    await tester.enterText(find.byType(TextField), 'git');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    // Together shorter than the pause a search otherwise waits for.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(queriesTo(adapter, _tasks).last, containsPair('search', 'git'));
    await settleMentor(tester);
  });

  testWidgets('leaving while a search waits for more letters does no harm', (
    tester,
  ) async {
    final router = await pumpMentor(tester, adapter, '/mentor');
    await tester.tap(find.text('Task requests'));
    await settleMentor(tester);
    await tester.enterText(find.byType(TextField), 'git');
    router.pop();
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));

    expect(tester.takeException(), isNull);
  });

  testWidgets('another status starts at its first task', (tester) async {
    serveStored([
      for (final status in ['rejected', 'approved'])
        for (var i = 1; i <= 40; i++)
          row({
            'id': '$status-$i',
            'title': '$status no. $i',
            'approval_status': status,
          }),
    ]);
    await pump(tester);
    await tapChip(tester, 'Rejected');
    await tapChip(tester, 'Approved');
    await scrollDown(tester);
    expect(find.text('approved no. 1'), findsNothing);
    await tapChip(tester, 'Rejected');

    expect(find.text('rejected no. 1').hitTestable(), findsOneWidget);
  });

  group('a task just proposed', () {
    late List<Map<String, dynamic>> stored;

    setUp(() {
      stored = [
        for (var i = 1; i <= 40; i++)
          row({
            'id': 't-$i',
            'title': 'Old no. $i',
            'approval_status': i.isOdd ? 'rejected' : 'pending',
          }),
      ];
      serveStored(stored);
      serveTaskChoices(adapter);
      adapter.routes['POST $_tasks'] = (o) {
        final title = (o.data as Map)['title'];
        stored.insert(0, row({'id': 'new', 'title': title}));
        return FakeResponse(200, loadFixture('serializer/mentor_task_created'));
      };
    });

    Future<void> openForm(WidgetTester tester) async {
      await tester.tap(find.widgetWithText(MuButton, 'New task request'));
      await settleMentor(tester);
    }

    Future<void> propose(WidgetTester tester) async {
      await openForm(tester);
      for (final (label, text) in [
        ('Title', 'Brand new'),
        ('Hashtag', '#brand-new'),
      ]) {
        await tester.enterText(find.widgetWithText(MuTextField, label), text);
      }
      await tester.tap(find.widgetWithText(MuSelectField, 'Type'));
      await settleMentor(tester);
      await tester.tap(find.text('Project').last);
      await settleMentor(tester);
      await tester.tap(find.widgetWithText(MuButton, 'Send for approval'));
      await settleMentor(tester);
      // Its message has gone by then.
      await tester.pump(const Duration(seconds: 5));
    }

    final proposed = find.text('Brand new').hitTestable();

    testWidgets('shows although the list was narrowed down', (tester) async {
      await pump(tester);
      await tapChip(tester, 'Rejected');
      await search(tester, 'no. 3');
      final asked = queriesTo(adapter, _tasks).length;
      await propose(tester);

      expect(proposed, findsOneWidget);
      expect(selected(tester, 'All'), isTrue);
      expect(find.text('no. 3'), findsNothing, reason: 'the search is empty');
      expect(find.text('41 tasks'), findsOneWidget);
      expect(
        queriesTo(adapter, _tasks).skip(asked).where((q) => q.length == 3),
        hasLength(1),
        reason: 'the whole list is loaded once',
      );

      // The same search works again.
      await search(tester, 'no. 3');
      expect(proposed, findsNothing);
      expect(find.text('Old no. 3'), findsOneWidget);
    });

    testWidgets('shows where tasks await approval, if that was open', (
      tester,
    ) async {
      await pump(tester);
      await tapChip(tester, 'Awaiting approval');
      await propose(tester);

      expect(proposed, findsOneWidget);
      expect(selected(tester, 'Awaiting approval'), isTrue);
    });

    testWidgets('shows although the list was scrolled down', (tester) async {
      await pump(tester);
      await scrollDown(tester);
      expect(find.text('Old no. 1'), findsNothing);
      await propose(tester);

      expect(proposed, findsOneWidget);
    });

    testWidgets('that the list still loads: a loader rather than the tasks '
        'without it', (tester) async {
      await pump(tester);
      expect(find.text('Old no. 1'), findsOneWidget);
      final reply = Completer<void>();
      adapter.holds['GET $_tasks'] = reply.future;
      await propose(tester);
      expect(find.byType(MuDotsLoader), findsOneWidget);
      expect(find.text('Old no. 1'), findsNothing);

      reply.complete();
      await settleMentor(tester);
      expect(proposed, findsOneWidget);
      expect(find.text('Old no. 1'), findsOneWidget);
    });

    testWidgets('is the first one ever: shows too', (tester) async {
      stored.clear();
      await pump(tester);
      expect(find.text('No task requests yet'), findsOneWidget);
      await propose(tester);

      expect(proposed, findsOneWidget);
      expect(find.text('1 task'), findsOneWidget);
    });

    testWidgets('that the list can’t load: it says so rather than leave it '
        'out', (tester) async {
      await pump(tester);
      final served = adapter.routes['GET $_tasks']!;
      final created = adapter.routes['POST $_tasks']!;
      adapter.routes['POST $_tasks'] = (o) {
        adapter.routes['GET $_tasks'] = (_) => const FakeResponse(-1, null);
        return created(o);
      };
      await propose(tester);
      expect(find.text('Old no. 1'), findsNothing);

      adapter.routes['GET $_tasks'] = served;
      await tester.tap(find.widgetWithText(MuButton, 'Retry'));
      await settleMentor(tester);
      expect(proposed, findsOneWidget);
    });

    testWidgets('and another status can’t load: its retry shows that it '
        'loads', (tester) async {
      await pump(tester);
      await propose(tester);
      final served = adapter.routes['GET $_tasks']!;
      adapter.routes['GET $_tasks'] = (_) => const FakeResponse(-1, null);
      await tapChip(tester, 'Rejected');

      adapter.routes['GET $_tasks'] = served;
      final reply = Completer<void>();
      adapter.holds['GET $_tasks'] = reply.future;
      await tester.tap(find.widgetWithText(MuButton, 'Retry'));
      await settleMentor(tester);
      expect(find.byType(MuDotsLoader), findsOneWidget);

      reply.complete();
      await settleMentor(tester);
      expect(find.text('Old no. 3'), findsOneWidget);
    });

    testWidgets('but not sent: the list stays as it was', (tester) async {
      await pump(tester);
      await tapChip(tester, 'Rejected');
      await search(tester, 'no. 3');
      final asked = queriesTo(adapter, _tasks).length;
      await openForm(tester);
      await tester.tap(find.byTooltip('Back'));
      await settleMentor(tester);

      expect(find.text('no. 3'), findsOneWidget);
      expect(selected(tester, 'Rejected'), isTrue);
      expect(queriesTo(adapter, _tasks), hasLength(asked));
    });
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

    testWidgets('and into it again, it is loaded again', (tester) async {
      adapter.routes['GET $task'] = (_) =>
          FakeResponse(200, okEnvelope(recorded));
      await openAndReturn(tester);
      adapter.routes['GET $task'] = (_) =>
          FakeResponse(200, okEnvelope({...recorded, 'title': 'Edited'}));
      await tester.tap(find.text('Task 1'));
      await settleMentor(tester);

      expect(find.text('Edited'), findsOneWidget);
    });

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

    testWidgets('that changed meanwhile, it says so among those of its status '
        'before they have loaded again', (tester) async {
      serveStored([row()]);
      adapter.routes['GET $task'] = (_) =>
          FakeResponse(200, okEnvelope({...recorded, 'title': 'Edited'}));
      await pump(tester);
      await tapChip(tester, 'Awaiting approval');
      await tester.tap(find.text('Task 1'));
      await settleMentor(tester);
      adapter.holds['GET $_tasks'] = Completer<void>().future;
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      expect(find.text('Edited'), findsOneWidget);
      expect(find.text('Task 1'), findsNothing);
    });

    // Also when the list can't load again right then.
    FakeResponse offline(_) => const FakeResponse(-1, null);

    testWidgets('that was edited but can’t be loaded, no list shows it as it '
        'was', (tester) async {
      serveStored([row()]);
      serveTaskChoices(adapter);
      adapter
        ..routes['GET $task'] = ((_) => FakeResponse(200, okEnvelope(recorded)))
        ..routes['PUT $task'] = (_) {
          adapter.routes['GET $_tasks'] = offline;
          adapter.routes['GET $task'] = offline;
          return FakeResponse(
            200,
            loadFixture('serializer/mentor_task_updated'),
          );
        };
      await pump(tester);
      await tapChip(tester, 'Awaiting approval');
      await tester.tap(find.text('Task 1'));
      await settleMentor(tester);
      await tester.tap(find.byTooltip('Edit task'));
      await settleMentor(tester);
      await tester.enterText(find.widgetWithText(MuTextField, 'Title'), 'Mine');
      await tester.tap(find.widgetWithText(MuButton, 'Save changes'));
      await settleMentor(tester);
      await tester.pump(const Duration(seconds: 5));
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      expect(find.byType(MuFeedRow), findsNothing);
      expect(find.text('Retry'), findsOneWidget);
    });

    testWidgets('that is gone, it is off the list too', (tester) async {
      adapter.routes['GET $task'] = (_) {
        adapter.routes['GET $_tasks'] = offline;
        return FakeResponse(400, loadFixture('serializer/mentor_task_missing'));
      };
      await openAndReturn(tester);

      expect(queriesTo(adapter, _tasks), hasLength(2));
      expect(find.text('Task 1'), findsNothing);
      expect(find.text('Task 2'), findsOneWidget);
      expect(find.text('3 tasks'), findsOneWidget);
    });

    for (final only in [false, true]) {
      testWidgets('that was deleted there, it is off the list too'
          '${only ? ', which is empty then' : ''}', (tester) async {
        if (only) serveStored([row()]);
        adapter.routes['GET $task'] = (_) =>
            FakeResponse(200, okEnvelope(recorded));
        adapter.routes['DELETE $task'] = (_) {
          adapter.routes['GET $_tasks'] = offline;
          return FakeResponse(200, okEnvelope(<String, dynamic>{}));
        };
        await pump(tester);
        await tester.tap(find.text('Task 1'));
        await settleMentor(tester);
        await tester.tap(find.byTooltip('Delete task'));
        await settleMentor(tester);
        await tester.tap(find.widgetWithText(MuButton, 'Delete'));
        await settleMentor(tester);

        expect(find.text('Task 1'), findsNothing);
        expect(find.text('3 tasks'), only ? findsNothing : findsOneWidget);
        expect(find.text('0 tasks'), findsNothing);
        expect(
          find.text('No task requests yet'),
          only ? findsOneWidget : findsNothing,
        );
        expect(queriesTo(adapter, _tasks), hasLength(2));
        await tester.pump(const Duration(seconds: 5));
      });
    }
  });

  // The list is kept for two minutes after it was open, and the hub stays
  // open under it.
  testWidgets('the list and the hub’s number are never older than each '
      'other', (tester) async {
    void review(String status) => serveStored([
      row({'approval_status': status}),
    ]);
    review('pending');
    final router = await pumpMentor(tester, adapter, '/mentor');
    expect(find.text('1 awaiting approval'), findsOneWidget);

    // Reviewed while the hub was open: the list says so, and then the hub.
    review('changes_requested');
    await tester.tap(find.text('Task requests'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Changes requested ·'), findsOneWidget);
    final asked = queriesTo(adapter, _tasks).length;
    router.pop();
    await tester.pumpAndSettle();
    expect(find.text('1 to change'), findsOneWidget);
    expect(
      queriesTo(adapter, _tasks),
      hasLength(asked + 3),
      reason: 'each of its three numbers once',
    );

    // Reviewed again: the hub says so, and then the list.
    review('rejected');
    await tester.fling(
      find.text('Mentor workspace'),
      const Offset(0, 1500),
      1000,
    );
    await tester.pumpAndSettle();
    expect(find.text('1 to change'), findsNothing);
    await tester.tap(find.text('Task requests'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Rejected ·'), findsOneWidget);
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
    final reply = Completer<void>();
    adapter.holds['GET $_tasks'] = reply.future;
    await tester.tap(find.widgetWithText(MuButton, 'Retry'));
    await settleMentor(tester);
    expect(find.byType(MuDotsLoader), findsOneWidget, reason: 'it is trying');

    reply.complete();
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

    await tapChip(tester, 'All');
    await search(tester, 'git');
    expect(find.text('No tasks match'), findsOneWidget);
  });
}
