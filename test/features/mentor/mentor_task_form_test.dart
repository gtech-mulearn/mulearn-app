import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/mentor_task_form_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/student_requests_screen.dart';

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
  FakeResponse taskWith(Map<String, dynamic> changes) {
    final task = loadFixtureResponse('serializer/mentor_task_detail')!;
    return FakeResponse(
      200,
      okEnvelope({...task as Map<String, dynamic>, ...changes}),
    );
  }

  void serve([Map<String, dynamic> changes = const {}]) =>
      adapter.routes['GET $_task'] = (_) => taskWith(changes);

  setUp(() {
    adapter = mentorAdapter();
    adapter.routes.addAll({
      'GET $_tasks': (_) => recorded(200, 'mentor_tasks'),
      'POST $_tasks': (_) => recorded(200, 'mentor_task_created'),
      'PUT $_task': (_) => recorded(200, 'mentor_task_updated'),
    });
    serveTaskChoices(adapter);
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
  Future<GoRouter> openEdit(WidgetTester tester) async {
    final router = await pump(tester, '/mentor/tasks/task-1');
    final edit = find.byTooltip('Edit task');
    await tester.tap(
      edit.evaluate().isEmpty
          ? find.widgetWithText(MuButton, 'Edit and send again')
          : edit,
    );
    await settleMentor(tester);
    return router;
  }

  Future<void> pressBack(WidgetTester tester) async {
    await tester.binding.handlePopRoute();
    await settleMentor(tester);
  }

  Finder field(String label) => find.widgetWithText(MuTextField, label);

  /// What a field says when someone else changed it too.
  final overtaken = find.text(
    'This changed while you were editing. Saving again replaces it.',
  );
  Finder overtakenIn(Finder field) =>
      find.descendant(of: field, matching: overtaken);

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

  /// What a picker shows as picked.
  Finder pickedIn(String label, String option) =>
      find.descendant(of: select(label), matching: find.text(option));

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

  /// Which of the nine fields take input now.
  List<bool> takingInput(WidgetTester tester) => [
    for (final field in tester.widgetList<MuTextField>(
      find.byType(MuTextField),
    ))
      field.enabled,
    for (final field in tester.widgetList<MuSelectField>(
      find.byType(MuSelectField),
    ))
      field.enabled,
    for (final field in tester.widgetList<MuMultiSelectField>(
      find.byType(MuMultiSelectField),
    ))
      field.enabled,
  ];

  group('a new task', () {
    testWidgets('starts with the dashboard’s values and the only group', (
      tester,
    ) async {
      await openNew(tester);

      expect(typed(tester, 'Karma'), '100');
      expect(typed(tester, 'Usage count'), '1');
      for (final (label, value) in [
        ('Interest group', 'Web Development'),
        ('Type', 'Select'),
        ('Level (optional)', 'No level'),
      ]) {
        expect(
          find.descendant(of: select(label), matching: find.text(value)),
          findsOneWidget,
          reason: label,
        );
      }
      for (final text in [
        'Learners start their Discord post with it.',
        'How many times one learner can earn it.',
        'A reviewer approves it before learners see it.',
      ]) {
        expect(find.text(text), findsOneWidget);
      }
    });

    testWidgets('takes 75 characters at most for the title and the hashtag, '
        'and only nine digits for the numbers', (tester) async {
      await openNew(tester);
      for (final (label, text, kept) in [
        ('Title', 'a' * 80, 'a' * 75),
        ('Hashtag', '#${'a' * 80}', '#${'a' * 74}'),
        ('Karma', '-1x0', '10'),
        ('Usage count', '-2.5', '25'),
        ('Karma', '1' * 20, '1' * 9),
        ('Usage count', '2' * 20, '2' * 9),
      ]) {
        await type(tester, label, text);
        expect(typed(tester, label), kept, reason: label);
      }
    });

    testWidgets('is sent as filled in, and the list is loaded again', (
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
      expect(find.text('1 awaiting approval'), findsNothing);

      await tester.tap(find.text('Task requests'));
      await settleMentor(tester);
      await tapButton(tester, 'New task request');
      await fillRequired(tester);
      await tapButton(tester, 'Send for approval');
      await endToast(tester);
      router.pop();
      await settleMentor(tester);
      await tester.pump(const Duration(seconds: 1));

      expect(find.text('1 awaiting approval'), findsOneWidget);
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
      await type(tester, 'Usage count', '');
      await tapButton(tester, 'Send for approval');

      for (final (label, error) in [
        ('Title', 'Add a title.'),
        ('Hashtag', 'Add a hashtag.'),
        ('Karma', 'Add the karma.'),
        ('Usage count', 'Add the usage count.'),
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

    testWidgets('the same mistake is told again when it is made again', (
      tester,
    ) async {
      final mistakes = [
        ('Title', '', 'Add a title.', 'Intro to Git'),
        ('Hashtag', '', 'Add a hashtag.', '#intro-to-git'),
        (
          'Description (optional)',
          'x' * 5001,
          'Use 5,000 characters at most.',
          'Share your repository.',
        ),
        ('Karma', '', 'Add the karma.', '50'),
        ('Usage count', '', 'Add the usage count.', '1'),
      ];
      await openNew(tester);
      for (final time in ['the first time', 'again']) {
        for (final (label, wrong, _, _) in mistakes) {
          await type(tester, label, wrong);
        }
        await tapButton(tester, 'Send for approval');
        for (final (label, _, error, right) in mistakes) {
          expect(find.text(error), findsOneWidget, reason: '$label, $time');
          await type(tester, label, right);
          expect(find.text(error), findsNothing, reason: '$label, $time');
        }
      }
      expect(sent('POST', _tasks), isEmpty);
    });

    for (final (how, motion) in [
      ('', true),
      (', at once without motion', false),
    ]) {
      testWidgets('the first problem is brought into view$how', (tester) async {
        tester.platformDispatcher.accessibilityFeaturesTestValue =
            FakeAccessibilityFeatures(disableAnimations: !motion);
        addTearDown(
          tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
        );
        await openNew(tester);
        tester.view.physicalSize = const Size(1080, 1920);
        await tester.pump();
        await tester.ensureVisible(field('Usage count'));
        await tester.pump();
        expect(field('Title').hitTestable(), findsNothing);

        await tester.tap(find.widgetWithText(MuButton, 'Send for approval'));
        await tester.pump();
        expect(
          field('Title').hitTestable(),
          motion ? findsNothing : findsOneWidget,
        );
        await settleMentor(tester);

        expect(field('Title').hitTestable(), findsOneWidget);
        expect(find.text('Add a title.').hitTestable(), findsOneWidget);
      });
    }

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
        expect(taken, findsOneWidget, reason: 'not in a message as well');
      }
      expect(typed(tester, 'Title'), 'Intro to Git');
    });

    testWidgets('every refused field says why in its own place', (
      tester,
    ) async {
      final refused = loadFixture('serializer/mentor_task_invalid');
      adapter.routes['POST $_tasks'] = (_) => FakeResponse(400, {
        ...refused,
        'message': {
          ...refused['message'] as Map<String, dynamic>,
          // The form never sends what these are about.
          'skill_ids': ['Expected a list of items but got type "str".'],
          'usage_count': ['A valid integer is required.', 'And more.'],
        },
      });
      await openNew(tester);
      await fillRequired(tester);
      await tapButton(tester, 'Send for approval');

      expect(find.text('And more.'), findsNothing, reason: 'one at a time');
      for (final (place, error) in [
        (field('Usage count'), 'A valid integer is required.'),
        (
          find.widgetWithText(MuMultiSelectField, 'Skills (optional)'),
          'Expected a list of items but got type "str".',
        ),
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

    testWidgets('a refused field that isn’t on the form is told in a message', (
      tester,
    ) async {
      adapter.routes['POST $_tasks'] = (_) => FakeResponse(400, {
        ...loadFixture('serializer/mentor_task_invalid'),
        'message': {
          'general': <String>[],
          'bonus_karma': ['A valid integer is required.'],
        },
      });
      await openNew(tester);
      await fillRequired(tester);
      await tapButton(tester, 'Send for approval');

      expect(find.text('A valid integer is required.'), findsOneWidget);
      expect(typed(tester, 'Title'), 'Intro to Git');
      await endToast(tester);
    });

    testWidgets('also when one that is on the form was refused with it', (
      tester,
    ) async {
      adapter.routes['POST $_tasks'] = (_) => FakeResponse(400, {
        ...loadFixture('serializer/mentor_task_invalid'),
        'message': {
          'general': <String>[],
          'title': ['Value contains disallowed HTML/script content.'],
          'bonus_karma': ['A valid integer is required.'],
        },
      });
      await openNew(tester);
      await fillRequired(tester);
      await tapButton(tester, 'Send for approval');

      expect(
        find.descendant(
          of: field('Title'),
          matching: find.text('Value contains disallowed HTML/script content.'),
        ),
        findsOneWidget,
      );
      expect(find.text('A valid integer is required.'), findsOneWidget);
      await endToast(tester);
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
        expect(
          find.byIcon(LucideIcons.alertTriangle),
          findsOneWidget,
          reason: 'the message reads as a failure',
        );
        expect(typed(tester, 'Title'), 'Intro to Git');
        expect(takingInput(tester), List.filled(9, true));
        await endToast(tester);

        adapter.routes['POST $_tasks'] = (_) =>
            recorded(200, 'mentor_task_created');
        await tapButton(tester, 'Send for approval');
        expect(find.text('Task submitted for approval.'), findsOneWidget);
        expect(find.byIcon(LucideIcons.alertTriangle), findsNothing);
        await endToast(tester);
      });
    }

    testWidgets('needs an interest group: without one it says how to get it', (
      tester,
    ) async {
      adapter.routes['GET $_groups'] = (_) =>
          FakeResponse(200, okEnvelope(const <Object>[]));
      await openNew(tester);

      expect(
        find.text('You’re not linked to an interest group'),
        findsOneWidget,
      );
      expect(
        find.text(
          'Every task belongs to an interest group you mentor. Ask an admin '
          'to link you to one, or apply if you haven’t yet.',
        ),
        findsOneWidget,
      );
      expect(find.widgetWithText(MuButton, 'Send for approval'), findsNothing);

      // Linked meanwhile: pulling down finds the group.
      adapter.routes['GET $_groups'] = (_) =>
          FakeResponse(200, loadFixture('dev/mentor_ig_dropdown'));
      await tester.fling(
        find.text('You’re not linked to an interest group'),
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

    testWidgets('without an interest group, the button leads to the '
        'applications', (tester) async {
      adapter.routes['GET $_groups'] = (_) =>
          FakeResponse(200, okEnvelope(const <Object>[]));
      final router = await openNew(tester);
      await tapButton(tester, 'Your applications');

      expect(router.state.uri.path, '/mentor/applications');
    });

    for (final (what, before) in [
      ('failed to load', () => const FakeResponse(-1, null)),
      ('were none', () => FakeResponse(200, okEnvelope(const <Object>[]))),
      (
        'were others',
        () => FakeResponse(
          200,
          okEnvelope([
            {'id': 'ig-cyber', 'name': 'Cyber Security'},
          ]),
        ),
      ),
    ]) {
      testWidgets('groups that $what a moment ago are asked for again', (
        tester,
      ) async {
        adapter.routes['GET $_groups'] = (_) => before();
        await pump(tester, '/mentor/tasks');
        await tapButton(tester, 'New task request');
        await pressBack(tester);
        await tester.pump(const Duration(seconds: 1));

        adapter.routes['GET $_groups'] = (_) =>
            FakeResponse(200, loadFixture('dev/mentor_ig_dropdown'));
        await tapButton(tester, 'New task request');
        await fillRequired(tester);
        await tapButton(tester, 'Send for approval');

        expect(sent('POST', _tasks), [containsPair('ig', _webDevelopment)]);
        await endToast(tester);
      });
    }

    testWidgets('a failed load offers a retry', (tester) async {
      adapter.routes['GET $_groups'] = (_) => const FakeResponse(-1, null);
      await openNew(tester);

      adapter.routes['GET $_groups'] = (_) =>
          FakeResponse(200, loadFixture('dev/mentor_ig_dropdown'));
      await tapButton(tester, 'Retry');

      expect(field('Title'), findsOneWidget);
    });
  });

  group('while it is on its way', () {
    /// Holds the reply back until it is completed.
    Completer<void> hold() {
      final reply = Completer<void>();
      adapter.holds['POST $_tasks'] = reply.future;
      adapter.holds['PUT $_task'] = reply.future;
      return reply;
    }

    testWidgets('further taps send nothing more', (tester) async {
      final reply = hold();
      await openNew(tester);
      await fillRequired(tester);
      final send = find.widgetWithText(MuButton, 'Send for approval');
      await tester.tap(send);
      await tester.tap(send);
      await settleMentor(tester);
      expect(find.text('Sending…'), findsOneWidget);
      await tester.tap(find.byType(MuButton).last);
      await settleMentor(tester);
      expect(sent('POST', _tasks), hasLength(1));

      reply.complete();
      await settleMentor(tester);
      expect(find.byType(MentorTaskFormScreen), findsNothing);
      await endToast(tester);
    });

    testWidgets('an earlier refusal no longer shows', (tester) async {
      adapter.routes['POST $_tasks'] = (_) =>
          recorded(400, 'mentor_task_hashtag_taken');
      await openNew(tester);
      await fillRequired(tester);
      await tapButton(tester, 'Send for approval');
      final taken = find.text('A task with this hashtag already exists.');
      expect(taken, findsOneWidget);

      final reply = hold();
      await tapButton(tester, 'Send for approval');
      expect(taken, findsNothing);
      reply.complete();
      await settleMentor(tester);
      expect(taken, findsOneWidget);
    });

    testWidgets('nothing can be typed or picked, and back waits', (
      tester,
    ) async {
      final reply = hold();
      await openNew(tester);
      await fillRequired(tester);
      await tester.showKeyboard(
        find.descendant(
          of: field('Title'),
          matching: find.byType(EditableText),
        ),
      );
      await tapButton(tester, 'Send for approval');

      expect(tester.testTextInput.isVisible, isFalse);
      expect(takingInput(tester), List.filled(9, false));
      await pressBack(tester);
      expect(find.byType(MentorTaskFormScreen), findsOneWidget);
      expect(find.text('Discard your changes?'), findsNothing);

      reply.complete();
      await settleMentor(tester);
      expect(find.byType(MentorTaskFormScreen), findsNothing);
      await endToast(tester);
    });

    for (final (what, from, open, to) in [
      ('a new task', '/mentor/tasks', 'New task request', '/mentor/tasks'),
      ('a new task by link', '/mentor/tasks/new', null, '/mentor/tasks'),
      (
        'a task sent back',
        '/mentor/tasks/task-1',
        'Edit and send again',
        '/mentor/tasks/task-1',
      ),
    ]) {
      testWidgets('$what: a page opened on top stays, and the form is gone '
          'after it', (tester) async {
        final reply = hold();
        serve({'approval_status': 'rejected', 'rejection_reason': 'Too easy.'});
        final router = await pump(tester, from);
        if (open != null) await tapButton(tester, open);
        if (what == 'a task sent back') {
          await tapButton(tester, 'Send again');
        } else {
          await fillRequired(tester);
          await tapButton(tester, 'Send for approval');
        }
        unawaited(router.push('/mentor/requests'));
        await settleMentor(tester);
        reply.complete();
        await settleMentor(tester);
        expect(find.textContaining('submitted for approval.'), findsOneWidget);
        await endToast(tester);
        expect(find.byType(StudentRequestsScreen), findsOneWidget);

        await pressBack(tester);
        await tester.pump(const Duration(seconds: 1));
        expect(
          find.byType(MentorTaskFormScreen, skipOffstage: false),
          findsNothing,
        );
        expect(router.state.uri.path, to);
      });
    }

    for (final (what, answer) in [
      ('sent', () => recorded(200, 'mentor_task_created')),
      ('refused', () => recorded(400, 'mentor_task_invalid')),
    ]) {
      testWidgets('$what after the mentor went elsewhere: nothing breaks', (
        tester,
      ) async {
        final reply = hold();
        adapter.routes['POST $_tasks'] = (_) => answer();
        final router = await openNew(tester);
        await fillRequired(tester);
        await tapButton(tester, 'Send for approval');
        router.go('/mentor');
        await settleMentor(tester);
        reply.complete();
        await settleMentor(tester);

        expect(tester.takeException(), isNull);
        expect(router.state.uri.path, '/mentor');
      });
    }
  });

  group('leaving with something filled in', () {
    for (final (what, change) in [
      ('typed', (WidgetTester t) => type(t, 'Title', 'Intro to Git')),
      ('picked', (WidgetTester t) => pick(t, 'Type', 'Project')),
    ]) {
      testWidgets('asks first when something was $what', (tester) async {
        await pump(tester, '/mentor/tasks');
        await tapButton(tester, 'New task request');
        await change(tester);
        await pressBack(tester);

        expect(find.text('Discard your changes?'), findsOneWidget);
        await tapButton(tester, 'Keep editing');
        expect(find.byType(MentorTaskFormScreen), findsOneWidget);

        await pressBack(tester);
        await tapButton(tester, 'Discard');
        await tester.pump(const Duration(seconds: 1));
        expect(find.byType(MentorTaskFormScreen), findsNothing);
      });
    }

    testWidgets('does not ask when nothing was', (tester) async {
      await pump(tester, '/mentor/tasks');
      await tapButton(tester, 'New task request');
      await pressBack(tester);
      await tester.pump(const Duration(seconds: 1));

      expect(find.text('Discard your changes?'), findsNothing);
      expect(find.byType(MentorTaskFormScreen), findsNothing);
    });
  });

  group('changing a task', () {
    testWidgets(
      'starts with the task as it is now, not as its page showed it',
      (tester) async {
        await pump(tester, '/mentor/tasks/task-1');
        serve({'title': 'Renamed on the web', 'karma': 50});
        final slow = Completer<void>();
        adapter.holds['GET $_task'] = slow.future;
        await tester.tap(find.byTooltip('Edit task'));
        await settleMentor(tester);
        expect(find.byType(MuTextField), findsNothing);

        slow.complete();
        await settleMentor(tester);
        expect(typed(tester, 'Title'), 'Renamed on the web');
        expect(typed(tester, 'Karma'), '50');
      },
    );

    testWidgets('a field it doesn’t send is not in the way', (tester) async {
      // Only staff can set such karma.
      serve({'karma': 20000});
      await openEdit(tester);
      await type(tester, 'Title', 'Task one');
      await tapButton(tester, 'Save changes');

      expect(sent('PUT', _task), [
        {'title': 'Task one'},
      ]);
      await endToast(tester);
    });

    testWidgets('leaves the fields room above the keyboard, also with large '
        'text', (tester) async {
      serve({'active': true});
      tester.platformDispatcher.textScaleFactorTestValue = 3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pump(tester, '/mentor/tasks/task-1/edit');
      // A 320 × 568 phone with its keyboard open.
      tester.view
        ..physicalSize = const Size(960, 1704)
        ..viewInsets = const FakeViewPadding(bottom: 759);
      addTearDown(tester.view.resetViewInsets);
      await tester.pump();
      await settleMentor(tester);

      expect(tester.takeException(), isNull);
      expect(
        tester.getSize(find.byType(SingleChildScrollView)).height,
        greaterThan(100),
      );
    });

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
      adapter.routes['PUT $_task'] = (_) {
        serve({'karma': 25});
        return recorded(200, 'mentor_task_updated');
      };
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

    // The backend drops such a skill, without a word, from a changed list.
    for (final (skills, says) in [
      (['Flutter'], null),
      (
        ['Flutter', 'Flash'],
        'Flash is no longer offered. Changing the skills removes it.',
      ),
      (
        ['Flash', 'Silverlight'],
        'Flash, Silverlight are no longer offered. Changing the skills '
            'removes them.',
      ),
    ]) {
      testWidgets('with the skills $skills it says ${says ?? 'nothing'}', (
        tester,
      ) async {
        serve({
          'skills': [
            for (final name in skills)
              {'id': 'skill-${name.toLowerCase()}', 'name': name, 'code': name},
          ],
        });
        await openEdit(tester);

        final note = find.textContaining('no longer offered');
        expect(
          [for (final text in tester.widgetList<Text>(note)) text.data],
          [?says],
        );
      });
    }

    testWidgets('a mentor without any group can still change their task', (
      tester,
    ) async {
      adapter.routes['GET $_groups'] = (_) =>
          FakeResponse(200, okEnvelope(const <Object>[]));
      await openEdit(tester);

      expect(field('Title'), findsOneWidget);
    });

    testWidgets('a lost connection says so and keeps what was typed', (
      tester,
    ) async {
      await openEdit(tester);
      await type(tester, 'Karma', '25');
      adapter.routes['GET $_task'] = (_) => const FakeResponse(-1, null);
      await tapButton(tester, 'Save changes');

      expect(find.textContaining('Could not reach the server'), findsOneWidget);
      expect(typed(tester, 'Karma'), '25');
      await endToast(tester);

      serve();
      await tapButton(tester, 'Save changes');
      expect(sent('PUT', _task), [
        {'karma': 25},
      ]);
      await endToast(tester);
    });

    testWidgets('a refused one says why, and the task’s page shows where it '
        'is now', (tester) async {
      await openEdit(tester);
      await type(tester, 'Karma', '25');
      adapter.routes['PUT $_task'] = (_) {
        final gone = recorded(400, 'mentor_task_missing');
        adapter.routes['GET $_task'] = (_) => gone;
        return gone;
      };
      await tapButton(tester, 'Save changes');

      expect(find.text('Task not found.'), findsOneWidget);
      expect(typed(tester, 'Karma'), '25');
      await endToast(tester);

      await pressBack(tester);
      await tapButton(tester, 'Discard');
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Task not found'), findsOneWidget);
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

    testWidgets('offline at first, one retry loads all of it', (tester) async {
      adapter.routes['GET $_task'] = (_) => const FakeResponse(-1, null);
      adapter.routes['GET $_groups'] = (_) => const FakeResponse(-1, null);
      await pump(tester, '/mentor/tasks/task-1/edit');
      expect(find.textContaining('Could not reach the server'), findsOneWidget);

      serve();
      adapter.routes['GET $_groups'] = (_) =>
          FakeResponse(200, loadFixture('dev/mentor_ig_dropdown'));
      final slow = Completer<void>();
      adapter.holds['GET $_task'] = slow.future;
      await tapButton(tester, 'Retry');
      expect(find.textContaining('Could not reach the server'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);

      slow.complete();
      await settleMentor(tester);
      expect(typed(tester, 'Title'), 'Task 1');
    });
  });

  /// An Admin can change a task while its form is open.
  group('a task that changed elsewhere meanwhile', () {
    /// A PUT that fails after `then` ran.
    void failPut(void Function() then) => adapter.routes['PUT $_task'] = (_) {
      then();
      return const FakeResponse(-1, null);
    };
    void acceptPut() =>
        adapter.routes['PUT $_task'] = (_) =>
            recorded(200, 'mentor_task_updated');

    /// Longer than [endToast]: a failure stays for six seconds.
    Future<void> endFailure(WidgetTester tester) =>
        tester.pump(const Duration(seconds: 7));

    testWidgets('is not replaced without a word: the field says so, and '
        'saving again replaces it', (tester) async {
      await openEdit(tester);
      await type(tester, 'Title', 'My title');
      await type(tester, 'Karma', '25');
      serve({'title': 'Their title', 'usage_count': 3});
      await tapButton(tester, 'Save changes');

      expect(sent('PUT', _task), isEmpty);
      expect(overtakenIn(field('Title')), findsOneWidget);
      expect(overtaken, findsOneWidget, reason: 'nowhere else');
      expect(
        find.text('Not saved: this task changed while you were editing.'),
        findsOneWidget,
      );
      expect(find.byIcon(LucideIcons.alertTriangle), findsOneWidget);
      expect(typed(tester, 'Title'), 'My title');

      await tapButton(tester, 'Save changes');
      expect(sent('PUT', _task), [
        {'title': 'My title', 'karma': 25},
      ]);
      await endFailure(tester);
    });

    testWidgets('a field that was refused says why, not that it changed', (
      tester,
    ) async {
      await openEdit(tester);
      await type(tester, 'Hashtag', '#mine');
      adapter.routes['PUT $_task'] = (_) {
        serve({'hashtag': '#theirs'});
        return recorded(400, 'mentor_task_hashtag_taken');
      };
      await tapButton(tester, 'Save changes');

      expect(typed(tester, 'Hashtag'), '#mine');
      expect(
        find.descendant(
          of: field('Hashtag'),
          matching: find.text('A task with this hashtag already exists.'),
        ),
        findsOneWidget,
      );
      expect(overtaken, findsNothing);
    });

    group('and is loaded after a save that failed:', () {
      /// Fails to save the karma. The task, which is as [now] by then, loads
      /// when the returned completer completes.
      Future<Completer<void>> failSave(
        WidgetTester tester,
        Map<String, dynamic> now,
      ) async {
        final reply = Completer<void>();
        await openEdit(tester);
        await type(tester, 'Karma', '20');
        failPut(() {
          serve(now);
          adapter.holds['GET $_task'] = reply.future;
        });
        await tapButton(tester, 'Save changes');
        await endFailure(tester);
        acceptPut();
        adapter.requests.clear();
        return reply;
      }

      testWidgets('“Done” in the open skills puts nothing back', (
        tester,
      ) async {
        final reply = await failSave(tester, {
          'skills': [
            {'id': 'skill-dart', 'name': 'Dart', 'code': 'dart'},
          ],
        });
        final skills = find.widgetWithText(
          MuMultiSelectField,
          'Skills (optional)',
        );
        await tester.ensureVisible(skills);
        await tester.tap(skills);
        await settleMentor(tester);
        reply.complete();
        await settleMentor(tester);
        await tester.tap(find.textContaining('Done').last);
        await settleMentor(tester);
        expect(
          find.descendant(of: skills, matching: find.text('Dart')),
          findsOneWidget,
        );
        expect(find.text('Flutter'), findsNothing);

        await tapButton(tester, 'Save changes');
        expect(sent('PUT', _task), [
          {'karma': 20},
        ]);
        await endToast(tester);
      });

      testWidgets('a pick in the open types says that it replaces theirs', (
        tester,
      ) async {
        final reply = await failSave(tester, {'type': 'Workshop'});
        await tester.ensureVisible(select('Type'));
        await tester.tap(select('Type'));
        await settleMentor(tester);
        reply.complete();
        await settleMentor(tester);
        await tester.tap(find.text('Project').last);
        await settleMentor(tester);

        expect(pickedIn('Type', 'Project'), findsOneWidget);
        expect(overtakenIn(select('Type')), findsOneWidget);
      });

      testWidgets('one is taken in when the picker closes without a pick', (
        tester,
      ) async {
        final reply = await failSave(tester, {'type': 'Workshop'});
        await tester.ensureVisible(select('Type'));
        await tester.tap(select('Type'));
        await settleMentor(tester);
        reply.complete();
        await settleMentor(tester);
        await pressBack(tester);

        expect(pickedIn('Type', 'Workshop'), findsOneWidget);
        expect(overtaken, findsNothing);
      });

      testWidgets('typing goes on where it was', (tester) async {
        final reply = await failSave(tester, {'level': 'lvl1'});
        await type(tester, 'Title', 'Task 1 ');
        await type(tester, 'Description (optional)', 'Write a test');
        final description =
            tester
                .widget<EditableText>(
                  find.descendant(
                    of: field('Description (optional)'),
                    matching: find.byType(EditableText),
                  ),
                )
                .controller
              ..selection = const TextSelection.collapsed(offset: 5);
        reply.complete();
        await settleMentor(tester);

        expect(pickedIn('Level (optional)', 'Level 1'), findsOneWidget);
        expect(typed(tester, 'Title'), 'Task 1 ');
        expect(description.selection.baseOffset, 5);
      });
    });

    testWidgets('shows its new values in the fields the mentor left alone', (
      tester,
    ) async {
      await openEdit(tester);
      await type(tester, 'Title', 'My title');
      serve({
        'title': 'Their title',
        'hashtag': '#theirs',
        'description': 'Their description.',
        'karma': 70,
        'usage_count': 3,
        'type': 'Project',
        'level': 'lvl1',
        'skills': [
          {'id': 'skill-dart', 'name': 'Dart', 'code': 'dart'},
        ],
      });
      await tapButton(tester, 'Save changes');

      expect(
        [
          for (final label in [
            'Title',
            'Hashtag',
            'Description (optional)',
            'Karma',
            'Usage count',
          ])
            typed(tester, label),
        ],
        ['My title', '#theirs', 'Their description.', '70', '3'],
      );
      expect(pickedIn('Type', 'Project'), findsOneWidget);
      expect(pickedIn('Level (optional)', 'Level 1'), findsOneWidget);
      expect(find.text('Dart'), findsOneWidget);
      expect(find.text('Flutter'), findsNothing);
      expect(overtaken, findsOneWidget);

      // From here, these are what the mentor changes.
      await type(
        tester,
        'Description (optional)',
        'Their description, and mine.',
      );
      await tapButton(tester, 'Save changes');
      expect(sent('PUT', _task), [
        {'title': 'My title', 'description': 'Their description, and mine.'},
      ]);
      await endFailure(tester);
    });

    testWidgets('a save that touches other fields goes through', (
      tester,
    ) async {
      await openEdit(tester);
      await type(tester, 'Karma', '25');
      serve({'title': 'Their title', 'usage_count': 3});
      await tapButton(tester, 'Save changes');

      expect(sent('PUT', _task), [
        {'karma': 25},
      ]);
      await endToast(tester);
    });

    // The save reloads the task whatever comes of it.
    for (final (what, answer, error) in [
      (
        'got no answer',
        () => const FakeResponse(-1, null),
        'Could not reach the server. Check your connection.',
      ),
      (
        'was refused',
        () => recorded(400, 'mentor_task_hashtag_taken'),
        'A task with this hashtag already exists.',
      ),
    ]) {
      testWidgets('says so as well when the save $what', (tester) async {
        await openEdit(tester);
        await type(tester, 'Title', 'My title');
        await type(tester, 'Hashtag', '#taken');
        adapter.routes['PUT $_task'] = (_) {
          serve({'title': 'Their title'});
          return answer();
        };
        await tapButton(tester, 'Save changes');

        expect(find.textContaining(error), findsOneWidget);
        expect(overtakenIn(field('Title')), findsOneWidget);
        expect(overtaken, findsOneWidget);
        await endFailure(tester);
      });
    }

    testWidgets('says so when a page on top of the form was refreshed', (
      tester,
    ) async {
      final router = await openEdit(tester);
      await type(tester, 'Title', 'My title');
      serve({'title': 'Their title', 'karma': 70});
      unawaited(router.push('/mentor/tasks/task-1'));
      await settleMentor(tester);
      await tester.fling(
        find.byType(ListView).last,
        const Offset(0, 400),
        1000,
      );
      await tester.pump(const Duration(seconds: 1));
      await settleMentor(tester);
      await pressBack(tester);

      expect(overtakenIn(field('Title')), findsOneWidget);
      expect(typed(tester, 'Title'), 'My title');
      expect(typed(tester, 'Karma'), '70');
    });

    testWidgets('says so when that loaded during a save that failed', (
      tester,
    ) async {
      await openEdit(tester);
      await type(tester, 'Title', 'My title');
      final (reload, check) = (Completer<void>(), Completer<void>());
      // The first save gets no answer, and what it reloads takes long.
      var answer = () {
        adapter.holds['GET $_task'] = reload.future;
        return const FakeResponse(-1, null);
      };
      adapter.routes['GET $_task'] = (_) => answer();
      await tapButton(tester, 'Save changes');
      adapter.holds['GET $_task'] = check.future;
      await tapButton(tester, 'Save changes');
      answer = () => taskWith({'title': 'Their title', 'karma': 70});
      reload.complete();
      await settleMentor(tester);
      expect(typed(tester, 'Karma'), '10', reason: 'still as it was sent');

      answer = () => const FakeResponse(-1, null);
      check.complete();
      await settleMentor(tester);
      expect(overtakenIn(field('Title')), findsOneWidget);
      expect(typed(tester, 'Karma'), '70');
      expect(sent('PUT', _task), isEmpty);
      await endFailure(tester);
    });

    testWidgets('saving again doesn’t wait until the task has loaded', (
      tester,
    ) async {
      await openEdit(tester);
      await type(tester, 'Title', 'My title');
      // The check gets through. What is asked for after it doesn't, until
      // the next check.
      var asked = 0;
      adapter.routes['GET $_task'] = (_) {
        if (asked++ == 0) {
          adapter.holds['GET $_task'] = Completer<void>().future;
        }
        return taskWith({'title': 'Their title'});
      };
      await tapButton(tester, 'Save changes');
      expect(overtaken, findsOneWidget);
      expect(sent('PUT', _task), isEmpty);

      adapter.holds.clear();
      await tapButton(tester, 'Save changes');
      expect(sent('PUT', _task), [
        {'title': 'My title'},
      ]);
      await endFailure(tester);
    });

    for (final (what, change) in [
      ('told that it changed', () => serve({'title': 'Their title'})),
      (
        'whose reply got lost',
        () {
          // It arrived.
          failPut(() => serve({'title': 'My title'}));
        },
      ),
    ]) {
      testWidgets('a save $what: the first title put back is saved', (
        tester,
      ) async {
        await openEdit(tester);
        await type(tester, 'Title', 'My title');
        change();
        await tapButton(tester, 'Save changes');
        await endFailure(tester);
        adapter.requests.clear();

        acceptPut();
        await type(tester, 'Title', 'Task 1');
        await tapButton(tester, 'Save changes');
        expect(sent('PUT', _task), [
          {'title': 'Task 1'},
        ]);
        await endToast(tester);
      });
    }

    for (final (what, status) in [
      ('waiting', 'pending'),
      ('sent back', 'changes_requested'),
    ]) {
      testWidgets('a save of a task $what whose reply got lost goes through '
          'on the next try', (tester) async {
        serve({'approval_status': status, 'rejection_reason': 'Add steps.'});
        await openEdit(tester);
        await type(tester, 'Title', 'Task one');
        final button = status == 'pending' ? 'Save changes' : 'Send again';
        // It arrived, and the connection dropped after that.
        failPut(
          () =>
              adapter.routes['GET $_task'] = (_) =>
                  const FakeResponse(-1, null),
        );
        await tapButton(tester, button);
        expect(
          find.textContaining('Could not reach the server'),
          findsOneWidget,
        );
        await endFailure(tester);

        serve({'title': 'Task one'});
        acceptPut();
        await tapButton(tester, button);
        expect(sent('PUT', _task), hasLength(2));
        expect(find.byType(MentorTaskFormScreen), findsNothing);
        await endToast(tester);
      });
    }

    testWidgets('an answer to an edit whose reply got lost is shown, not '
        'replaced by the same edit', (tester) async {
      await openEdit(tester);
      await type(tester, 'Title', 'Task one');
      failPut(
        () =>
            adapter.routes['GET $_task'] = (_) => const FakeResponse(-1, null),
      );
      await tapButton(tester, 'Save changes');
      await endFailure(tester);
      adapter.requests.clear();

      // It had arrived, and a reviewer has looked at it since.
      serve({
        'title': 'Task one',
        'approval_status': 'changes_requested',
        'rejection_reason': 'Add steps.',
      });
      acceptPut();
      await tapButton(tester, 'Save changes');
      expect(sent('PUT', _task), isEmpty);
      expect(find.text('Add steps.'), findsOneWidget);
      await endFailure(tester);
    });

    testWidgets('what a refused save told of isn’t replaced by what was '
        'loaded before it', (tester) async {
      final router = await openEdit(tester);
      await type(tester, 'Title', 'My title');
      serve({'title': 'Their title', 'karma': 70});
      unawaited(router.push('/mentor/tasks/task-1'));
      await settleMentor(tester);
      await tester.fling(
        find.byType(ListView).last,
        const Offset(0, 400),
        1000,
      );
      await tester.pump(const Duration(seconds: 1));
      await settleMentor(tester);
      await pressBack(tester);
      expect(typed(tester, 'Karma'), '70');

      // It changed once more. The save finds out, but the task can't be
      // loaded again after it.
      var asked = 0;
      adapter.routes['GET $_task'] = (_) => asked++ == 0
          ? taskWith({'title': 'Their new title', 'karma': 80})
          : const FakeResponse(-1, null);
      await tapButton(tester, 'Save changes');
      expect(asked, 2);
      expect(typed(tester, 'Karma'), '80');
      await endFailure(tester);
      expect(typed(tester, 'Karma'), '80');
    });

    for (final (name, mine, theirs, away) in [
      ('Title', 'My title', {'title': 'Their title'}, 'Usage count'),
      ('Karma', '25', {'karma': 80}, 'Title'),
    ]) {
      testWidgets('on a small phone $name is brought into view when it is what '
          'changed', (tester) async {
        await openEdit(tester);
        tester.view.physicalSize = const Size(1080, 1920);
        await type(tester, name, mine);
        await tester.ensureVisible(field(away));
        await tester.pump();
        expect(field(name).hitTestable(), findsNothing);

        serve(theirs);
        await tapButton(tester, 'Save changes');
        expect(overtaken.hitTestable(), findsOneWidget);
        await endFailure(tester);
      });
    }

    testWidgets('moved to a group the mentor isn’t in: that group is never '
        'sent, its made-up id would be refused', (tester) async {
      await openEdit(tester);
      await type(tester, 'Karma', '25');
      serve({
        'ig': 'Cyber Security',
        'approval_status': 'changes_requested',
        'rejection_reason': 'Moved to Cyber Security.',
      });
      await tapButton(tester, 'Save changes');
      await endFailure(tester);
      expect(pickedIn('Interest group', 'Cyber Security'), findsOneWidget);

      await pick(tester, 'Interest group', 'Web Development');
      await pick(tester, 'Interest group', 'Cyber Security');
      await tapButton(tester, 'Send again');
      expect(sent('PUT', _task), [
        {'karma': 25},
      ]);
      await endToast(tester);
    });

    testWidgets('only the mentor’s own changes are asked about on leaving', (
      tester,
    ) async {
      final router = await openEdit(tester);
      serve({'title': 'Their title', 'type': 'Project'});
      unawaited(router.push('/mentor/tasks/task-1'));
      await settleMentor(tester);
      await tester.fling(
        find.byType(ListView).last,
        const Offset(0, 400),
        1000,
      );
      await tester.pump(const Duration(seconds: 1));
      await settleMentor(tester);
      await pressBack(tester);
      expect(typed(tester, 'Title'), 'Their title');

      // As the form opened, but no longer what the task is.
      await type(tester, 'Title', 'Task 1');
      await pressBack(tester);
      expect(find.text('Discard your changes?'), findsOneWidget);
      await tapButton(tester, 'Keep editing');

      await type(tester, 'Title', 'Their title');
      await pressBack(tester);
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(MentorTaskFormScreen), findsNothing);
    });
  });

  /// Any edit takes a task offline and wipes the reviewer's note, and the
  /// backend takes one in any status.
  group('a task that was reviewed meanwhile', () {
    const changed = 'Not saved: this task changed while you were editing.';

    testWidgets('approved while the form was open: is not sent, and what was '
        'typed stays until the mentor discards it', (tester) async {
      await openEdit(tester);
      tester.view.physicalSize = const Size(1080, 1920);
      await tester.pump();
      await type(tester, 'Description (optional)', 'An hour of work.');
      await tester.ensureVisible(field('Usage count'));
      await tester.pump();
      serve({
        'approval_status': 'approved',
        'active': true,
        'description': 'Theirs.',
      });
      await tapButton(tester, 'Save changes');

      expect(sent('PUT', _task), isEmpty);
      expect(find.text(changed), findsOneWidget);
      expect(overtaken, findsNothing, reason: 'there is no saving again');
      expect(find.byType(MuButton), findsNothing);
      expect(
        find.text('This task can’t be changed').hitTestable(),
        findsOneWidget,
      );
      expect(typed(tester, 'Description (optional)'), 'An hour of work.');
      await endToast(tester);

      await pressBack(tester);
      await tapButton(tester, 'Discard');
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(MentorTaskFormScreen), findsNothing);
      expect(find.widgetWithText(MuPill, 'Approved'), findsOneWidget);
    });

    testWidgets('approved, and the connection dropped after the check: still '
        'can’t be sent', (tester) async {
      await openEdit(tester);
      await type(tester, 'Karma', '25');
      var asked = 0;
      adapter.routes['GET $_task'] = (_) => asked++ == 0
          ? taskWith({'approval_status': 'approved', 'active': true})
          : const FakeResponse(-1, null);
      await tapButton(tester, 'Save changes');

      expect(find.text('This task can’t be changed'), findsOneWidget);
      expect(find.widgetWithText(MuButton, 'Save changes'), findsNothing);
      expect(typed(tester, 'Karma'), '25');
      expect(sent('PUT', _task), isEmpty);
      await endToast(tester);
      await tester.pump(const Duration(seconds: 2));
    });

    testWidgets('approved while its page was open: the form doesn’t open, and '
        'leads back to that page', (tester) async {
      final router = await pump(tester, '/mentor/requests');
      unawaited(router.push('/mentor/tasks/task-1'));
      await settleMentor(tester);
      serve({'approval_status': 'approved', 'active': true});
      await tester.tap(find.byTooltip('Edit task'));
      await settleMentor(tester);

      expect(find.text('This task can’t be changed'), findsOneWidget);
      expect(field('Karma'), findsNothing);
      await tapButton(tester, 'See the task');
      await tester.pump(const Duration(seconds: 1));
      expect(router.state.uri.path, '/mentor/tasks/task-1');
      await pressBack(tester);
      await tester.pump(const Duration(seconds: 1));
      expect(router.state.uri.path, '/mentor/requests');
    });

    testWidgets('sent back while the form was open: shows the note first, and '
        'keeps what was typed', (tester) async {
      await openEdit(tester);
      tester.view.physicalSize = const Size(1080, 1920);
      await tester.pump();
      await type(tester, 'Karma', '25');
      expect(field('Title').hitTestable(), findsNothing);
      serve({
        'approval_status': 'changes_requested',
        'rejection_reason': 'Add clear steps.',
      });
      await tapButton(tester, 'Save changes');
      await settleMentor(tester);

      expect(sent('PUT', _task), isEmpty);
      expect(find.text(changed), findsOneWidget);
      expect(
        find.text('Add clear steps.').hitTestable(),
        findsOneWidget,
        reason: 'in view, and not under the message',
      );
      await endToast(tester);

      await tapButton(tester, 'Send again');
      expect(sent('PUT', _task), [
        {'karma': 25},
      ]);
      await endToast(tester);
    });

    for (final (what, now) in [
      ('approved', {'approval_status': 'approved', 'active': true}),
      ('switched on', {'approval_status': 'pending', 'active': true}),
    ]) {
      testWidgets('$what since it was sent back: isn’t taken offline by '
          'sending it again as it is', (tester) async {
        serve({
          'approval_status': 'changes_requested',
          'rejection_reason': 'Add clear steps.',
        });
        await openEdit(tester);
        serve(now);
        await tapButton(tester, 'Send again');

        expect(sent('PUT', _task), isEmpty);
        expect(find.text(changed), findsOneWidget);
        await endToast(tester);
        await tester.pump(const Duration(seconds: 2));

        // There is nothing to discard.
        await pressBack(tester);
        await tester.pump(const Duration(seconds: 1));
        expect(find.byType(MentorTaskFormScreen), findsNothing);
      });
    }

    testWidgets('sent back and changed: says that it isn’t saved, though the '
        'field is below the note', (tester) async {
      await openEdit(tester);
      tester.view.physicalSize = const Size(1080, 1920);
      await tester.pump();
      await type(tester, 'Karma', '25');
      serve({
        'karma': 50,
        'approval_status': 'changes_requested',
        'rejection_reason': 'Add clear steps.',
      });
      await tapButton(tester, 'Save changes');
      await settleMentor(tester);

      expect(find.text(changed), findsOneWidget);
      expect(find.text('Add clear steps.').hitTestable(), findsOneWidget);
      expect(overtakenIn(field('Karma')), findsOneWidget);
      await endToast(tester);
      await tester.pump(const Duration(seconds: 2));
    });

    testWidgets('switched on while the form was open: says that saving takes '
        'it offline', (tester) async {
      await openEdit(tester);
      await type(tester, 'Karma', '25');
      serve({'active': true});
      await tapButton(tester, 'Save changes');

      expect(sent('PUT', _task), isEmpty);
      expect(
        find.text(
          'Learners can earn it now. Saving takes it offline until it’s '
          'approved.',
        ),
        findsOneWidget,
      );
      await endToast(tester);

      await tapButton(tester, 'Save changes');
      expect(sent('PUT', _task), hasLength(1));
      await endToast(tester);
    });

    for (final status in ['approved', 'something_new']) {
      testWidgets('$status, opened by link: leads to the task instead', (
        tester,
      ) async {
        serve({'approval_status': status});
        final router = await pump(tester, '/mentor/tasks/task-1/edit');

        expect(field('Title'), findsNothing);
        expect(
          find.text(
            'You can change a task while it waits for approval or when it '
            'was sent back. Changing an approved one would take it offline.',
          ),
          findsOneWidget,
        );
        await tapButton(tester, 'See the task');
        expect(router.state.uri.path, '/mentor/tasks/task-1');
      });
    }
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
        adapter.routes['PUT $_task'] = (_) {
          serve();
          return recorded(200, 'mentor_task_updated');
        };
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

    testWidgets('keeps its note on screen until it has closed', (tester) async {
      serve({
        'approval_status': 'changes_requested',
        'rejection_reason': 'Add clear steps.',
      });
      await openEdit(tester);
      adapter.routes['PUT $_task'] = (_) {
        serve();
        return recorded(200, 'mentor_task_updated');
      };
      await tester.tap(find.widgetWithText(MuButton, 'Send again'));
      await tester.pump();

      final form = find.byType(MentorTaskFormScreen);
      var frames = 0;
      while (form.evaluate().isNotEmpty && frames < 100) {
        expect(
          find.descendant(of: form, matching: find.text('Add clear steps.')),
          findsOneWidget,
          reason: 'frame $frames',
        );
        await tester.pump(const Duration(milliseconds: 20));
        frames++;
      }
      expect(form, findsNothing);
      await endToast(tester);
    });

    testWidgets('a refused field comes into view, not the note again', (
      tester,
    ) async {
      serve({
        'approval_status': 'changes_requested',
        'rejection_reason': 'Add clear steps.',
      });
      adapter.routes['PUT $_task'] = (_) => FakeResponse(400, {
        ...loadFixture('serializer/mentor_task_invalid'),
        'message': {
          'general': <String>[],
          'usage_count': ['A valid integer is required.'],
        },
      });
      await openEdit(tester);
      tester.view.physicalSize = const Size(1080, 1920);
      await tester.pump();
      await type(tester, 'Karma', '25');
      await tapButton(tester, 'Send again');
      await settleMentor(tester);

      expect(
        find.text('A valid integer is required.').hitTestable(),
        findsOneWidget,
      );
    });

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
