import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _list = 'GET $internBase/timesheets/';
const _prefill = 'GET $internBase/timesheets/prefill/';
const _save = 'POST $internBase/timesheets/';
const _form = '/intern/timesheets/new';

const _description = 'Reviewed two pull requests and wrote the notes.';

/// Logging a day: today is Wednesday 30 December 2026, and Tuesday is logged.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() {
    adapter = internAdapter();
    adapter.routes[_save] = (_) =>
        FakeResponse(200, loadFixture('serializer/intern_timesheet_saved'));
  });

  /// Noon in India.
  DateTime noon(int year, int month, int day) =>
      DateTime.utc(year, month, day, 6, 30);

  /// Opens the form at [location].
  Future<GoRouter> pump(
    WidgetTester tester, {
    String location = _form,
    DateTime Function()? clock,
    Size size = const Size(360, 1700),
    double textScale = 1,
  }) => pumpIntern(
    tester,
    adapter,
    location,
    clock: clock,
    size: size,
    textScale: textScale,
  );

  /// Opens the form from the month, as an intern does.
  Future<void> open(WidgetTester tester) async {
    await pump(tester, location: '/intern/timesheets');
    await tester.tap(find.widgetWithText(MuButton, 'Log today'));
    await settleIntern(tester);
  }

  Finder field(String label) => find.widgetWithText(MuTextField, label);

  String typed(WidgetTester tester, String label) => tester
      .widget<EditableText>(
        find.descendant(of: field(label), matching: find.byType(EditableText)),
      )
      .controller
      .text;

  Finder chip(String label) => find.widgetWithText(MuFilterChip, label);

  bool isPicked(WidgetTester tester, String label) =>
      tester.widget<MuFilterChip>(chip(label)).selected;

  Finder task(String title) => find.widgetWithText(MuCheckboxTile, title);

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pump();
  }

  Future<void> fillIn(WidgetTester tester, {String hours = '6'}) async {
    await tester.enterText(field('Hours worked'), hours);
    await tester.enterText(field('What you did'), _description);
    await tester.pump();
  }

  Future<void> save(WidgetTester tester) async {
    await tester.tap(find.widgetWithText(MuButton, 'Save timesheet'));
    await settleIntern(tester);
  }

  /// What was sent, in order.
  List<Object?> sent() => [
    for (final request in adapter.requests)
      if ('${request.method} ${request.uri.path}' == _save) request.data,
  ];

  /// Makes the backend have a timesheet for the 30th with [changes], beside
  /// the recorded ones.
  void logOnTheWeb([Map<String, dynamic> changes = const {}]) {
    final month =
        loadFixtureResponse('serializer/intern_timesheets_december')!
            as Map<String, dynamic>;
    final sheets = (month['data'] as List<dynamic>)
        .cast<Map<String, dynamic>>();
    adapter.routes[_list] = (request) =>
        request.uri.queryParameters['search'] == '2026-12'
        ? FakeResponse(
            200,
            internPageOf([
              {
                ...sheets.first,
                'id': 'sheet-dec-30',
                'entry_date': '2026-12-30',
                ...changes,
              },
              ...sheets,
            ]),
          )
        : internTimesheetsOf(request);
  }

  FakeResponse taken() =>
      FakeResponse(409, loadFixture('serializer/intern_timesheet_duplicate'));

  group('the day', () {
    testWidgets('is today, when that is the only one', (tester) async {
      await pump(tester);
      expect(isPicked(tester, 'Today, Wed 30 Dec'), isTrue);
      expect(find.byType(MuFilterChip), findsOneWidget);
    });

    testWidgets('is the one that was asked for', (tester) async {
      await pump(
        tester,
        location: '$_form?day=2026-12-30',
        clock: () => noon(2026, 12, 31),
      );
      expect(isPicked(tester, 'Yesterday, Wed 30 Dec'), isTrue);
      expect(isPicked(tester, 'Today, Thu 31 Dec'), isFalse);

      await tap(tester, chip('Today, Thu 31 Dec'));
      await fillIn(tester);
      await save(tester);
      expect((sent().single! as Map)['entry_date'], '2026-12-31');
      await letToastLeave(tester);
    });

    testWidgets('isn’t picked for the intern when that one is over', (
      tester,
    ) async {
      await pump(tester, location: '$_form?day=2026-12-23');
      expect(isPicked(tester, 'Today, Wed 30 Dec'), isFalse);
      await fillIn(tester);
      await save(tester);
      expect(find.text('Pick a day.'), findsOneWidget);
      expect(sent(), isEmpty);

      await tap(tester, chip('Today, Wed 30 Dec'));
      expect(find.text('Pick a day.'), findsNothing);
      await save(tester);
      expect(sent(), hasLength(1));
      await letToastLeave(tester);
    });

    testWidgets('isn’t one of leave, also once that can’t be loaded again', (
      tester,
    ) async {
      const leave = 'GET $internBase/leave/';
      adapter.routes[leave] = (_) => FakeResponse(
        200,
        internPageOf([
          internLeaveJson('leave-trip', {
            'start_date': '2026-12-30',
            'end_date': '2026-12-30',
          }),
        ]),
      );
      await pump(tester, clock: () => noon(2026, 12, 31));
      expect(isPicked(tester, 'Today, Thu 31 Dec'), isTrue);
      expect(find.byType(MuFilterChip), findsOneWidget);

      adapter
        ..routes[leave] = ((_) => const FakeResponse(-1, null))
        ..routes[_save] = (_) => internRefusal('Try again later.');
      await fillIn(tester);
      await save(tester);
      expect(find.text('Try again later.'), findsOneWidget);
      expect(sentTo(adapter, leave), hasLength(2));
      expect(find.byType(MuFilterChip), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('is today for a link without a real one', (tester) async {
      await pump(
        tester,
        location: '$_form?day=soon',
        clock: () => noon(2026, 12, 31),
      );
      expect(isPicked(tester, 'Today, Thu 31 Dec'), isTrue);
      expect(isPicked(tester, 'Yesterday, Wed 30 Dec'), isFalse);
    });

    testWidgets('stays the same one past midnight', (tester) async {
      var now = internTestNow;
      await pump(tester, clock: () => now);
      await fillIn(tester);

      now = noon(2026, 12, 31);
      await leaveAndComeBack(tester);
      expect(isPicked(tester, 'Yesterday, Wed 30 Dec'), isTrue);
      expect(isPicked(tester, 'Today, Thu 31 Dec'), isFalse);
      expect(typed(tester, 'What you did'), _description);
      await save(tester);
      expect((sent().single! as Map)['entry_date'], '2026-12-30');
      await letToastLeave(tester);
    });
  });

  group('nothing to log', () {
    testWidgets('because both days are logged', (tester) async {
      logOnTheWeb();
      await pump(tester);
      expect(find.text('Nothing to log'), findsOneWidget);
      expectNothingPictured(tester);
      expect(find.text('Today and yesterday are logged.'), findsOneWidget);
      expect(find.text('Save timesheet'), findsNothing);

      await tester.tap(find.text('See your timesheets'));
      await settleIntern(tester);
      expect(find.text('December 2026'), findsOneWidget);
    });

    testWidgets('on leave', (tester) async {
      adapter.routes[_prefill] = (_) => FakeResponse(
        200,
        loadFixture('serializer/intern_timesheet_prefill_on_leave'),
      );
      await pump(tester);
      expect(find.text('Nothing to log'), findsOneWidget);
      expect(
        find.text('You’re on approved leave, so there’s nothing to log.'),
        findsOneWidget,
      );
    });

    testWidgets('before the internship starts', (tester) async {
      adapter.routes[_prefill] = (_) => FakeResponse(
        400,
        loadFixture('serializer/intern_timesheet_prefill_upcoming'),
      );
      await pump(tester);
      expect(
        find.text(
          'Your internship starts on 01 Feb 2027. You can’t log days now.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('for someone who isn’t active, if only their status says so', (
      tester,
    ) async {
      adapter
        ..routes[_prefill] = ((_) => internRefusal('Down.', status: 500))
        ..routes['GET $internBase/overview/status/'] = (_) => FakeResponse(
          200,
          internFixture('intern_status', {'status': 'INACTIVE'}),
        );
      await pump(tester);
      expect(find.text('Nothing to log'), findsOneWidget);
      expect(
        find.text('Your internship isn’t active. You can’t log days now.'),
        findsOneWidget,
      );
    });

    testWidgets('any more, since the page below was loaded', (tester) async {
      await pump(tester, location: '/intern/timesheets');
      logOnTheWeb();
      await tester.tap(find.widgetWithText(MuButton, 'Log today'));
      await settleIntern(tester);
      expect(find.text('Nothing to log'), findsOneWidget);

      await tester.tap(find.text('See your timesheets'));
      await settleIntern(tester);
      // The page below knows by now, too.
      expect(find.text('Today and yesterday are logged.'), findsOneWidget);
      expect(find.textContaining('Log '), findsNothing);
    });
  });

  testWidgets('a failed load says so, and Retry loads it', (tester) async {
    adapter.routes[_list] = (_) => internRefusal('Down.', status: 500);
    await pump(tester);
    expect(find.text('Save timesheet'), findsNothing);

    final reply = Completer<void>();
    adapter
      ..routes[_list] = internTimesheetsOf
      ..holds[_list] = reply.future;
    await tester.tap(find.text('Retry'));
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.byType(MuDotsLoader), findsOneWidget);
    reply.complete();
    await settleIntern(tester);
    expect(field('Hours worked'), findsOneWidget);
  });

  group('saving', () {
    testWidgets('sends the day, the hours and what was done', (tester) async {
      await open(tester);
      await fillIn(tester, hours: ' 7,5 ');
      await save(tester);

      expect(sent(), [
        {'entry_date': '2026-12-30', 'hours': 7.5, 'description': _description},
      ]);
      expect(
        find.text('Timesheet saved. You can change it until Fri 1 Jan.'),
        findsOneWidget,
      );
      expect(field('Hours worked'), findsNothing);
      expect(find.text('December 2026'), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('sends the tasks and the notes, too', (tester) async {
      await open(tester);
      await fillIn(tester);
      await tap(tester, task('Onboarding checklist'));
      expect(isPicked(tester, 'In progress'), isTrue);
      await tap(tester, chip('On hold'));
      await tester.enterText(field('Remark (optional)'), ' Waiting for copy ');
      await tester.enterText(
        field('What held you up (optional)'),
        'The copy is late.',
      );
      await tester.enterText(
        field('End of day note (optional)'),
        'Icons tomorrow.',
      );
      await save(tester);

      expect(sent(), [
        {
          'entry_date': '2026-12-30',
          'hours': 6.0,
          'description': _description,
          'task': [
            {
              'task_id': 'task-checklist',
              'status': 'ON_HOLD',
              'remark': 'Waiting for copy',
            },
          ],
          'blockers': 'The copy is late.',
          'end_of_day_note': 'Icons tomorrow.',
        },
      ]);
      await letToastLeave(tester);
    });

    testWidgets('waits, with everything switched off, and sends once', (
      tester,
    ) async {
      await open(tester);
      await fillIn(tester);
      await tap(tester, task('Onboarding checklist'));
      final reply = Completer<void>();
      adapter.holds[_save] = reply.future;
      final button = find.widgetWithText(MuButton, 'Save timesheet');
      await tester.tap(button);
      await tester.tap(button);
      await settleIntern(tester);

      for (final field in tester.widgetList<MuTextField>(
        find.byType(MuTextField),
      )) {
        expect(field.enabled, isFalse, reason: field.label);
      }
      for (final chip in tester.widgetList<MuFilterChip>(
        find.byType(MuFilterChip),
      )) {
        expect(chip.onTap, isNull, reason: chip.label);
      }
      for (final tile in tester.widgetList<MuCheckboxTile>(
        find.byType(MuCheckboxTile),
      )) {
        expect(tile.onChanged, isNull, reason: tile.label);
      }
      // It can't be left behind while it saves.
      await goBack(tester);
      expect(field('Hours worked'), findsOneWidget);
      expect(typed(tester, 'What you did'), _description);

      reply.complete();
      await settleIntern(tester);
      expect(sent(), hasLength(1));
      expect(field('Hours worked'), findsNothing);
      await letToastLeave(tester);
    });

    testWidgets('keeps the form as it is, also past midnight', (tester) async {
      var now = internTestNow;
      await pump(tester, clock: () => now);
      await fillIn(tester);
      final reply = Completer<void>();
      adapter.holds[_save] = reply.future;
      await save(tester);

      now = noon(2026, 12, 31);
      await leaveAndComeBack(tester);
      expect(chip('Today, Wed 30 Dec'), findsOneWidget);
      expect(find.byType(MuFilterChip), findsOneWidget);
      reply.complete();
      await settleIntern(tester);
      expect((sent().single! as Map)['entry_date'], '2026-12-30');
      await letToastLeave(tester);
    });

    testWidgets('takes the errors of the last attempt away', (tester) async {
      adapter.routes[_save] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_timesheet_refused'));
      await pump(tester);
      await fillIn(tester);
      await save(tester);
      final error = find.text('Description must be at least 30 characters.');
      expect(error, findsOneWidget);

      final reply = Completer<void>();
      adapter.holds[_save] = reply.future;
      await save(tester);
      expect(error, findsNothing);
      reply.complete();
      await settleIntern(tester);
      expect(error, findsOneWidget);
    });

    testWidgets('from a link leads to the month', (tester) async {
      await pump(tester);
      await fillIn(tester);
      final reload = Completer<void>();
      adapter.holds['GET $internBase/timesheets/'] = reload.future;
      await save(tester);
      expect(field('Hours worked'), findsNothing);
      expect(find.text('December 2026'), findsOneWidget);
      // Without the day that was logged it isn't up to date.
      expect(find.text('3 days, 20.25 hours'), findsNothing);
      expect(find.text('You can log today.'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);

      reload.complete();
      await settleIntern(tester);
      expect(find.text('3 days, 20.25 hours'), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('loads the tasks again only if some were named', (
      tester,
    ) async {
      const tasks = 'GET $internBase/tasks/mine/';
      final router = await pump(tester, location: '/intern/tasks');
      expect(sentTo(adapter, tasks), hasLength(1));

      router.go(_form);
      await settleIntern(tester);
      await fillIn(tester);
      await save(tester);
      router.go('/intern/tasks');
      await settleIntern(tester);
      expect(sentTo(adapter, tasks), hasLength(1));

      await letToastLeave(tester);
      router.go(_form);
      await settleIntern(tester);
      await fillIn(tester);
      await tap(tester, task('Onboarding checklist'));
      await save(tester);
      router.go('/intern/tasks');
      await settleIntern(tester);
      expect(sentTo(adapter, tasks), hasLength(2));
      await letToastLeave(tester);
    });
  });

  group('the tasks', () {
    testWidgets('are this week’s, with their status and deadline', (
      tester,
    ) async {
      await pump(tester);
      expect(
        [
          for (final tile in tester.widgetList<MuCheckboxTile>(
            find.byType(MuCheckboxTile),
          ))
            (tile.label, tile.subtitle),
        ],
        [
          ('Release notes page', 'Overdue · Was due Mon 28 Dec'),
          ('Search results page', 'In progress · Due today'),
          // Handed in: when it was due doesn't matter any more.
          ('Dark mode audit', 'In review'),
          ('Fix the footer links', 'Completed'),
          ('Icon set clean-up', 'Not started · Due Fri 1 Jan'),
          ('Onboarding checklist', 'In progress · Due Sat 2 Jan'),
          ('Storybook setup', 'On hold · Due Sun 3 Jan'),
        ],
      );
      expect(
        find.text('To submit a task, open it under Tasks.'),
        findsOneWidget,
      );
    });

    testWidgets('one with a link can be submitted here, others can’t', (
      tester,
    ) async {
      await open(tester);
      await tap(tester, task('Icon set clean-up'));
      expect(chip('In review'), findsNothing);
      await tap(tester, task('Icon set clean-up'));
      expect(chip('In progress'), findsNothing);

      await tap(tester, task('Search results page'));
      expect(find.text('Submits it with the link it has.'), findsNothing);
      await tap(tester, chip('In review'));
      expect(find.text('Submits it with the link it has.'), findsOneWidget);
      await fillIn(tester);
      await save(tester);
      expect((sent().single! as Map)['task'], [
        {'task_id': 'task-search', 'status': 'WAITING_FOR_REVIEW'},
      ]);
      await letToastLeave(tester);
    });

    testWidgets('one that is submitted keeps its status', (tester) async {
      await open(tester);
      await tap(tester, task('Dark mode audit'));
      expect(
        find.text('It’s submitted already, so its status stays the same.'),
        findsOneWidget,
      );
      expect(chip('In progress'), findsNothing);
      await tester.enterText(field('Remark (optional)'), 'Checked the menu');
      await fillIn(tester);
      await save(tester);
      expect((sent().single! as Map)['task'], [
        {
          'task_id': 'task-dark',
          'status': 'WAITING_FOR_REVIEW',
          'remark': 'Checked the menu',
        },
      ]);
      await letToastLeave(tester);
    });

    testWidgets('can be none', (tester) async {
      adapter.routes[_prefill] = (_) =>
          FakeResponse(200, internEnvelope({'tasks': <Object>[]}));
      await pump(tester);
      expect(find.text('No open task is due this week.'), findsOneWidget);
      expect(find.textContaining('To submit a task'), findsNothing);
    });

    testWidgets('can be loaded later, and nothing typed is lost', (
      tester,
    ) async {
      final works = adapter.routes[_prefill]!;
      adapter.routes[_prefill] = (_) => internRefusal('Down.', status: 500);
      await pump(tester);
      expect(find.text('Your tasks couldn’t be loaded.'), findsOneWidget);
      await fillIn(tester);

      final reply = Completer<void>();
      adapter
        ..routes[_prefill] = works
        ..holds[_prefill] = reply.future;
      await tester.tap(find.text('Retry'));
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text('Retry'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);

      reply.complete();
      await settleIntern(tester);
      expect(task('Onboarding checklist'), findsOneWidget);
      expect(typed(tester, 'What you did'), _description);
    });

    /// Makes the backend offer the recorded tasks from the one at [index] on.
    void offerFrom(int index) => adapter.routes[_prefill] = (_) {
      final prefill = internFixture('intern_timesheet_prefill');
      final response = prefill['response'] as Map<String, dynamic>;
      return FakeResponse(200, {
        ...prefill,
        'response': {
          ...response,
          'tasks': (response['tasks'] as List<dynamic>).sublist(index),
        },
      });
    };

    /// The remarks, from top to bottom.
    List<String> remarks(WidgetTester tester) => [
      for (final field in tester.widgetList<EditableText>(
        find.descendant(
          of: field('Remark (optional)'),
          matching: find.byType(EditableText),
        ),
      ))
        field.controller.text,
    ];

    testWidgets('each keeps its own remark when the list changes', (
      tester,
    ) async {
      await open(tester);
      await fillIn(tester);
      await tap(tester, task('Search results page'));
      await tester.enterText(field('Remark (optional)'), 'About the search');
      await tap(tester, task('Dark mode audit'));
      await tester.enterText(field('Remark (optional)').last, 'About the dark');
      // The one above them is verified while the form is open.
      offerFrom(1);
      adapter.routes[_save] = (_) => internRefusal('Down.', status: 500);
      await save(tester);
      await letToastLeave(tester);

      expect(task('Release notes page'), findsNothing);
      expect(remarks(tester), ['About the search', 'About the dark']);
      await save(tester);
      expect((sent().last! as Map)['task'], [
        {
          'task_id': 'task-search',
          'status': 'IN_PROGRESS',
          'remark': 'About the search',
        },
        {
          'task_id': 'task-dark',
          'status': 'WAITING_FOR_REVIEW',
          'remark': 'About the dark',
        },
      ]);
      await letToastLeave(tester);
    });

    testWidgets('one keeps its remark when its status changes', (tester) async {
      await open(tester);
      await fillIn(tester);
      await tap(tester, task('Search results page'));
      await tester.enterText(field('Remark (optional)'), 'Waiting for copy');
      await tap(tester, chip('On hold'));
      expect(remarks(tester), ['Waiting for copy']);
      await save(tester);
      expect((sent().single! as Map)['task'], [
        {
          'task_id': 'task-search',
          'status': 'ON_HOLD',
          'remark': 'Waiting for copy',
        },
      ]);
      await letToastLeave(tester);
    });

    testWidgets('stay while they are loaded again, and when that fails', (
      tester,
    ) async {
      var now = internTestNow;
      await pump(tester, clock: () => now);
      await tap(tester, task('Search results page'));
      final tiles = tester.widgetList(find.byType(MuCheckboxTile)).length;

      final reply = Completer<void>();
      adapter
        ..routes[_prefill] = ((_) => internRefusal('Down.', status: 500))
        ..holds[_prefill] = reply.future;
      now = noon(2026, 12, 31);
      await leaveAndComeBack(tester);
      expect(find.byType(MuCheckboxTile), findsNWidgets(tiles));
      expect(find.byType(MuDotsLoader), findsNothing);

      reply.complete();
      await settleIntern(tester);
      expect(chip('Today, Thu 31 Dec'), findsOneWidget);
      expect(find.byType(MuCheckboxTile), findsNWidgets(tiles));
      expect(field('Remark (optional)'), findsOneWidget);
      expect(find.text('Retry'), findsNothing);
    });

    testWidgets('one that was handed in meanwhile says so', (tester) async {
      await pump(tester);
      await fillIn(tester);
      await tap(tester, task('Onboarding checklist'));
      final works = adapter.routes[_save]!;
      adapter
        ..routes[_save] = ((_) => internRefusal('Try again.'))
        // Since the form was opened.
        ..routes[_prefill] = (_) => FakeResponse(
          200,
          internEnvelope({
            'tasks': [
              {
                'task_id': 'task-checklist',
                'title': 'Onboarding checklist',
                'status': 'WAITING_FOR_REVIEW',
              },
            ],
          }),
        );
      await save(tester);
      expect(
        find.text('It’s submitted already, so its status stays the same.'),
        findsOneWidget,
      );
      await letToastLeave(tester);

      adapter.routes[_save] = works;
      await save(tester);
      expect(
        [for (final each in sent()) (each! as Map)['task']],
        [
          for (final status in ['IN_PROGRESS', 'WAITING_FOR_REVIEW'])
            [
              {'task_id': 'task-checklist', 'status': status},
            ],
        ],
      );
      await letToastLeave(tester);
    });

    testWidgets('one the Lead sent back meanwhile isn’t handed in again', (
      tester,
    ) async {
      await pump(tester);
      await fillIn(tester);
      await tap(tester, task('Dark mode audit'));
      await tester.enterText(field('Remark (optional)'), 'Fixed the links');
      final works = adapter.routes[_save]!;
      adapter
        ..routes[_save] = ((_) => const FakeResponse(-1, null))
        // Since the form was opened.
        ..routes[_prefill] = (_) => FakeResponse(
          200,
          internEnvelope({
            'tasks': [
              {
                'task_id': 'task-dark',
                'title': 'Dark mode audit',
                'status': 'IN_PROGRESS',
                'output_link': 'https://github.com/pixel-pioneers/web/pull/30',
              },
            ],
          }),
        );
      await save(tester);
      await letToastLeave(tester);
      expect(isPicked(tester, 'In progress'), isTrue);
      expect(isPicked(tester, 'In review'), isFalse);

      adapter.routes[_save] = works;
      await save(tester);
      expect((sent().last! as Map)['task'], [
        {
          'task_id': 'task-dark',
          'status': 'IN_PROGRESS',
          'remark': 'Fixed the links',
        },
      ]);
      await letToastLeave(tester);
    });

    testWidgets('one that was taken off isn’t put back by its remark', (
      tester,
    ) async {
      await pump(tester);
      await tap(tester, task('Search results page'));
      await tester.showKeyboard(field('Remark (optional)'));
      // Both in one frame.
      await tester.tap(task('Search results page'));
      tester.testTextInput.enterText('Late');
      await tester.pump();
      expect(field('Remark (optional)'), findsNothing);
    });

    testWidgets('a ticked one stays when another week begins', (tester) async {
      // Late on a Sunday.
      var now = DateTime.utc(2026, 12, 27, 17);
      await pump(tester, clock: () => now);
      await fillIn(tester);
      await tap(tester, task('Search results page'));
      await tap(tester, chip('On hold'));
      await tester.enterText(field('Remark (optional)'), 'Waiting for copy');

      now = now.add(const Duration(hours: 2));
      adapter.routes[_prefill] = (_) =>
          FakeResponse(200, internEnvelope({'tasks': <Object>[]}));
      await leaveAndComeBack(tester);
      expect(find.byType(MuCheckboxTile), findsOneWidget);
      expect(remarks(tester), ['Waiting for copy']);
      expect(isPicked(tester, 'Yesterday, Sun 27 Dec'), isTrue);

      await save(tester);
      expect((sent().single! as Map)['task'], [
        {
          'task_id': 'task-search',
          'status': 'ON_HOLD',
          'remark': 'Waiting for copy',
        },
      ]);
      await letToastLeave(tester);
    });

    testWidgets('one that was verified can be taken off again', (tester) async {
      await open(tester);
      await fillIn(tester);
      await tap(tester, task('Release notes page'));
      final works = adapter.routes[_save]!;
      const verified = 'Task is already verified.';
      adapter.routes[_save] = (_) => const FakeResponse(400, {
        'hasError': true,
        'statusCode': 400,
        'message': {'general': <String>[]},
        'response': {
          'task': [verified],
        },
      });
      offerFrom(1);
      await save(tester);
      expect(find.text(verified), findsOneWidget);
      expect(task('Release notes page'), findsOneWidget);

      await tap(tester, task('Release notes page'));
      adapter.routes[_save] = works;
      await save(tester);
      expect((sent().last! as Map).containsKey('task'), isFalse);
      await letToastLeave(tester);
    });
  });

  group('what is wrong', () {
    testWidgets('is said under the fields, and nothing is sent', (
      tester,
    ) async {
      await pump(tester);
      await save(tester);
      expect(find.text('Enter how many hours you worked.'), findsOneWidget);
      expect(
        find.text('Write what you did, in at least 30 characters.'),
        findsOneWidget,
      );
      expect(sent(), isEmpty);

      await tester.enterText(field('Hours worked'), '25');
      await tester.pump();
      expect(find.text('Enter how many hours you worked.'), findsNothing);
      await save(tester);
      expect(find.text('A day has at most 24 hours.'), findsOneWidget);
    });

    testWidgets('is a text that is too long, and it isn’t cut', (tester) async {
      await pump(tester);
      await fillIn(tester);
      const limits = {
        'What you did': 2000,
        'What held you up (optional)': 1000,
        'End of day note (optional)': 1000,
      };
      for (final MapEntry(key: label, value: max) in limits.entries) {
        await tester.enterText(field(label), 'a' * (max + 1));
      }
      await save(tester);
      expect(sent(), isEmpty);
      for (final MapEntry(key: label, value: max) in limits.entries) {
        expect(typed(tester, label), hasLength(max + 1));
        expect(
          tester.widget<MuTextField>(field(label)).error,
          'Use at most ${max == 2000 ? '2,000' : '1,000'} characters.',
        );
      }
    });

    testWidgets('the length is counted while typing', (tester) async {
      await pump(tester);
      expect(find.text('0 of at least 30 characters'), findsOneWidget);
      await tester.enterText(field('What you did'), ' Planned it. ');
      await tester.pump();
      expect(find.text('11 of at least 30 characters'), findsOneWidget);
      await tester.enterText(field('What you did'), 'a' * 30);
      await tester.pump();
      expect(find.text('30 of 2,000 characters'), findsOneWidget);
    });

    testWidgets('hours that aren’t a number are refused, not guessed', (
      tester,
    ) async {
      await pump(tester);
      // 15 minutes, not 15 hours.
      await fillIn(tester, hours: '0:15');
      await save(tester);
      expect(find.text('Enter a number, like 7.5.'), findsOneWidget);
      expect(typed(tester, 'Hours worked'), '0:15');
      expect(sent(), isEmpty);
    });
  });

  group('a refusal', () {
    testWidgets('of a field is under that field', (tester) async {
      adapter.routes[_save] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_timesheet_refused'));
      await pump(tester);
      await fillIn(tester);
      await save(tester);
      expect(
        find.text('Description must be at least 30 characters.'),
        findsOneWidget,
      );
      expect(find.text('A valid number is required.'), findsOneWidget);
      expect(typed(tester, 'What you did'), _description);
      expect(field('Hours worked'), findsOneWidget);
    });

    testWidgets('of a task is under the tasks', (tester) async {
      adapter.routes[_save] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_timesheet_no_link'));
      await pump(tester);
      await fillIn(tester);
      await tap(tester, task('Icon set clean-up'));
      await save(tester);
      expect(find.textContaining('requires an output_link'), findsOneWidget);
      // Gone as soon as the tasks change.
      await tap(tester, task('Icon set clean-up'));
      expect(find.textContaining('requires an output_link'), findsNothing);
    });

    testWidgets('of a day is under the day', (tester) async {
      adapter.routes[_save] = (_) => const FakeResponse(400, {
        'hasError': true,
        'statusCode': 400,
        'message': {'general': <String>[]},
        'response': {
          'entry_date': ['You weren’t in the program on that date.'],
        },
      });
      await pump(tester);
      await fillIn(tester);
      await save(tester);
      expect(
        find.text('You weren’t in the program on that date.'),
        findsOneWidget,
      );
    });

    testWidgets('of a field is said at once', (tester) async {
      await pump(tester);
      await fillIn(tester);
      adapter.routes[_save] = (_) {
        // What can be logged now takes long to load.
        adapter.holds[_prefill] = Completer<void>().future;
        return FakeResponse(
          400,
          loadFixture('serializer/intern_timesheet_refused'),
        );
      };
      await save(tester);
      expect(find.text('A valid number is required.'), findsOneWidget);
      expect(tester.widget<MuButton>(find.byType(MuButton)).loading, isFalse);
    });

    for (final (refusal, says) in [
      (() => internRefusal('You are on leave.'), 'You are on leave.'),
      (taken, 'You already have a timesheet for this day.'),
    ]) {
      testWidgets('“$says” waits until the days are loaded again', (
        tester,
      ) async {
        await pump(tester);
        await fillIn(tester);
        final reload = Completer<void>();
        adapter.routes[_save] = (_) {
          adapter.holds[_prefill] = reload.future;
          return refusal();
        };
        bool isSaving() =>
            tester.widget<MuButton>(find.byType(MuButton)).loading;
        await save(tester);
        expect(isSaving(), isTrue);
        expect(find.text(says), findsNothing);

        reload.complete();
        await settleIntern(tester);
        expect(isSaving(), isFalse);
        expect(find.text(says), findsOneWidget);
        await letToastLeave(tester);
      });
    }

    testWidgets('of the whole keeps what was typed, to send it again', (
      tester,
    ) async {
      final works = adapter.routes[_save]!;
      adapter
        ..routes[_save] = ((_) => internRefusal(
          'You are currently on approved leave and cannot submit a timesheet.',
        ))
        ..routes[_prefill] = (_) => FakeResponse(
          200,
          loadFixture('serializer/intern_timesheet_prefill_on_leave'),
        );
      // The leave was approved while the form was open.
      final before = adapter.routes[_prefill]!;
      adapter.routes[_prefill] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_timesheet_prefill'));
      await pump(tester);
      await fillIn(tester);
      adapter.routes[_prefill] = before;
      await save(tester);

      expect(find.textContaining('currently on approved leave'), findsOne);
      expect(typed(tester, 'What you did'), _description);
      expect(isPicked(tester, 'Today, Wed 30 Dec'), isTrue);
      await letToastLeave(tester);

      adapter.routes[_save] = works;
      await save(tester);
      expect(sent(), hasLength(2));
      await letToastLeave(tester);
    });
  });

  testWidgets('a day that is over is said to be, and the new one is offered', (
    tester,
  ) async {
    var now = noon(2026, 12, 31);
    await pump(tester, clock: () => now);
    await tap(tester, chip('Yesterday, Wed 30 Dec'));
    await fillIn(tester);

    // Midnight passes while the form is open.
    now = noon(2027, 1, 1);
    adapter.routes[_save] = (_) => FakeResponse(
      400,
      loadFixture('serializer/intern_timesheet_refused_old'),
    );
    await save(tester);
    expect(
      find.text('Timesheets can only be submitted for today or yesterday.'),
      findsOneWidget,
    );
    expect(
      [
        for (final chip in tester.widgetList<MuFilterChip>(
          find.byType(MuFilterChip),
        ))
          (chip.label, chip.selected),
      ],
      [
        ('Today, Fri 1 Jan', false),
        ('Yesterday, Thu 31 Dec', false),
        ('Wed 30 Dec', true),
      ],
    );
    expect(typed(tester, 'What you did'), _description);
  });

  group('a day that is logged already', () {
    testWidgets('is said under the day, and the text stays', (tester) async {
      await open(tester);
      await fillIn(tester);
      adapter.routes[_save] = (_) {
        logOnTheWeb();
        return taken();
      };
      await save(tester);
      expect(
        find.text('You already have a timesheet for this day.'),
        findsOneWidget,
      );
      expect(isPicked(tester, 'Today, Wed 30 Dec'), isTrue);
      expect(typed(tester, 'What you did'), _description);
      expect(field('Hours worked'), findsOneWidget);
    });

    testWidgets('isn’t offered any more once another is picked', (
      tester,
    ) async {
      await pump(tester, clock: () => noon(2026, 12, 31));
      await fillIn(tester);
      adapter.routes[_save] = (_) {
        logOnTheWeb({'entry_date': '2026-12-31'});
        return taken();
      };
      await save(tester);
      expect(isPicked(tester, 'Today, Thu 31 Dec'), isTrue);

      await tap(tester, chip('Yesterday, Wed 30 Dec'));
      expect(chip('Today, Thu 31 Dec'), findsNothing);
      expect(isPicked(tester, 'Yesterday, Wed 30 Dec'), isTrue);
    });

    testWidgets('is fine when it is this one: only the answer was lost', (
      tester,
    ) async {
      await open(tester);
      await fillIn(tester);
      adapter.routes[_save] = (_) {
        logOnTheWeb({'hours': '6.00', 'description': _description});
        return const FakeResponse(-1, null);
      };
      await save(tester);
      expect(find.textContaining('Could not reach the server'), findsOne);
      await letToastLeave(tester);

      adapter.routes[_save] = (_) => taken();
      await save(tester);
      expect(find.textContaining('Timesheet saved.'), findsOneWidget);
      expect(field('Hours worked'), findsNothing);
      expect(find.text('Today and yesterday are logged.'), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('isn’t this one once a task says something else', (
      tester,
    ) async {
      await open(tester);
      await fillIn(tester);
      await tap(tester, task('Onboarding checklist'));
      adapter.routes[_save] = (_) {
        logOnTheWeb({
          'hours': '6.00',
          'description': _description,
          'task': [
            {
              'task_id': 'task-checklist',
              'title': 'Onboarding checklist',
              'status': 'IN_PROGRESS',
              'remark': '',
            },
          ],
        });
        return const FakeResponse(-1, null);
      };
      await save(tester);
      await letToastLeave(tester);

      adapter.routes[_save] = (_) => taken();
      await tap(tester, chip('On hold'));
      await save(tester);
      expect(
        find.text('You already have a timesheet for this day.'),
        findsOneWidget,
      );
      expect(find.textContaining('Timesheet saved.'), findsNothing);
      expect(isPicked(tester, 'On hold'), isTrue);
    });

    testWidgets('is said also when the month can’t be loaded', (tester) async {
      await open(tester);
      await fillIn(tester);
      adapter.routes[_save] = (_) {
        adapter.routes[_list] = (_) => internRefusal('Down.', status: 500);
        return taken();
      };
      await save(tester);
      expect(
        find.text('You already have a timesheet for this day.'),
        findsOneWidget,
      );
    });
  });

  testWidgets('offline it says so, and can be sent again', (tester) async {
    await open(tester);
    await fillIn(tester);
    final works = adapter.routes[_save]!;
    adapter.routes[_save] = (_) => const FakeResponse(-1, null);
    await save(tester);
    expect(find.textContaining('Could not reach the server'), findsOneWidget);
    expect(typed(tester, 'What you did'), _description);
    await letToastLeave(tester);

    adapter.routes[_save] = works;
    await save(tester);
    expect(sent(), hasLength(2));
    expect(find.textContaining('Timesheet saved.'), findsOneWidget);
    await letToastLeave(tester);
  });

  group('leaving', () {
    Future<void> leave(WidgetTester tester, {required bool asks}) async {
      await goBack(tester);
      expect(
        find.textContaining('Discard'),
        asks ? findsWidgets : findsNothing,
      );
      expect(field('Hours worked'), asks ? findsOneWidget : findsNothing);
    }

    testWidgets('an untouched form just closes', (tester) async {
      await open(tester);
      await leave(tester, asks: false);
    });

    testWidgets('asks first once something was typed', (tester) async {
      await open(tester);
      await tester.enterText(field('Hours worked'), '6');
      await tester.pump();
      await leave(tester, asks: true);
    });

    testWidgets('asks first once a task was ticked', (tester) async {
      await open(tester);
      await tap(tester, task('Onboarding checklist'));
      await leave(tester, asks: true);
    });

    testWidgets('asks first once another day was picked', (tester) async {
      await pump(
        tester,
        location: '/intern/timesheets',
        clock: () => noon(2026, 12, 31),
      );
      await tester.tap(find.widgetWithText(MuButton, 'Log today'));
      await settleIntern(tester);
      await tap(tester, chip('Yesterday, Wed 30 Dec'));
      await leave(tester, asks: true);
    });
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    await pump(tester, size: const Size(360, 640), textScale: 2);
    expect(tester.takeException(), isNull);
    await tester.ensureVisible(task('Search results page'));
    await tap(tester, task('Search results page'));
    await tester.ensureVisible(field('End of day note (optional)'));
    await settleIntern(tester);
    await save(tester);
    expect(tester.takeException(), isNull);
    // The first field that is wrong is brought into view.
    expect(
      find.text('Enter how many hours you worked.').hitTestable(),
      findsOneWidget,
    );
  });
}
