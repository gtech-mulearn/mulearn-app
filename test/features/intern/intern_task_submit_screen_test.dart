import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_task_submit_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _link = 'https://github.com/pixel-pioneers/web/pull/50';
const _late = 'The deadline has passed. Give a reason for the delay.';

/// Handing a task in, and changing what was handed in.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() => adapter = internAdapter());

  String detail(String id) => 'GET $internBase/tasks/$id/detail/';
  String change(String id) => 'PATCH $internBase/tasks/$id/';

  FakeResponse saved() =>
      FakeResponse(200, loadFixture('serializer/intern_task_saved'));

  /// Opens the form from the page of the recorded task [id], as an intern
  /// does.
  Future<void> open(
    WidgetTester tester,
    String id, {
    Map<String, dynamic> changes = const {},
    Size size = const Size(360, 1000),
    double textScale = 1,
  }) async {
    serveInternTask(adapter, id, changes);
    await pumpIntern(
      tester,
      adapter,
      '/intern/tasks/$id',
      size: size,
      textScale: textScale,
    );
    await tester.tap(
      find.byWidgetPredicate(
        (widget) =>
            widget is MuButton &&
            (widget.label == 'Submit task' ||
                widget.label == 'Edit submission'),
      ),
    );
    await settleIntern(tester);
  }

  Finder field(String label) => find.widgetWithText(MuTextField, label);

  String typed(WidgetTester tester, String label) => tester
      .widget<EditableText>(
        find.descendant(of: field(label), matching: find.byType(EditableText)),
      )
      .controller
      .text;

  Future<void> send(WidgetTester tester, [String label = 'Submit task']) async {
    await tester.tap(find.widgetWithText(MuButton, label));
    await settleIntern(tester);
  }

  List<Object?> sent(String id) => [
    for (final request in adapter.requests)
      if ('${request.method} ${request.uri.path}' == change(id)) request.data,
  ];

  group('submitting', () {
    testWidgets('sends the link, and the task’s page shows where it is now', (
      tester,
    ) async {
      await open(tester, 'task-checklist');
      expect(find.text('Onboarding checklist'), findsOneWidget);
      expect(
        find.textContaining('Your Lead or an admin checks it next'),
        findsOneWidget,
      );
      // In time: nothing to explain.
      expect(field('Reason for the delay'), findsNothing);

      final reload = Completer<void>();
      adapter.routes[change('task-checklist')] = (_) {
        serveInternTask(adapter, 'task-checklist', {
          'status': 'WAITING_FOR_REVIEW',
          'submitted_at': '2026-12-30T05:00:00Z',
          'output_link': _link,
        });
        adapter.holds[detail('task-checklist')] = reload.future;
        return saved();
      };
      await tester.enterText(field('Link to your work'), ' $_link ');
      await send(tester);

      expect(sent('task-checklist'), [
        {'status': 'WAITING_FOR_REVIEW', 'output_link': _link},
      ]);
      expect(find.text('Task submitted.'), findsOneWidget);
      // Back on the task's page, which doesn't show the old state.
      expect(find.text('Link to your work'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);
      expect(find.text('In progress'), findsNothing);

      reload.complete();
      await settleIntern(tester);
      expect(find.widgetWithText(MuPill, 'Waiting for review'), findsOneWidget);
      expect(find.text(_link), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('needs a link, and says so under the field', (tester) async {
      await open(tester, 'task-checklist');
      await send(tester);
      expect(find.text('Enter the link to your work.'), findsOneWidget);

      await tester.enterText(field('Link to your work'), 'github.com/me/work');
      await tester.pump();
      expect(find.text('Enter the link to your work.'), findsNothing);
      await send(tester);
      expect(find.textContaining('Enter one full link'), findsOneWidget);
      expect(sent('task-checklist'), isEmpty);
    });

    testWidgets('a late one asks for the reason', (tester) async {
      await open(tester, 'task-notes');
      adapter.routes[change('task-notes')] = (_) => saved();
      expect(field('Reason for the delay'), findsOneWidget);
      expect(find.textContaining('Late tasks earn less karma'), findsOneWidget);

      await tester.enterText(field('Link to your work'), _link);
      await send(tester);
      expect(find.text('Give a reason for the delay.'), findsOneWidget);
      expect(sent('task-notes'), isEmpty);

      await tester.enterText(field('Reason for the delay'), 'I was ill.');
      await send(tester);
      expect(sent('task-notes'), [
        {
          'status': 'WAITING_FOR_REVIEW',
          'output_link': _link,
          'late_reason': 'I was ill.',
        },
      ]);
      await letToastLeave(tester);
    });

    testWidgets('a reason that is too long is refused, not cut', (
      tester,
    ) async {
      await open(tester, 'task-notes');
      await tester.enterText(field('Link to your work'), _link);
      await tester.enterText(field('Reason for the delay'), 'a' * 1001);
      await send(tester);
      expect(
        find.text('A reason can have at most 1000 characters.'),
        findsOneWidget,
      );
      expect(typed(tester, 'Reason for the delay'), hasLength(1001));
      expect(sent('task-notes'), isEmpty);
    });

    testWidgets('one that was sent back shows what the Lead wants', (
      tester,
    ) async {
      await open(tester, 'task-search');
      expect(find.text('Handle a search that finds nothing.'), findsOneWidget);
      expect(
        typed(tester, 'Link to your work'),
        'https://github.com/pixel-pioneers/web/pull/32',
      );

      // The same link is fine: the work behind it changed.
      adapter.routes[change('task-search')] = (_) => saved();
      await send(tester);
      expect(sent('task-search'), [
        {
          'status': 'WAITING_FOR_REVIEW',
          'output_link': 'https://github.com/pixel-pioneers/web/pull/32',
        },
      ]);
      await letToastLeave(tester);
    });

    testWidgets('waits for the backend, and is sent once', (tester) async {
      await open(tester, 'task-checklist');
      final reply = Completer<void>();
      adapter
        ..routes[change('task-checklist')] = ((_) => saved())
        ..holds[change('task-checklist')] = reply.future;
      await tester.enterText(field('Link to your work'), _link);
      final button = find.widgetWithText(MuButton, 'Submit task');
      await tester.tap(button);
      await tester.tap(button);
      await settleIntern(tester);

      expect(find.text('Saving…'), findsOneWidget);
      expect(
        tester.widget<MuTextField>(field('Link to your work')).enabled,
        isFalse,
      );
      await goBack(tester);
      expect(find.text('Saving…'), findsOneWidget, reason: 'it stays open');

      reply.complete();
      await settleIntern(tester);
      expect(sent('task-checklist'), hasLength(1));
      expect(find.text('Saving…'), findsNothing);
      await letToastLeave(tester);
    });
  });

  testWidgets('the form stands still while it closes', (tester) async {
    await open(tester, 'task-checklist');
    adapter.routes[change('task-checklist')] = (_) {
      serveInternTask(adapter, 'task-checklist', {
        'status': 'WAITING_FOR_REVIEW',
        'output_link': _link,
      });
      return saved();
    };
    await tester.enterText(field('Link to your work'), _link);
    await tester.tap(find.widgetWithText(MuButton, 'Submit task'));

    // The task arrives as submitted before the form is out of sight.
    final form = find.byType(InternTaskSubmitScreen);
    var frames = 0;
    for (; form.evaluate().isNotEmpty; frames++) {
      expect(
        find.descendant(of: form, matching: find.text('Submit task')),
        findsWidgets,
      );
      expect(
        find.descendant(of: form, matching: find.text('Edit submission')),
        findsNothing,
      );
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(frames, greaterThan(3));
    expect(find.widgetWithText(MuPill, 'Waiting for review'), findsOneWidget);
    await letToastLeave(tester);
  });

  group('when it changed since the form opened', () {
    testWidgets('a deadline that passed is explained and asked about', (
      tester,
    ) async {
      await open(tester, 'task-checklist');
      adapter.routes[change('task-checklist')] = (_) {
        serveInternTask(adapter, 'task-checklist', {
          'late_reason_required': true,
        });
        return FakeResponse(
          400,
          loadFixture('serializer/intern_task_late_refusal'),
        );
      };
      await tester.enterText(field('Link to your work'), _link);
      await send(tester);

      expect(find.text(_late), findsOneWidget);
      expect(find.textContaining('late_reason'), findsNothing);
      expect(typed(tester, 'Link to your work'), _link);

      adapter.routes[change('task-checklist')] = (_) => saved();
      await tester.enterText(field('Reason for the delay'), 'It took longer.');
      await tester.pump();
      expect(find.text(_late), findsNothing);
      await send(tester);
      expect(sent('task-checklist').last, {
        'status': 'WAITING_FOR_REVIEW',
        'output_link': _link,
        'late_reason': 'It took longer.',
      });
      await letToastLeave(tester);
    });

    testWidgets('one that was verified can’t be changed any more', (
      tester,
    ) async {
      await open(tester, 'task-dark');
      adapter.routes[change('task-dark')] = (_) {
        serveInternTask(adapter, 'task-dark', {
          'is_verified': true,
          'appraisal_status': 'PENDING',
        });
        return internRefusal(
          'Task is already verified and cannot be modified.',
        );
      };
      await tester.enterText(field('Link to your work'), _link);
      await send(tester, 'Save changes');

      expect(
        find.text('Task is already verified and cannot be modified.'),
        findsOneWidget,
      );
      expect(find.text('This task can’t be changed'), findsOneWidget);
      expect(find.text('Save changes'), findsNothing);
      await letToastLeave(tester);

      await tester.tap(find.text('See the task'));
      await settleIntern(tester);
      expect(
        find.widgetWithText(MuPill, 'Waiting for appraisal'),
        findsOneWidget,
      );
    });

    testWidgets('one that is gone says so', (tester) async {
      await open(tester, 'task-checklist');
      adapter
        ..routes[change('task-checklist')] = ((_) =>
            internRefusal('Task not found.'))
        ..routes[detail('task-checklist')] = (_) =>
            FakeResponse(400, loadFixture('serializer/intern_task_missing'));
      await tester.enterText(field('Link to your work'), _link);
      await send(tester);

      expect(find.text('Task not found'), findsOneWidget);
      expect(find.widgetWithText(MuButton, 'Submit task'), findsNothing);
      await letToastLeave(tester);
    });

    testWidgets('one the Lead sent back meanwhile is submitted again', (
      tester,
    ) async {
      await open(tester, 'task-dark');
      expect(find.text('Edit submission'), findsOneWidget);
      // Nothing was saved yet, so a refresh of the task is what tells.
      adapter.routes[change('task-dark')] = (_) {
        serveInternTask(adapter, 'task-dark', {
          'status': 'IN_PROGRESS',
          'remark': 'The menu is still light.',
        });
        return internRefusal('Down.', status: 500);
      };
      await tester.enterText(field('Link to your work'), _link);
      await send(tester, 'Save changes');
      await letToastLeave(tester);

      expect(find.text('The menu is still light.'), findsOneWidget);
      expect(typed(tester, 'Link to your work'), _link);
      adapter.routes[change('task-dark')] = (_) => saved();
      await send(tester);
      expect(sent('task-dark').last, {
        'status': 'WAITING_FOR_REVIEW',
        'output_link': _link,
      });
      await letToastLeave(tester);
    });
  });

  group('when the backend can’t be reached', () {
    testWidgets('it says so, keeps what was typed and can be sent again', (
      tester,
    ) async {
      await open(tester, 'task-checklist');
      adapter.routes[change('task-checklist')] = (_) =>
          const FakeResponse(-1, null);
      await tester.enterText(field('Link to your work'), _link);
      await send(tester);
      expect(find.textContaining('Could not reach the server'), findsOneWidget);
      expect(typed(tester, 'Link to your work'), _link);
      await letToastLeave(tester);

      adapter.routes[change('task-checklist')] = (_) => saved();
      await send(tester);
      expect(sent('task-checklist'), hasLength(2));
      expect(find.text('Task submitted.'), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('the task’s page doesn’t show the old state after that', (
      tester,
    ) async {
      await open(tester, 'task-checklist');
      adapter.routes[change('task-checklist')] = (_) {
        adapter.routes[detail('task-checklist')] = (_) =>
            const FakeResponse(-1, null);
        return const FakeResponse(-1, null);
      };
      await tester.enterText(field('Link to your work'), _link);
      await send(tester);
      await letToastLeave(tester);
      await goBack(tester);
      await tester.tap(find.text('Discard'));
      await settleIntern(tester);
      expect(find.text('Link to your work'), findsNothing);
      expect(find.text('In progress'), findsNothing);
      expect(find.text('Retry'), findsOneWidget);
    });

    testWidgets('a change that may be saved all the same can be undone', (
      tester,
    ) async {
      const before = 'https://github.com/pixel-pioneers/web/pull/30';
      await open(tester, 'task-dark');
      adapter.routes[change('task-dark')] = (_) {
        // It did arrive.
        serveInternTask(adapter, 'task-dark', {'output_link': _link});
        return const FakeResponse(-1, null);
      };
      await tester.enterText(field('Link to your work'), _link);
      await send(tester, 'Save changes');
      await letToastLeave(tester);

      adapter.routes[change('task-dark')] = (_) => saved();
      await tester.enterText(field('Link to your work'), before);
      await send(tester, 'Save changes');
      expect(sent('task-dark'), [
        {'output_link': _link},
        {'output_link': before},
      ]);
      await letToastLeave(tester);
    });

    testWidgets('a submission whose answer got lost isn’t sent as new', (
      tester,
    ) async {
      await open(tester, 'task-checklist');
      adapter.routes[change('task-checklist')] = (_) {
        // It did arrive.
        serveInternTask(adapter, 'task-checklist', {
          'status': 'WAITING_FOR_REVIEW',
          'submitted_at': '2026-12-30T05:00:00Z',
          'output_link': _link,
        });
        return const FakeResponse(-1, null);
      };
      await tester.enterText(field('Link to your work'), _link);
      await send(tester);
      await letToastLeave(tester);

      expect(find.text('Edit submission'), findsOneWidget);
      adapter.routes[change('task-checklist')] = (_) => saved();
      await send(tester, 'Save changes');
      expect(sent('task-checklist').last, {'output_link': _link});
      await letToastLeave(tester);
    });
  });

  group('changing a submission', () {
    testWidgets('sends the link and leaves the status alone', (tester) async {
      await open(tester, 'task-dark');
      const before = 'https://github.com/pixel-pioneers/web/pull/30';
      expect(typed(tester, 'Link to your work'), before);
      expect(find.textContaining('until the task is verified'), findsOneWidget);

      final reload = Completer<void>();
      adapter.routes[change('task-dark')] = (_) {
        serveInternTask(adapter, 'task-dark', {'output_link': _link});
        adapter.holds[detail('task-dark')] = reload.future;
        return saved();
      };
      await tester.enterText(field('Link to your work'), _link);
      await send(tester, 'Save changes');
      expect(sent('task-dark'), [
        {'output_link': _link},
      ]);
      expect(find.text('Changes saved.'), findsOneWidget);

      // The task's page never shows the old link again.
      expect(find.text(before), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);
      reload.complete();
      await settleIntern(tester);
      expect(find.text(_link), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('leaves an old remark out: it was seen to', (tester) async {
      await open(tester, 'task-dark', changes: {'remark': 'Make it darker.'});
      expect(field('Link to your work'), findsOneWidget);
      expect(find.text('Make it darker.'), findsNothing);
    });

    testWidgets('without a change it closes, and nothing is sent', (
      tester,
    ) async {
      await open(tester, 'task-dark');
      await send(tester, 'Save changes');
      expect(sent('task-dark'), isEmpty);
      expect(find.text('Save changes'), findsNothing);
      // Nothing changed, so the task stays on screen.
      expect(find.text('Dark mode audit'), findsOneWidget);
    });

    testWidgets('of a late task takes a better reason, but not none', (
      tester,
    ) async {
      await open(
        tester,
        'task-dark',
        changes: {'days_late': 2, 'late_reason': 'I was ill.'},
      );
      expect(typed(tester, 'Reason for the delay'), 'I was ill.');
      await tester.enterText(field('Reason for the delay'), '');
      await send(tester, 'Save changes');
      expect(find.text('Give a reason for the delay.'), findsOneWidget);

      adapter.routes[change('task-dark')] = (_) => saved();
      await tester.enterText(field('Reason for the delay'), 'Flu, all week.');
      await send(tester, 'Save changes');
      expect(sent('task-dark'), [
        {
          'output_link': 'https://github.com/pixel-pioneers/web/pull/30',
          'late_reason': 'Flu, all week.',
        },
      ]);
      await letToastLeave(tester);
    });

    testWidgets('of a late task without a reason can add one', (tester) async {
      await open(tester, 'task-dark', changes: {'days_late': 2});
      expect(field('Reason for the delay (optional)'), findsOneWidget);
      await send(tester, 'Save changes');
      expect(find.text('Save changes'), findsNothing, reason: 'none needed');
    });
  });

  group('leaving', () {
    testWidgets('asks first once something was typed', (tester) async {
      await open(tester, 'task-checklist');
      await tester.enterText(field('Link to your work'), 'h');
      await tester.pump();
      await goBack(tester);
      expect(find.textContaining('Discard'), findsWidgets);
      expect(field('Link to your work'), findsOneWidget);
    });

    testWidgets('an untouched form just closes, with the task still there', (
      tester,
    ) async {
      await open(tester, 'task-checklist');
      await goBack(tester);
      expect(field('Link to your work'), findsNothing);
      expect(find.text('Onboarding checklist'), findsOneWidget);
      expect(find.widgetWithText(MuPill, 'In progress'), findsOneWidget);
    });
  });

  group('opened by a link', () {
    Future<void> openLink(WidgetTester tester, String id) =>
        pumpIntern(tester, adapter, '/intern/tasks/$id/submit');

    testWidgets('it leads to the task once it is submitted', (tester) async {
      serveInternTask(adapter, 'task-checklist');
      await openLink(tester, 'task-checklist');
      final reload = Completer<void>();
      adapter.routes[change('task-checklist')] = (_) {
        serveInternTask(adapter, 'task-checklist', {
          'status': 'WAITING_FOR_REVIEW',
          'output_link': _link,
        });
        adapter.holds[detail('task-checklist')] = reload.future;
        return saved();
      };
      await tester.enterText(field('Link to your work'), _link);
      await send(tester);

      expect(field('Link to your work'), findsNothing);
      // The page doesn't show the old state.
      expect(find.text('Onboarding checklist'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);
      reload.complete();
      await settleIntern(tester);
      expect(find.widgetWithText(MuPill, 'Waiting for review'), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('a verified task leads to its page', (tester) async {
      serveInternTask(adapter, 'task-otp');
      await openLink(tester, 'task-otp');
      expect(find.text('This task can’t be changed'), findsOneWidget);

      await tester.tap(find.text('See the task'));
      await settleIntern(tester);
      expect(find.widgetWithText(MuPill, 'Appraised'), findsOneWidget);
    });

    testWidgets('a failed load can be tried again', (tester) async {
      adapter.routes[detail('task-checklist')] = (_) =>
          internRefusal('Down.', status: 500);
      await openLink(tester, 'task-checklist');
      serveInternTask(adapter, 'task-checklist');
      final reply = Completer<void>();
      adapter.holds[detail('task-checklist')] = reply.future;
      await tester.tap(find.text('Retry'));
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.byType(MuDotsLoader), findsOneWidget);

      reply.complete();
      await settleIntern(tester);
      expect(field('Link to your work'), findsOneWidget);
    });
  });

  testWidgets('the fields wait for the task as it is now', (tester) async {
    serveInternTask(adapter, 'task-search');
    await pumpIntern(tester, adapter, '/intern/tasks/task-search');
    // The link was changed on the web after this page was loaded.
    serveInternTask(adapter, 'task-search', {'output_link': _link});
    final reply = Completer<void>();
    adapter.holds[detail('task-search')] = reply.future;
    await tester.tap(find.text('Submit task'));
    await settleIntern(tester);
    expect(field('Link to your work'), findsNothing);

    reply.complete();
    await settleIntern(tester);
    expect(typed(tester, 'Link to your work'), _link);
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    await open(tester, 'task-notes', size: const Size(360, 640), textScale: 2);
    expect(tester.takeException(), isNull);
    await send(tester);
    // The first field that is wrong is brought into view.
    expect(
      find.text('Enter the link to your work.').hitTestable(),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
