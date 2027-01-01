import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _list = 'GET $internBase/timesheets/';
const _prefill = 'GET $internBase/timesheets/prefill/';
const _status = 'GET $internBase/overview/status/';

/// The month: what can be logged now, the calendar, and what was logged.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() => adapter = internAdapter());

  Future<void> pump(
    WidgetTester tester, {
    DateTime Function()? clock,
    Size size = const Size(360, 1200),
    double textScale = 1,
  }) => pumpIntern(
    tester,
    adapter,
    '/intern/timesheets',
    clock: clock,
    size: size,
    textScale: textScale,
  );

  /// Noon in India.
  DateTime noon(int year, int month, int day) =>
      DateTime.utc(year, month, day, 6, 30);

  /// A day in the calendar, by what a screen reader says.
  Finder day(String says) => find.byWidgetPredicate(
    (widget) => widget is Semantics && widget.properties.label == says,
  );

  bool isButton(WidgetTester tester, String says) =>
      tester.widget<Semantics>(day(says)).properties.button!;

  bool isOn(WidgetTester tester, String arrow) =>
      tester
          .widget<MuIconButton>(
            find.ancestor(
              of: find.byTooltip(arrow),
              matching: find.byType(MuIconButton),
            ),
          )
          .onPressed !=
      null;

  /// The months that were asked for, in order.
  List<String?> months() => [
    for (final uri in sentTo(adapter, _list)) uri.queryParameters['search'],
  ];

  /// The recorded timesheet of a day in December, [changes] applied.
  Map<String, dynamic> sheet(
    String id, [
    Map<String, dynamic> changes = const {},
  ]) {
    final month =
        loadFixtureResponse('serializer/intern_timesheets_december')!
            as Map<String, dynamic>;
    final sheet = (month['data'] as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .singleWhere((sheet) => sheet['id'] == id);
    return {...sheet, ...changes};
  }

  /// Makes the backend answer with [sheets] for December.
  void answerDecember(List<Map<String, dynamic>> sheets) =>
      adapter.routes[_list] = (request) =>
          request.uri.queryParameters['search'] == '2026-12'
          ? FakeResponse(200, internPageOf(sheets))
          : internTimesheetsOf(request);

  testWidgets('the home leads to it', (tester) async {
    await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
    await tester.tap(find.text('Timesheets'));
    await settleIntern(tester);
    expect(find.text('December 2026'), findsOneWidget);
  });

  testWidgets('says what can be logged, and what was', (tester) async {
    await pump(tester);

    expect(find.text('You can log today.'), findsOneWidget);
    expect(find.widgetWithText(MuButton, 'Log today'), findsOneWidget);
    expect(find.text('3 days, 20.25 hours'), findsOneWidget);
    final rows = tester.widgetList<MuFeedRow>(find.byType(MuFeedRow));
    expect(
      [for (final row in rows) (row.subject, row.time)],
      [
        ('Tue 29 Dec', '8 hours'),
        ('Mon 28 Dec', '7 hours · 2 tasks · With a note'),
        ('Tue 22 Dec', '5.25 hours'),
      ],
    );
    expect(
      [for (final row in rows) (row.leading as MuFeedIcon).icon],
      [
        LucideIcons.clipboardCheck,
        // The Lead wrote something.
        LucideIcons.messageSquare,
        LucideIcons.clipboardCheck,
      ],
    );
    expect([for (final row in rows) row.divider], [true, true, false]);
    expect(find.textContaining('Finished the dark mode audit'), findsOneWidget);
    expect(months(), ['2026-12']);
  });

  testWidgets('a screen reader hears how each day stands', (tester) async {
    await pump(tester);

    expect(day('Tuesday 22 December, logged, 5.25 hours'), findsOneWidget);
    expect(day('Wednesday 30 December, today, can be logged'), findsOneWidget);
    expect(day('Wednesday 23 December, missed'), findsOneWidget);
    expect(day('Tuesday 15 December, on leave'), findsOneWidget);
    // A weekend, and a day to come.
    expect(day('Saturday 26 December'), findsOneWidget);
    expect(day('Thursday 31 December'), findsOneWidget);
    // Only what opens something is a button.
    expect(isButton(tester, 'Tuesday 22 December, logged, 5.25 hours'), true);
    expect(
      isButton(tester, 'Wednesday 30 December, today, can be logged'),
      true,
    );
    expect(isButton(tester, 'Tuesday 15 December, on leave'), true);
    expect(isButton(tester, 'Wednesday 23 December, missed'), false);
    expect(isButton(tester, 'Saturday 26 December'), false);
  });

  testWidgets('the legend and the days use the same words', (tester) async {
    await pump(tester);
    final calendar = tester.widget<MuMonthCalendar>(
      find.byType(MuMonthCalendar),
    );
    for (final (date, words) in [
      (22, 'Logged'),
      (30, 'Can be logged'),
      (23, 'Missed'),
      (15, 'On leave'),
    ]) {
      final day = calendar.dayOf(DateTime(2026, 12, date));
      expect(day.meaning, startsWith(words.toLowerCase()));
      expect(calendar.legend[day.mark], words);
      expect(find.text(words), findsOneWidget);
    }
  });

  group('leave', () {
    const leave = 'GET $internBase/leave/';

    /// Makes the backend have approved leave for these days of December.
    void approve(int first, int last) =>
        adapter.routes[leave] = (_) => FakeResponse(
          200,
          internPageOf([
            internLeaveJson('leave-trip', {
              'start_date': '2026-12-$first',
              'end_date': '2026-12-$last',
            }),
          ]),
        );

    testWidgets('opens the request it was asked for with', (tester) async {
      serveInternLeave(adapter, 'leave-trip');
      await pump(tester);
      await tester.tap(day('Tuesday 15 December, on leave'));
      await settleIntern(tester);
      expect(find.text('Casual leave'), findsOneWidget);
      expect(find.text('14–15 Dec 2026 · 2 days'), findsOneWidget);
    });

    testWidgets(
      'leaves nothing to log, though the backend says so only later',
      (tester) async {
        approve(30, 31);
        await pump(tester);
        expect(
          find.text('You’re on approved leave, so there’s nothing to log.'),
          findsOneWidget,
        );
        expect(find.byType(MuButton), findsNothing);
        expect(day('Wednesday 30 December, today, on leave'), findsOneWidget);
        expect(day('Thursday 31 December, on leave'), findsOneWidget);
      },
    );

    testWidgets('that isn’t known hides nothing, and no day is called missed', (
      tester,
    ) async {
      adapter.routes[leave] = (_) => internRefusal('Down.', status: 500);
      await pump(tester);
      expect(find.text('You can log today.'), findsOneWidget);
      expect(find.text('3 days, 20.25 hours'), findsOneWidget);
      expect(find.text('Retry'), findsNothing);
      expect(day('Wednesday 23 December'), findsOneWidget);

      approve(22, 23);
      await pullToRefresh(tester, find.byType(MuMonthCalendar));
      expect(day('Wednesday 23 December, on leave'), findsOneWidget);
      // Worked anyway.
      expect(day('Tuesday 22 December, logged, 5.25 hours'), findsOneWidget);
      expect(day('Tuesday 15 December, missed'), findsOneWidget);
    });
  });

  group('opens', () {
    setUp(
      () =>
          adapter.routes['GET $internBase/timesheets/sheet-dec-22/'] = (_) =>
              FakeResponse(200, internEnvelope(sheet('sheet-dec-22'))),
    );

    testWidgets('a logged day, from the calendar and from the list', (
      tester,
    ) async {
      await pump(tester);
      await tester.tap(day('Tuesday 22 December, logged, 5.25 hours'));
      await settleIntern(tester);
      expect(find.text('Tue 22 Dec 2026'), findsOneWidget);

      await goBack(tester);
      expect(find.text('Tue 22 Dec 2026'), findsNothing);
      await tester.tap(find.textContaining('Checked every list'));
      await settleIntern(tester);
      expect(find.text('Tue 22 Dec 2026'), findsOneWidget);

      // It said the same: the month isn't loaded again.
      await goBack(tester);
      expect(find.text('3 days, 20.25 hours'), findsOneWidget);
      expect(months(), ['2026-12']);
    });

    testWidgets('the form, with the day that was tapped', (tester) async {
      await pump(tester, clock: () => noon(2026, 12, 31));
      expect(find.text('You can log today and yesterday.'), findsOneWidget);
      expect(find.widgetWithText(MuButton, 'Log today'), findsOneWidget);

      await tester.tap(day('Wednesday 30 December, can be logged'));
      await settleIntern(tester);
      expect(find.text('Log a day'), findsOneWidget);
      expect(
        tester
            .widget<MuFilterChip>(
              find.widgetWithText(MuFilterChip, 'Yesterday, Wed 30 Dec'),
            )
            .selected,
        isTrue,
      );
    });
  });

  group('other months', () {
    testWidgets('back to the one the intern was added in, not further', (
      tester,
    ) async {
      await pump(tester);
      expect(isOn(tester, 'Next month'), isFalse);
      expect(isOn(tester, 'Previous month'), isTrue);

      await tester.tap(find.byTooltip('Previous month'));
      await settleIntern(tester);
      expect(find.text('November 2026'), findsOneWidget);
      expect(find.text('2 days, 13.5 hours'), findsOneWidget);
      expect(day('Friday 27 November, logged, 7.5 hours'), findsOneWidget);
      // They were added on Monday the 2nd.
      expect(day('Monday 2 November, missed'), findsOneWidget);
      expect(day('Sunday 1 November'), findsOneWidget);
      expect(isOn(tester, 'Previous month'), isFalse);
      expect(months(), ['2026-12', '2026-11']);

      await tester.tap(find.byTooltip('Next month'));
      await settleIntern(tester);
      expect(find.text('3 days, 20.25 hours'), findsOneWidget);

      // One that was on show already is there at once.
      await tester.tap(find.byTooltip('Previous month'));
      await settleIntern(tester);
      expect(find.text('2 days, 13.5 hours'), findsOneWidget);
      expect(months(), ['2026-12', '2026-11']);
    });

    testWidgets('no day of one is called missed before it is loaded', (
      tester,
    ) async {
      await pump(tester);
      final reply = Completer<void>();
      adapter.holds[_list] = reply.future;
      await tester.tap(find.byTooltip('Previous month'));
      await settleIntern(tester);
      expect(day('Monday 2 November'), findsOneWidget);
      expect(day('Friday 27 November'), findsOneWidget);

      reply.complete();
      await settleIntern(tester);
      expect(day('Monday 2 November, missed'), findsOneWidget);
    });

    testWidgets('the one before, for who was added on the 1st', (tester) async {
      adapter.routes[_status] = (_) => FakeResponse(
        200,
        internFixture('intern_status', {'join_date': '2026-12-01'}),
      );
      await pump(tester, clock: () => noon(2026, 12, 1));
      // They can log the day before, too.
      expect(find.text('You can log today and yesterday.'), findsOneWidget);
      await tester.tap(find.byTooltip('Previous month'));
      await settleIntern(tester);
      expect(day('Monday 30 November, can be logged'), findsOneWidget);
      expect(isOn(tester, 'Previous month'), isFalse);
    });

    testWidgets('names the team of days in an earlier one', (tester) async {
      await pump(tester);
      expect(find.textContaining('Pixel Pioneers'), findsNothing);

      await tester.tap(find.byTooltip('Previous month'));
      await settleIntern(tester);
      expect(find.text('7.5 hours · Backend Builders'), findsOneWidget);
    });

    testWidgets('one without a timesheet says so', (tester) async {
      adapter.routes[_status] = (_) => FakeResponse(
        200,
        internFixture('intern_status', {'join_date': '2026-10-12'}),
      );
      await pump(tester);
      await tester.tap(find.byTooltip('Previous month'));
      await settleIntern(tester);
      await tester.tap(find.byTooltip('Previous month'));
      await settleIntern(tester);

      expect(find.text('Nothing in October 2026.'), findsOneWidget);
      expect(day('Monday 12 October, missed'), findsOneWidget);
      // Before they were added nothing was missed.
      expect(day('Friday 9 October'), findsOneWidget);
    });

    testWidgets('go back without end while the first day isn’t known', (
      tester,
    ) async {
      adapter.routes[_status] = (_) => internRefusal('Down.', status: 500);
      await pump(tester);
      expect(find.text('You can log today.'), findsOneWidget);
      expect(find.text('Retry'), findsNothing);
      for (var i = 0; i < 3; i++) {
        await tester.tap(find.byTooltip('Previous month'));
        await settleIntern(tester);
      }
      expect(find.text('Nothing in September 2026.'), findsOneWidget);
      expect(find.textContaining('missed'), findsNothing);
      expect(isOn(tester, 'Previous month'), isTrue);
    });
  });

  group('when nothing can be logged', () {
    testWidgets('on leave it says so, and offers nothing', (tester) async {
      adapter.routes[_prefill] = (_) => FakeResponse(
        200,
        loadFixture('serializer/intern_timesheet_prefill_on_leave'),
      );
      await pump(tester);

      expect(
        find.text('You’re on approved leave, so there’s nothing to log.'),
        findsOneWidget,
      );
      expect(find.byType(MuButton), findsNothing);
      expect(day('Wednesday 30 December, today'), findsOneWidget);
      expect(find.text('3 days, 20.25 hours'), findsOneWidget);
    });

    testWidgets('someone who isn’t active is told so', (tester) async {
      adapter
        ..routes[_prefill] = ((_) => internRefusal('Not an active intern.'))
        ..routes[_status] = (_) => FakeResponse(
          200,
          internFixture('intern_status', {'status': 'INACTIVE'}),
        );
      await pump(tester);
      expect(
        find.text('Your internship isn’t active. You can’t log days now.'),
        findsOneWidget,
      );
      expect(find.byType(MuButton), findsNothing);
      expect(find.text('3 days, 20.25 hours'), findsOneWidget);
    });

    for (final (who, status, says) in [
      (
        'isn’t active',
        () => FakeResponse(
          200,
          internFixture('intern_status', {'status': 'INACTIVE'}),
        ),
        'Your internship isn’t active. You can’t log days now.',
      ),
      (
        'is in no team',
        () =>
            FakeResponse(400, loadFixture('serializer/intern_status_no_team')),
        'You’re not in an intern team. You can’t log days now.',
      ),
    ]) {
      testWidgets('someone who $who is told so by their status, too', (
        tester,
      ) async {
        adapter
          ..routes[_prefill] = ((_) => internRefusal('Down.', status: 500))
          ..routes[_status] = (_) => status();
        await pump(tester);
        expect(find.text(says), findsOneWidget);
        expect(find.byType(MuButton), findsNothing);
        expect(day('Wednesday 30 December, today'), findsOneWidget);
      });
    }

    testWidgets('after the internship everything can still be read', (
      tester,
    ) async {
      adapter.routes[_prefill] = (_) => FakeResponse(
        400,
        loadFixture('serializer/intern_timesheet_prefill_ended'),
      );
      // The internship ended on 5 January.
      await pump(tester, clock: () => noon(2027, 1, 12));

      expect(
        find.text(
          'Your internship ended on 05 Jan 2027. You can’t log days now.',
        ),
        findsOneWidget,
      );
      expect(find.byType(MuButton), findsNothing);
      expect(day('Tuesday 5 January, missed'), findsOneWidget);
      expect(day('Wednesday 6 January'), findsOneWidget);

      await tester.tap(find.byTooltip('Previous month'));
      await settleIntern(tester);
      expect(find.text('3 days, 20.25 hours'), findsOneWidget);
    });

    testWidgets('the last day still can be, on the day after it', (
      tester,
    ) async {
      adapter.routes[_prefill] = (_) => FakeResponse(
        400,
        loadFixture('serializer/intern_timesheet_prefill_ended'),
      );
      await pump(tester, clock: () => noon(2027, 1, 6));

      expect(
        find.text(
          'Your internship ended on 05 Jan 2027. '
          'You can still log your last day.',
        ),
        findsOneWidget,
      );
      expect(find.widgetWithText(MuButton, 'Log yesterday'), findsOneWidget);
      expect(day('Tuesday 5 January, can be logged'), findsOneWidget);
      expect(day('Wednesday 6 January, today'), findsOneWidget);
    });

    testWidgets('with both days logged there is no button', (tester) async {
      answerDecember([
        sheet('sheet-dec-29', {'id': 'new', 'entry_date': '2026-12-30'}),
        sheet('sheet-dec-29'),
      ]);
      await pump(tester);
      expect(find.text('Today and yesterday are logged.'), findsOneWidget);
      expect(find.byType(MuButton), findsNothing);
    });
  });

  testWidgets('not knowing the tasks doesn’t keep anyone from logging', (
    tester,
  ) async {
    adapter.routes[_prefill] = (_) => internRefusal('Down.', status: 500);
    await pump(tester);
    expect(find.text('You can log today.'), findsOneWidget);
    expect(find.widgetWithText(MuButton, 'Log today'), findsOneWidget);
    expect(find.text('Retry'), findsNothing);
  });

  group('a failure', () {
    testWidgets('is said once, and Retry loads it again', (tester) async {
      adapter.routes[_list] = (_) => internRefusal('Down.', status: 500);
      await pump(tester);

      expect(find.text('Retry'), findsOneWidget);
      // Nothing is claimed about a day or about what can be logged.
      expect(day('Wednesday 30 December, today'), findsOneWidget);
      expect(find.textContaining('Log '), findsNothing);

      final reply = Completer<void>();
      adapter
        ..routes[_list] = internTimesheetsOf
        ..holds[_list] = reply.future;
      await tester.tap(find.text('Retry'));
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text('Retry'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);

      reply.complete();
      await settleIntern(tester);
      expect(find.text('3 days, 20.25 hours'), findsOneWidget);
      expect(find.text('You can log today.'), findsOneWidget);
    });

    testWidgets('of this month doesn’t hide an earlier one', (tester) async {
      adapter.routes[_list] = (request) =>
          request.uri.queryParameters['search'] == '2026-12'
          ? internRefusal('Down.', status: 500)
          : internTimesheetsOf(request);
      await pump(tester);
      await tester.tap(find.byTooltip('Previous month'));
      await settleIntern(tester);

      expect(find.text('2 days, 13.5 hours'), findsOneWidget);
      // What can be logged isn't known: that is said above.
      expect(find.text('Retry'), findsOneWidget);
      expect(find.textContaining('Log '), findsNothing);

      adapter.routes[_list] = internTimesheetsOf;
      await tester.tap(find.text('Retry'));
      await settleIntern(tester);
      expect(find.text('You can log today.'), findsOneWidget);
      expect(find.text('Retry'), findsNothing);
      expect(find.text('2 days, 13.5 hours'), findsOneWidget);
    });

    testWidgets('of a refresh keeps the page, and is said', (tester) async {
      await pump(tester);
      adapter.routes[_list] = (_) => internRefusal('Down.', status: 500);
      await pullToRefresh(tester, find.byType(MuMonthCalendar));

      expect(find.text('3 days, 20.25 hours'), findsOneWidget);
      expect(find.text('Down.'), findsOneWidget);
      await letToastLeave(tester);
      expect(find.text('Down.'), findsNothing);
      expect(find.text('3 days, 20.25 hours'), findsOneWidget);
    });
  });

  testWidgets('pull-to-refresh loads all of the page again', (tester) async {
    await pump(tester);
    answerDecember([
      sheet('sheet-dec-29', {'id': 'new', 'entry_date': '2026-12-30'}),
      sheet('sheet-dec-29'),
    ]);
    await pullToRefresh(tester, find.byType(MuMonthCalendar));

    expect(find.text('2 days, 16 hours'), findsOneWidget);
    expect(find.text('Today and yesterday are logged.'), findsOneWidget);
    expect(months(), ['2026-12', '2026-12']);
    expect(sentTo(adapter, _prefill), hasLength(2));
    expect(sentTo(adapter, _status), hasLength(2));
  });

  testWidgets('a pull past midnight shows the new day', (tester) async {
    var now = internTestNow;
    await pump(tester, clock: () => now);
    now = noon(2026, 12, 31);
    await pullToRefresh(tester, find.byType(MuMonthCalendar));

    expect(find.text('You can log today and yesterday.'), findsOneWidget);
    expect(day('Thursday 31 December, today, can be logged'), findsOneWidget);
    // Asked for once, not for each of the two days.
    expect(months(), ['2026-12', '2026-12']);
    expect(sentTo(adapter, _prefill), hasLength(2));
  });

  testWidgets('coming back on another day shows that day', (tester) async {
    var now = internTestNow;
    await pump(tester, clock: () => now);
    expect(find.text('You can log today.'), findsOneWidget);

    now = noon(2027, 1, 1);
    await leaveAndComeBack(tester);
    expect(find.text('January 2027'), findsOneWidget);
    expect(find.text('You can log today and yesterday.'), findsOneWidget);
    expect(find.text('Nothing in January 2027.'), findsOneWidget);
    expect(day('Friday 1 January, today, can be logged'), findsOneWidget);
    // Yesterday is in December, and can be logged on the web by now.
    expect(months().first, '2026-12');
    expect(months().skip(1), unorderedEquals(<String>['2027-01', '2026-12']));
    expect(sentTo(adapter, _prefill), hasLength(2));
  });

  testWidgets('on the 1st, yesterday isn’t offered once it is logged', (
    tester,
  ) async {
    answerDecember([
      sheet('sheet-dec-29', {'id': 'new', 'entry_date': '2026-12-31'}),
    ]);
    await pump(tester, clock: () => noon(2027, 1, 1));
    expect(find.text('You can log today.'), findsOneWidget);
    expect(find.text('Nothing in January 2027.'), findsOneWidget);
  });

  group('after logging', () {
    const save = 'POST $internBase/timesheets/';

    /// Fills the open form in and sends it.
    Future<void> log(WidgetTester tester) async {
      await tester.enterText(
        find.widgetWithText(MuTextField, 'Hours worked'),
        '6',
      );
      await tester.enterText(
        find.widgetWithText(MuTextField, 'What you did'),
        'Reviewed two pull requests and wrote the notes.',
      );
      await tester.tap(find.text('Save timesheet'));
      await settleIntern(tester);
    }

    testWidgets('the page shows the new day, and never the old state', (
      tester,
    ) async {
      await pump(tester);
      final reload = Completer<void>();
      adapter.routes[save] = (_) {
        answerDecember([
          sheet('sheet-dec-29', {
            'id': 'new',
            'entry_date': '2026-12-30',
            'hours': '6.00',
            'description': 'Reviewed two pull requests and wrote the notes.',
          }),
          sheet('sheet-dec-29'),
        ]);
        adapter.holds[_list] = reload.future;
        return FakeResponse(
          200,
          loadFixture('serializer/intern_timesheet_saved'),
        );
      };
      await tester.tap(find.widgetWithText(MuButton, 'Log today'));
      await settleIntern(tester);
      await log(tester);

      expect(find.text('Log a day'), findsNothing);
      expect(find.text('You can log today.'), findsNothing);
      expect(find.byType(MuButton), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);
      expect(day('Wednesday 30 December, today'), findsOneWidget);

      reload.complete();
      await settleIntern(tester);
      expect(find.text('Today and yesterday are logged.'), findsOneWidget);
      expect(find.textContaining('Reviewed two pull'), findsOneWidget);
      expect(
        day('Wednesday 30 December, today, logged, 6 hours'),
        findsOneWidget,
      );
      await letToastLeave(tester);
    });

    testWidgets('nor after an attempt whose answer got lost', (tester) async {
      await pump(tester);
      adapter.routes[save] = (_) {
        adapter.routes[_list] = (_) => const FakeResponse(-1, null);
        return const FakeResponse(-1, null);
      };
      await tester.tap(find.widgetWithText(MuButton, 'Log today'));
      await settleIntern(tester);
      await log(tester);
      await letToastLeave(tester);
      await goBack(tester);
      await tester.tap(find.text('Discard'));
      await settleIntern(tester);
      expect(find.text('Log a day'), findsNothing);
      expect(find.textContaining('You can log'), findsNothing);
      expect(find.text('Log today'), findsNothing);
      expect(find.text('3 days, 20.25 hours'), findsNothing);
      expect(find.text('Retry'), findsOneWidget);
    });

    testWidgets('it goes on with the next month when that begins', (
      tester,
    ) async {
      var now = noon(2026, 12, 31);
      await pump(tester, clock: () => now);
      adapter.routes[save] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_timesheet_saved'));
      await tester.tap(find.widgetWithText(MuButton, 'Log today'));
      await settleIntern(tester);
      await log(tester);
      await letToastLeave(tester);
      expect(find.text('December 2026'), findsOneWidget);

      now = noon(2027, 1, 1);
      await leaveAndComeBack(tester);
      expect(find.text('January 2027'), findsOneWidget);
    });

    testWidgets('it shows the month of the day that was logged', (
      tester,
    ) async {
      // On the 1st, yesterday is in the month before.
      await pump(tester, clock: () => noon(2027, 1, 1));
      adapter.routes[save] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_timesheet_saved'));
      await tester.tap(find.widgetWithText(MuButton, 'Log today'));
      await settleIntern(tester);
      await tester.tap(find.text('Yesterday, Thu 31 Dec'));
      await tester.pump();
      await log(tester);

      expect(find.text('December 2026'), findsOneWidget);
      expect(find.text('3 days, 20.25 hours'), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('leaving the form changes nothing', (tester) async {
      await pump(tester);
      await tester.tap(find.byTooltip('Previous month'));
      await settleIntern(tester);
      await tester.tap(find.widgetWithText(MuButton, 'Log today'));
      await settleIntern(tester);
      await goBack(tester);

      expect(find.text('November 2026'), findsOneWidget);
      expect(find.text('2 days, 13.5 hours'), findsOneWidget);
    });
  });

  testWidgets('a timesheet that changed meanwhile is loaded with its month', (
    tester,
  ) async {
    await pump(tester);
    final reload = Completer<void>();
    final changed = sheet('sheet-dec-22', {'hours': '6.00'});
    adapter.routes['GET $internBase/timesheets/sheet-dec-22/'] = (_) {
      answerDecember([changed]);
      return FakeResponse(200, internEnvelope(changed));
    };
    await tester.tap(day('Tuesday 22 December, logged, 5.25 hours'));
    await settleIntern(tester);
    expect(find.text('6 hours'), findsOneWidget);

    adapter.holds[_list] = reload.future;
    await goBack(tester);
    expect(find.byType(MuDotsLoader), findsOneWidget);
    expect(find.text('3 days, 20.25 hours'), findsNothing);

    reload.complete();
    await settleIntern(tester);
    expect(find.text('1 day, 6 hours'), findsOneWidget);
    expect(day('Tuesday 22 December, logged, 6 hours'), findsOneWidget);
  });

  group('a day whose page couldn’t be loaded', () {
    const detail = 'GET $internBase/timesheets/sheet-dec-22/';

    Future<void> openAndLeave(WidgetTester tester) async {
      await tester.tap(day('Tuesday 22 December, logged, 5.25 hours'));
      await settleIntern(tester);
      expect(find.text('Retry'), findsOneWidget);
      await goBack(tester);
    }

    testWidgets('changes nothing', (tester) async {
      adapter.routes[detail] = (_) => const FakeResponse(-1, null);
      await pump(tester);
      await openAndLeave(tester);
      expect(find.text('3 days, 20.25 hours'), findsOneWidget);
      expect(months(), ['2026-12']);
    });

    testWidgets('also when it is left before it is there', (tester) async {
      await pump(tester);
      final reply = Completer<void>();
      adapter
        ..routes[detail] = ((_) =>
            FakeResponse(200, internEnvelope(sheet('sheet-dec-22'))))
        ..holds[detail] = reply.future;
      await tester.tap(day('Tuesday 22 December, logged, 5.25 hours'));
      await settleIntern(tester);
      await goBack(tester);
      reply.complete();
      await settleIntern(tester);
      expect(find.text('3 days, 20.25 hours'), findsOneWidget);
      expect(months(), ['2026-12']);
    });

    testWidgets('also after a refresh that failed', (tester) async {
      await pump(tester);
      adapter
        ..routes[detail] = ((_) => const FakeResponse(-1, null))
        ..routes[_list] = (_) => const FakeResponse(-1, null);
      await pullToRefresh(tester, find.byType(MuMonthCalendar));
      await letToastLeave(tester);
      await openAndLeave(tester);
      expect(find.text('3 days, 20.25 hours'), findsOneWidget);
      expect(months(), ['2026-12', '2026-12']);
    });

    for (final fromHome in [false, true]) {
      testWidgets('unless it was changed there'
          '${fromHome ? ', also with the home below' : ''}', (tester) async {
        answerDecember([sheet('sheet-dec-28')]);
        adapter.routes['GET $internBase/timesheets/sheet-dec-28/'] = (_) =>
            FakeResponse(200, internEnvelope(sheet('sheet-dec-28')));
        if (fromHome) {
          // The home shows the month as well, so it loads it before this
          // page is back.
          await pumpIntern(tester, adapter, '/intern');
          await tester.tap(find.text('What you did each day'));
          await settleIntern(tester);
        } else {
          await pump(tester);
        }
        expect(find.text('1 day, 7 hours'), findsOneWidget);
        await tester.tap(day('Monday 28 December, logged, 7 hours'));
        await settleIntern(tester);
        await tester.tap(find.widgetWithText(MuButton, 'Edit'));
        await settleIntern(tester);
        adapter.routes['PATCH $internBase/timesheets/sheet-dec-28/'] = (_) {
          adapter.routes['GET $internBase/timesheets/sheet-dec-28/'] = (_) =>
              const FakeResponse(-1, null);
          adapter.routes[_list] = (_) => const FakeResponse(-1, null);
          return FakeResponse(
            200,
            loadFixture('serializer/intern_timesheet_edited'),
          );
        };
        await tester.enterText(
          find.widgetWithText(MuTextField, 'Hours worked'),
          '6',
        );
        await tester.enterText(
          find.widgetWithText(MuTextField, 'Why you’re changing it'),
          'Counted lunch',
        );
        await tester.tap(find.text('Save changes'));
        await settleIntern(tester);
        await letToastLeave(tester);
        await goBack(tester);

        expect(find.text('1 day, 7 hours'), findsNothing);
        expect(find.text('Retry'), findsOneWidget);
      });
    }
  });

  testWidgets('one that is gone is loaded with its month', (tester) async {
    adapter.routes['GET $internBase/timesheets/sheet-dec-22/'] = (_) =>
        FakeResponse(400, loadFixture('serializer/intern_timesheet_missing'));
    await pump(tester);
    answerDecember([sheet('sheet-dec-28')]);
    await tester.tap(day('Tuesday 22 December, logged, 5.25 hours'));
    await settleIntern(tester);
    await goBack(tester);
    expect(find.text('1 day, 7 hours'), findsOneWidget);
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    await pump(tester, size: const Size(360, 3000), textScale: 2);
    expect(tester.takeException(), isNull);
    expect(find.text('Log today'), findsOneWidget);
  });

  testWidgets('scrolls on a small phone', (tester) async {
    await pump(tester, size: const Size(360, 640));
    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(find.textContaining('Checked every'), 200);
    expect(find.text('Log today'), findsOneWidget);
  });
}
