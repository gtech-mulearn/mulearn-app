import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/mentor_task_form_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'mentor_test_support.dart';

const _tasks = '$mentorBase/tasks/';
const _task = '${_tasks}task-1/';
const _groups = '$mentorBase/tasks/ig-dropdown/';
const _webDevelopment = '4ff0a5e5-d1ef-44dd-ac13-9a2f9e7717e3';

/// Proposing a task, and changing one that waits or was sent back.
void main() {
  late FakeHttpAdapter adapter;

  FakeResponse recorded(int status, String fixture) =>
      FakeResponse(status, loadFixture('serializer/$fixture'));

  /// The recorded task (waiting for approval) with [changes] applied.
  void serve([Map<String, dynamic> changes = const {}]) {
    final task = loadFixtureResponse('serializer/mentor_task_detail')!;
    adapter.routes['GET $_task'] = (_) => FakeResponse(
      200,
      okEnvelope({...task as Map<String, dynamic>, ...changes}),
    );
  }

  setUp(() {
    adapter = mentorAdapter();
    adapter.routes.addAll({
      'GET $_tasks': (_) => recorded(200, 'mentor_tasks'),
      'POST $_tasks': (_) => recorded(200, 'mentor_task_created'),
      'PUT $_task': (_) => recorded(200, 'mentor_task_updated'),
      'GET /api/v1/dashboard/task/task-types/': (_) =>
          recorded(200, 'mentor_task_types'),
      'GET /api/v1/dashboard/task/level/': (_) =>
          recorded(200, 'mentor_task_levels'),
      'GET /api/v1/dashboard/skill/dropdown/': (_) =>
          recorded(200, 'mentor_task_skills'),
    });
    serve();
  });

  List<Object?> sent(String method, String path) => [
    for (final RequestOptions r in adapter.requests)
      if (r.method == method && r.uri.path == path) r.data,
  ];

  Future<GoRouter> pump(WidgetTester tester, String at) =>
      pumpMentor(tester, adapter, at);

  Future<GoRouter> openNew(WidgetTester tester) =>
      pump(tester, '/mentor/tasks/new');

  /// Opens the edit form from the task's page, as a mentor does.
  Future<void> openEdit(WidgetTester tester) async {
    await pump(tester, '/mentor/tasks/task-1');
    final edit = find.byTooltip('Edit task');
    await tester.tap(
      edit.evaluate().isEmpty
          ? find.widgetWithText(MuButton, 'Edit and send again')
          : edit,
    );
    await settleMentor(tester);
  }

  Finder field(String label) => find.widgetWithText(MuTextField, label);

  String typed(WidgetTester tester, String label) => tester
      .widget<EditableText>(
        find.descendant(of: field(label), matching: find.byType(EditableText)),
      )
      .controller
      .text;

  Future<void> type(WidgetTester tester, String label, String text) async {
    await tester.ensureVisible(field(label));
    await tester.enterText(field(label), text);
    await tester.pump();
  }

  Finder select(String label) => find.widgetWithText(MuSelectField, label);

  Future<void> pick(WidgetTester tester, String label, String option) async {
    await tester.ensureVisible(select(label));
    await tester.tap(select(label));
    await settleMentor(tester);
    await tester.tap(find.text(option).last);
    await settleMentor(tester);
  }

  Future<void> tapButton(WidgetTester tester, String label) async {
    await tester.tap(find.widgetWithText(MuButton, label));
    await settleMentor(tester);
  }

  /// Lets a shown toast go, so it leaves no timer behind.
  Future<void> endToast(WidgetTester tester) =>
      tester.pump(const Duration(seconds: 5));

  Future<void> fillRequired(WidgetTester tester) async {
    await type(tester, 'Title', 'Intro to Git');
    await type(tester, 'Hashtag', '#intro-to-git');
    await pick(tester, 'Type', 'Project');
  }

  group('a new task', () {
    testWidgets('starts with the dashboard’s values and the only group', (
      tester,
    ) async {
      await openNew(tester);

      expect(typed(tester, 'Karma'), '100');
      expect(typed(tester, 'Usage count'), '1');
      for (final (label, value) in [
        ('Interest group', 'Web Development'),
        ('Type', 'Pick a type'),
        ('Level (optional)', 'No level'),
      ]) {
        expect(
          find.descendant(of: select(label), matching: find.text(value)),
          findsOneWidget,
          reason: label,
        );
      }
      expect(
        find.text('An admin approves it before learners see it.'),
        findsOneWidget,
      );
    });

    testWidgets('is sent as filled in, and is on the list after that', (
      tester,
    ) async {
      await pump(tester, '/mentor/tasks');
      await tapButton(tester, 'New task request');

      await type(tester, 'Title', ' Intro to Git ');
      await type(tester, 'Hashtag', 'intro-to-git');
      await type(
        tester,
        'Description (optional)',
        'Make a repo.\nShare the link.',
      );
      await pick(tester, 'Type', 'Project');
      await pick(tester, 'Level (optional)', 'Level 2');
      await tester.tap(
        find.widgetWithText(MuMultiSelectField, 'Skills (optional)'),
      );
      await settleMentor(tester);
      await tester.tap(find.text('Dart').last);
      await settleMentor(tester);
      await tester.tap(find.textContaining('Done').last);
      await settleMentor(tester);
      await type(tester, 'Karma', '50');
      await type(tester, 'Usage count', '3');
      final listed = sent('GET', _tasks).length;
      await tapButton(tester, 'Send for approval');

      expect(sent('POST', _tasks), [
        {
          'title': 'Intro to Git',
          'hashtag': '#intro-to-git',
          'description': 'Make a repo.\nShare the link.',
          'karma': 50,
          'usage_count': 3,
          'ig': _webDevelopment,
          'type': 'type-project',
          'level': 'lvl-2',
          'skill_ids': ['skill-dart'],
        },
      ]);
      expect(find.text('Task submitted for approval.'), findsOneWidget);
      expect(find.byType(MentorTaskFormScreen), findsNothing);
      expect(sent('GET', _tasks), hasLength(listed + 1));
      await endToast(tester);
    });

    testWidgets('is counted on the hub right after it is sent', (tester) async {
      adapter.routes['GET $_tasks'] = (o) {
        final waiting = sent('POST', _tasks).length;
        final status = o.uri.queryParameters['approval_status'];
        final body = pagedEnvelope(const []);
        final page = (body['response'] as Map)['pagination'] as Map;
        page['count'] = status == null || status == 'pending' ? waiting : 0;
        return FakeResponse(200, body);
      };
      final router = await pump(tester, '/mentor');
      expect(find.text('1 in review'), findsNothing);

      await tester.tap(find.text('Task requests'));
      await settleMentor(tester);
      await tapButton(tester, 'New task request');
      await fillRequired(tester);
      await tapButton(tester, 'Send for approval');
      await endToast(tester);
      router.pop();
      await settleMentor(tester);
      await tester.pump(const Duration(seconds: 1));

      expect(find.text('1 in review'), findsOneWidget);
    });

    testWidgets('opened by link, it goes to the list afterwards', (
      tester,
    ) async {
      final router = await openNew(tester);
      await fillRequired(tester);
      await tapButton(tester, 'Send for approval');

      expect(router.state.uri.path, '/mentor/tasks');
      await endToast(tester);
    });

    testWidgets('is not sent while something is missing', (tester) async {
      await openNew(tester);
      await type(tester, 'Karma', '');
      await tapButton(tester, 'Send for approval');

      for (final (label, error) in [
        ('Title', 'Add a title.'),
        ('Hashtag', 'Add a hashtag.'),
        ('Karma', 'Add the karma.'),
      ]) {
        expect(
          find.descendant(of: field(label), matching: find.text(error)),
          findsOneWidget,
          reason: label,
        );
      }
      expect(
        find.descendant(
          of: select('Type'),
          matching: find.text('Pick a type.'),
        ),
        findsOneWidget,
      );
      expect(sent('POST', _tasks), isEmpty);

      await pick(tester, 'Type', 'Course');
      expect(find.text('Pick a type.'), findsNothing);
      expect(find.text('Add a title.'), findsOneWidget);
    });

    testWidgets('the first problem is brought into view', (tester) async {
      await openNew(tester);
      tester.view.physicalSize = const Size(1080, 1920);
      await tester.pump();
      await tester.ensureVisible(field('Usage count'));
      await tester.pump();
      expect(field('Title').hitTestable(), findsNothing);

      await tapButton(tester, 'Send for approval');

      expect(field('Title').hitTestable(), findsOneWidget);
      expect(find.text('Add a title.').hitTestable(), findsOneWidget);
    });

    testWidgets('a hashtag that is taken says so until it is changed', (
      tester,
    ) async {
      adapter.routes['POST $_tasks'] = (_) =>
          recorded(400, 'mentor_task_hashtag_taken');
      await openNew(tester);
      await fillRequired(tester);
      final taken = find.text('A task with this hashtag already exists.');

      for (final hashtag in ['#intro-to-git', '#git-intro']) {
        await type(tester, 'Hashtag', hashtag);
        expect(taken, findsNothing);
        await tapButton(tester, 'Send for approval');
        expect(
          find.descendant(of: field('Hashtag'), matching: taken),
          findsOneWidget,
          reason: 'also when the second one is taken too',
        );
      }
      expect(find.byType(MuToast), findsNothing);
      expect(typed(tester, 'Title'), 'Intro to Git');
    });

    testWidgets('every refused field says why in its own place', (
      tester,
    ) async {
      adapter.routes['POST $_tasks'] = (_) =>
          recorded(400, 'mentor_task_invalid');
      await openNew(tester);
      await fillRequired(tester);
      await tapButton(tester, 'Send for approval');

      for (final (place, error) in [
        (field('Hashtag'), "hashtag must start with '#'"),
        (field('Title'), 'Value contains disallowed HTML/script content.'),
        (
          field('Description (optional)'),
          'Value contains disallowed HTML/script content.',
        ),
        (
          select('Interest group'),
          'You are not assigned as a mentor for this Interest Group.',
        ),
        (
          select('Level (optional)'),
          'Invalid pk "nope" - object does not exist.',
        ),
        (select('Type'), 'Invalid pk "nope" - object does not exist.'),
      ]) {
        expect(
          find.descendant(of: place, matching: find.text(error)),
          findsOneWidget,
        );
      }
    });

    for (final (what, reply, message) in [
      (
        'a deactivated mentor',
        () => recorded(403, 'mentor_task_deactivated'),
        'Your mentor account is deactivated. Please contact an administrator.',
      ),
      (
        'a lost connection',
        () => const FakeResponse(-1, null),
        'Could not reach the server. Check your connection.',
      ),
    ]) {
      testWidgets('$what is told so and keeps what was filled in', (
        tester,
      ) async {
        adapter.routes['POST $_tasks'] = (_) => reply();
        await openNew(tester);
        await fillRequired(tester);
        await tapButton(tester, 'Send for approval');

        expect(find.textContaining(message), findsOneWidget);
        expect(typed(tester, 'Title'), 'Intro to Git');
        await endToast(tester);

        adapter.routes['POST $_tasks'] = (_) =>
            recorded(200, 'mentor_task_created');
        await tapButton(tester, 'Send for approval');
        expect(find.text('Task submitted for approval.'), findsOneWidget);
        await endToast(tester);
      });
    }

    testWidgets('a second tap while it is on its way sends nothing more', (
      tester,
    ) async {
      final reply = Completer<void>();
      adapter.holds['POST $_tasks'] = reply.future;
      await openNew(tester);
      await fillRequired(tester);
      await tapButton(tester, 'Send for approval');

      expect(find.text('Sending…'), findsOneWidget);
      await tester.tap(find.byType(MuButton).last);
      await settleMentor(tester);
      expect(sent('POST', _tasks), hasLength(1));

      reply.complete();
      await settleMentor(tester);
      expect(find.byType(MentorTaskFormScreen), findsNothing);
      await endToast(tester);
    });

    testWidgets('needs an interest group: without one it says how to get it', (
      tester,
    ) async {
      adapter.routes['GET $_groups'] = (_) =>
          FakeResponse(200, okEnvelope(const <Object>[]));
      await openNew(tester);

      expect(
        find.text('You don’t mentor an interest group yet'),
        findsOneWidget,
      );
      expect(find.widgetWithText(MuButton, 'Send for approval'), findsNothing);
      expect(
        find.widgetWithText(MuButton, 'Your applications'),
        findsOneWidget,
      );

      // Linked meanwhile: pulling down finds the group.
      adapter.routes['GET $_groups'] = (_) =>
          FakeResponse(200, loadFixture('dev/mentor_ig_dropdown'));
      await tester.fling(
        find.text('You don’t mentor an interest group yet'),
        const Offset(0, 400),
        1000,
      );
      await tester.pump(const Duration(seconds: 1));
      await settleMentor(tester);
      expect(
        find.widgetWithText(MuButton, 'Send for approval'),
        findsOneWidget,
      );
    });

    testWidgets('a failed load offers a retry', (tester) async {
      adapter.routes['GET $_groups'] = (_) => const FakeResponse(-1, null);
      await openNew(tester);

      adapter.routes['GET $_groups'] = (_) =>
          FakeResponse(200, loadFixture('dev/mentor_ig_dropdown'));
      await tapButton(tester, 'Retry');

      expect(field('Title'), findsOneWidget);
    });
  });

  group('leaving with something filled in', () {
    Future<void> goBack(WidgetTester tester) async {
      await tester.binding.handlePopRoute();
      await settleMentor(tester);
    }

    for (final (what, change) in [
      ('typed', (WidgetTester t) => type(t, 'Title', 'Intro to Git')),
      ('picked', (WidgetTester t) => pick(t, 'Type', 'Project')),
    ]) {
      testWidgets('asks first when something was $what', (tester) async {
        await pump(tester, '/mentor/tasks');
        await tapButton(tester, 'New task request');
        await change(tester);
        await goBack(tester);

        expect(find.text('Discard your changes?'), findsOneWidget);
        await tapButton(tester, 'Keep editing');
        expect(find.byType(MentorTaskFormScreen), findsOneWidget);

        await goBack(tester);
        await tapButton(tester, 'Discard');
        await tester.pump(const Duration(seconds: 1));
        expect(find.byType(MentorTaskFormScreen), findsNothing);
      });
    }

    testWidgets('does not ask when nothing was', (tester) async {
      await pump(tester, '/mentor/tasks');
      await tapButton(tester, 'New task request');
      await goBack(tester);
      await tester.pump(const Duration(seconds: 1));

      expect(find.text('Discard your changes?'), findsNothing);
      expect(find.byType(MentorTaskFormScreen), findsNothing);
    });
  });

  group('changing a task', () {
    testWidgets('starts with the task and sends only what changed', (
      tester,
    ) async {
      await openEdit(tester);

      expect(typed(tester, 'Title'), 'Task 1');
      expect(typed(tester, 'Hashtag'), '#task-1');
      expect(
        typed(tester, 'Description (optional)'),
        'First line.\n\nSecond line.',
      );
      expect(typed(tester, 'Karma'), '10');
      expect(typed(tester, 'Usage count'), '1');
      for (final (label, value) in [
        ('Interest group', 'Web Development'),
        ('Type', 'Course'),
        ('Level (optional)', 'Level 2'),
      ]) {
        expect(
          find.descendant(of: select(label), matching: find.text(value)),
          findsOneWidget,
          reason: label,
        );
      }
      expect(find.text('Flutter'), findsOneWidget);

      await type(tester, 'Karma', '25');
      serve({'karma': 25});
      await tapButton(tester, 'Save changes');

      expect(sent('PUT', _task), [
        {'karma': 25},
      ]);
      expect(
        find.text('Task updated and re-submitted for approval.'),
        findsOneWidget,
      );
      expect(find.byType(MentorTaskFormScreen), findsNothing);
      expect(
        find.widgetWithText(MuPill, '25 karma'),
        findsOneWidget,
        reason: 'the task’s page shows the change',
      );
      await endToast(tester);
    });

    testWidgets('the level and the skills can be taken off', (tester) async {
      await openEdit(tester);
      await pick(tester, 'Level (optional)', 'No level');
      await tester.tap(
        find.widgetWithText(MuMultiSelectField, 'Skills (optional)'),
      );
      await settleMentor(tester);
      await tester.tap(find.text('Flutter').last);
      await settleMentor(tester);
      await tester.tap(find.textContaining('Done').last);
      await settleMentor(tester);
      await tapButton(tester, 'Save changes');

      expect(sent('PUT', _task), [
        {'level': null, 'skill_ids': <Object>[]},
      ]);
      await endToast(tester);
    });

    testWidgets('a waiting task with nothing changed is not sent', (
      tester,
    ) async {
      await openEdit(tester);
      await tapButton(tester, 'Save changes');

      expect(sent('PUT', _task), isEmpty);
      expect(find.byType(MentorTaskFormScreen), findsNothing);
    });

    testWidgets('a group the mentor has left stays, and is not sent', (
      tester,
    ) async {
      serve({'ig': 'Cyber Security'});
      await openEdit(tester);
      expect(
        find.descendant(
          of: select('Interest group'),
          matching: find.text('Cyber Security'),
        ),
        findsOneWidget,
      );

      await type(tester, 'Title', 'Task one');
      await tapButton(tester, 'Save changes');
      expect(sent('PUT', _task), [
        {'title': 'Task one'},
      ]);
      await endToast(tester);
    });

    testWidgets('a mentor without any group can still change their task', (
      tester,
    ) async {
      adapter.routes['GET $_groups'] = (_) =>
          FakeResponse(200, okEnvelope(const <Object>[]));
      await openEdit(tester);

      expect(field('Title'), findsOneWidget);
    });

    testWidgets('a task that is gone says so when it is saved', (tester) async {
      await openEdit(tester);
      await type(tester, 'Karma', '25');
      adapter.routes['PUT $_task'] = adapter.routes['GET $_task'] = (_) =>
          recorded(400, 'mentor_task_missing');
      await tapButton(tester, 'Save changes');

      expect(find.text('Task not found.'), findsOneWidget);
      expect(typed(tester, 'Karma'), '25');
      await endToast(tester);
    });

    testWidgets('opened by link, it goes to the task afterwards', (
      tester,
    ) async {
      final router = await pump(tester, '/mentor/tasks/task-1/edit');
      await type(tester, 'Karma', '25');
      await tapButton(tester, 'Save changes');

      expect(router.state.uri.path, '/mentor/tasks/task-1');
      await endToast(tester);
    });

    testWidgets('a failed load offers a retry', (tester) async {
      adapter.routes['GET $_task'] = (_) => const FakeResponse(-1, null);
      await pump(tester, '/mentor/tasks/task-1/edit');

      serve();
      await tapButton(tester, 'Retry');
      expect(typed(tester, 'Title'), 'Task 1');
    });
  });

  group('a task that was sent back', () {
    for (final (status, heading) in [
      ('changes_requested', 'What to change'),
      ('rejected', 'Why it was rejected'),
    ]) {
      testWidgets('$status: shows the reviewer’s note and can go again as it '
          'is', (tester) async {
        serve({
          'approval_status': status,
          'rejection_reason': 'Add clear steps.',
          'reviewed_at': '2026-12-06T09:30:00Z',
        });
        await openEdit(tester);

        expect(find.text(heading), findsOneWidget);
        expect(find.text('Add clear steps.'), findsOneWidget);
        expect(
          find.text('It goes back to an admin for approval.'),
          findsOneWidget,
        );

        serve();
        await tapButton(tester, 'Send again');
        expect(sent('PUT', _task), [<String, dynamic>{}]);
        expect(find.byType(MentorTaskFormScreen), findsNothing);
        expect(
          find.widgetWithText(MuPill, 'Awaiting approval'),
          findsOneWidget,
        );
        await endToast(tester);
      });
    }

    testWidgets('waits again on the list too, loaded once more', (
      tester,
    ) async {
      final task =
          loadFixtureResponse('serializer/mentor_task_detail')!
              as Map<String, dynamic>;
      var status = 'changes_requested';
      adapter.routes.addAll({
        'GET $_tasks': (_) => FakeResponse(
          200,
          pagedEnvelope([
            {...task, 'approval_status': status},
          ]),
        ),
        'GET $_task': (_) =>
            FakeResponse(200, okEnvelope({...task, 'approval_status': status})),
        'PUT $_task': (_) {
          status = 'pending';
          return recorded(200, 'mentor_task_updated');
        },
      });
      await pump(tester, '/mentor/tasks');
      await tester.tap(find.text('Task 1'));
      await settleMentor(tester);
      await tapButton(tester, 'Edit and send again');
      await tapButton(tester, 'Send again');
      // The toast covers Back until it is gone.
      await endToast(tester);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      expect(
        find.text('Awaiting approval · #task-1 · Web Development'),
        findsOneWidget,
      );
      expect(sent('GET', _tasks), hasLength(2));
    });
  });
}
