import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _list = 'GET $internBase/leave/';
const _send = 'POST $internBase/leave/';
const _form = '/intern/leave/new';

/// Asking for leave: today is Wednesday 30 December 2026.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() {
    adapter = internAdapter();
    adapter.routes[_send] = (_) =>
        FakeResponse(200, loadFixture('serializer/intern_leave_requested'));
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    String location = _form,
    DateTime Function()? clock,
    Size size = const Size(360, 1000),
    double textScale = 1,
  }) => pumpIntern(
    tester,
    adapter,
    location,
    clock: clock,
    size: size,
    textScale: textScale,
  );

  final button = find.widgetWithText(MuButton, 'Request leave');

  Finder day(String label) => find.widgetWithText(MuPickField, label);

  String? picked(WidgetTester tester, String label) =>
      tester.widget<MuPickField>(day(label)).value;

  Finder type(String label) => find.widgetWithText(MuFilterChip, label);

  final reason = find.byType(TextField);

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await settleIntern(tester);
  }

  /// Opens the picker of the field [label], and returns it.
  Future<DatePickerDialog> openPicker(WidgetTester tester, String label) async {
    await tap(tester, day(label));
    return tester.widget<DatePickerDialog>(find.byType(DatePickerDialog));
  }

  /// Picks [date] in the field [label].
  Future<void> pick(WidgetTester tester, String label, DateTime date) async {
    await openPicker(tester, label);
    Navigator.of(tester.element(find.byType(DatePickerDialog))).pop(date);
    await settleIntern(tester);
  }

  /// Fills in the request that was recorded.
  Future<void> fillIn(WidgetTester tester) async {
    await tap(tester, type('Casual'));
    await pick(tester, 'First day', DateTime(2027, 1, 20));
    await pick(tester, 'Last day', DateTime(2027, 1, 21));
    await tester.enterText(reason, ' Trip ');
    await tester.pump();
  }

  /// What was sent, in order.
  List<Object?> sent() => [
    for (final request in adapter.requests)
      if ('${request.method} ${request.uri.path}' == _send) request.data,
  ];

  /// Makes the backend have the recorded request, with [changes].
  void saveOnTheWeb([Map<String, dynamic> changes = const {}]) =>
      adapter.routes[_list] = (_) => FakeResponse(
        200,
        internPageOf([
          internLeaveJson('leave-wedding', {
            'id': 'leave-new',
            'start_date': '2027-01-20',
            'end_date': '2027-01-21',
            'reason': 'Trip',
            ...changes,
          }),
        ]),
      );

  FakeResponse refused(String how) =>
      FakeResponse(400, loadFixture('serializer/intern_leave_refused_$how'));

  const overlap =
      'You already have a pending or approved leave request during this '
      'period.';

  testWidgets('sends the type, the days and the reason, nothing else', (
    tester,
  ) async {
    await pump(tester, location: '/intern/leave');
    await tap(tester, button);
    await fillIn(tester);
    await tap(tester, button);

    expect(sent(), [loadFixtureSent('serializer/intern_leave_requested')]);
    expect(
      find.text('Leave requested. Your Lead decides on it.'),
      findsOneWidget,
    );
    expect(day('First day'), findsNothing);
    expect(find.textContaining('Approved so far'), findsOneWidget);
    await letToastLeave(tester);
  });

  testWidgets('says what is missing, and sends nothing', (tester) async {
    await pump(tester);
    await tap(tester, button);
    for (final text in [
      'Pick a type of leave.',
      'Pick the first day.',
      'Pick the last day.',
      'Say why you need it.',
    ]) {
      expect(find.text(text), findsOneWidget);
    }
    expect(sent(), isEmpty);

    // Each goes once its field is filled in.
    await tap(tester, type('Sick'));
    expect(find.text('Pick a type of leave.'), findsNothing);
    await pick(tester, 'First day', DateTime(2026, 12, 30));
    expect(find.text('Pick the first day.'), findsNothing);
    expect(find.text('Pick the last day.'), findsNothing);
    await tester.enterText(reason, 'Fever');
    await tester.pump();
    expect(find.text('Say why you need it.'), findsNothing);
  });

  testWidgets('says when a type is meant', (tester) async {
    await pump(tester);
    await tap(tester, type('Sick'));
    expect(find.text('For when you’re ill or recovering.'), findsOneWidget);
    await tap(tester, type('Emergency'));
    expect(find.text('For when you’re ill or recovering.'), findsNothing);
    expect(
      find.text('For something urgent you couldn’t plan.'),
      findsOneWidget,
    );
  });

  group('the days', () {
    testWidgets('are what the backend takes, by India’s day', (tester) async {
      // Half past midnight there, on the 31st; still the 30th in London.
      await pump(tester, clock: () => DateTime.utc(2026, 12, 30, 19));
      for (final label in ['First day', 'Last day']) {
        final picker = await openPicker(tester, label);
        expect(picker.currentDate, DateTime(2026, 12, 31));
        expect(picker.initialDate, DateTime(2026, 12, 31));
        expect(picker.firstDate, DateTime(2026, 12));
        expect(picker.lastDate, DateTime(2027, 3, 31));
        await tap(tester, find.text('Cancel'));
      }
      expect(picked(tester, 'First day'), isNull);
      expect(picked(tester, 'Last day'), isNull);
      expect(find.text('Up to 30 days in a row.'), findsOneWidget);
    });

    testWidgets('are one, until another last day is picked', (tester) async {
      await pump(tester);
      await pick(tester, 'First day', DateTime(2027, 1, 11));
      expect(picked(tester, 'First day'), 'Mon 11 Jan 2027');
      expect(picked(tester, 'Last day'), 'Mon 11 Jan 2027');
      expect(find.text('1 day'), findsOneWidget);

      final picker = await openPicker(tester, 'Last day');
      expect(picker.initialDate, DateTime(2027, 1, 11));
      expect(picker.firstDate, DateTime(2027, 1, 11));
      expect(picker.lastDate, DateTime(2027, 2, 9));
      await tap(tester, find.text('Cancel'));
      expect(picked(tester, 'Last day'), 'Mon 11 Jan 2027');

      await pick(tester, 'Last day', DateTime(2027, 1, 13));
      expect(find.text('3 days'), findsOneWidget);
    });

    testWidgets('move along with the first', (tester) async {
      await pump(tester);
      await pick(tester, 'First day', DateTime(2027, 1, 11));
      await pick(tester, 'Last day', DateTime(2027, 1, 13));

      // Still before the last: that stays.
      await pick(tester, 'First day', DateTime(2027, 1, 12));
      expect(picked(tester, 'Last day'), 'Wed 13 Jan 2027');
      // After it: they end together.
      await pick(tester, 'First day', DateTime(2027, 2));
      expect(picked(tester, 'Last day'), 'Mon 1 Feb 2027');
      // Too long before it: as late as it can.
      await pick(tester, 'First day', DateTime(2026, 12, 30));
      expect(picked(tester, 'Last day'), 'Thu 28 Jan 2027');
      expect(find.text('30 days'), findsOneWidget);
    });

    testWidgets('can start with the last', (tester) async {
      await pump(tester);
      await pick(tester, 'Last day', DateTime(2027, 1, 13));
      expect(picked(tester, 'First day'), isNull);
      expect(find.text('Up to 30 days in a row.'), findsOneWidget);
      await pick(tester, 'First day', DateTime(2027, 1, 12));
      expect(picked(tester, 'Last day'), 'Wed 13 Jan 2027');
    });
  });

  testWidgets('waits, with everything switched off, and sends once', (
    tester,
  ) async {
    await pump(tester);
    await fillIn(tester);
    final reply = Completer<void>();
    adapter.holds[_send] = reply.future;
    await tester.tap(button);
    await tester.tap(button);
    await settleIntern(tester);

    expect(
      tester.widget<MuTextField>(find.byType(MuTextField)).enabled,
      isFalse,
    );
    for (final chip in tester.widgetList<MuFilterChip>(
      find.byType(MuFilterChip),
    )) {
      expect(chip.onTap, isNull, reason: chip.label);
    }
    await tap(tester, day('First day'));
    expect(find.byType(DatePickerDialog), findsNothing);
    // It can't be left behind while it saves.
    await goBack(tester);
    expect(day('First day'), findsOneWidget);

    reply.complete();
    await settleIntern(tester);
    expect(sent(), hasLength(1));
    expect(day('First day'), findsNothing);
    await letToastLeave(tester);
  });

  testWidgets('from a link leads to the list, but not to the old one', (
    tester,
  ) async {
    final router = await pump(tester, location: '/intern/leave');
    expect(find.textContaining('11–12 Jan 2027'), findsOneWidget);
    router.go(_form);
    await settleIntern(tester);
    await fillIn(tester);
    final reload = Completer<void>();
    adapter.holds[_list] = reload.future;
    await tap(tester, button);
    expect(day('First day'), findsNothing);
    expect(find.textContaining('11–12 Jan 2027'), findsNothing);
    expect(find.byType(MuDotsLoader), findsOneWidget);

    reload.complete();
    await settleIntern(tester);
    expect(find.textContaining('11–12 Jan 2027'), findsOneWidget);
    await letToastLeave(tester);
  });

  group('a refusal', () {
    /// Sends the request, which the backend refuses.
    Future<void> send(WidgetTester tester, String how) async {
      adapter.routes[_send] = (_) => refused(how);
      await pump(tester);
      await fillIn(tester);
      await tap(tester, button);
    }

    /// Whether [text] is what is wrong with the field [label].
    bool isUnder(WidgetTester tester, String label, String text) =>
        tester.widget<MuPickField>(day(label)).error == text;

    testWidgets('of the first or the last day is under it', (tester) async {
      await send(tester, 'past');
      expect(
        isUnder(
          tester,
          'First day',
          'Leave cannot be requested more than 30 days in the past.',
        ),
        isTrue,
      );
      adapter.routes[_send] = (_) => refused('after_end');
      await tap(tester, button);
      const text =
          "Leave can't go past the end of your internship (31 Mar 2027).";
      expect(isUnder(tester, 'Last day', text), isTrue);
      expect(tester.widget<MuPickField>(day('First day')).error, isNull);
      // Other days are another matter.
      await pick(tester, 'First day', DateTime(2027, 1, 19));
      expect(find.text(text), findsNothing);
    });

    testWidgets('of both days is under them, and nothing is lost', (
      tester,
    ) async {
      await send(tester, 'overlap');
      expect(find.text(overlap), findsOneWidget);
      expect(find.byType(MuFieldNote), findsWidgets);
      expect(picked(tester, 'First day'), 'Wed 20 Jan 2027');
      expect(picked(tester, 'Last day'), 'Thu 21 Jan 2027');
      expect(find.text(' Trip '), findsOneWidget);

      await pick(tester, 'Last day', DateTime(2027, 1, 22));
      expect(find.text(overlap), findsNothing);
      expect(find.text('3 days'), findsOneWidget);
    });

    testWidgets('of the whole is a toast', (tester) async {
      await send(tester, 'not_started');
      expect(
        find.text('Your internship starts on 01 Feb 2027.'),
        findsOneWidget,
      );
      expect(find.byIcon(LucideIcons.alertTriangle), findsOneWidget);
      await letToastLeave(tester);
    });
  });

  group('days that were asked for already', () {
    testWidgets('are fine when it was this request: only the answer was lost', (
      tester,
    ) async {
      await pump(tester);
      await fillIn(tester);
      adapter.routes[_send] = (_) {
        saveOnTheWeb();
        return const FakeResponse(-1, null);
      };
      await tap(tester, button);
      expect(find.textContaining('Could not reach the server'), findsOneWidget);
      expect(day('First day'), findsOneWidget);
      await letToastLeave(tester);

      adapter.routes[_send] = (_) => refused('overlap');
      await tap(tester, button);
      expect(find.text(overlap), findsNothing);
      expect(
        find.text('Leave requested. Your Lead decides on it.'),
        findsOneWidget,
      );
      expect(find.textContaining('20–21 Jan 2027'), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('aren’t when it was another one', (tester) async {
      await pump(tester);
      await fillIn(tester);
      saveOnTheWeb({'reason': 'Something else'});
      adapter.routes[_send] = (_) => refused('overlap');
      await tap(tester, button);
      expect(find.text(overlap), findsOneWidget);
    });

    testWidgets('that can’t be looked up are said to be', (tester) async {
      await pump(tester);
      await fillIn(tester);
      adapter
        ..routes[_list] = ((_) => internRefusal('Down.', status: 500))
        ..routes[_send] = (_) => refused('overlap');
      await tap(tester, button);
      expect(find.text(overlap), findsOneWidget);
    });
  });

  testWidgets('offline it says so, and can be sent again', (tester) async {
    await pump(tester);
    await fillIn(tester);
    final works = adapter.routes[_send]!;
    adapter.routes[_send] = (_) => const FakeResponse(-1, null);
    await tap(tester, button);
    expect(find.textContaining('Could not reach the server'), findsOneWidget);
    expect(picked(tester, 'First day'), 'Wed 20 Jan 2027');
    await letToastLeave(tester);

    adapter.routes[_send] = works;
    await tap(tester, button);
    expect(sent(), hasLength(2));
    expect(day('First day'), findsNothing);
    await letToastLeave(tester);
  });

  group('leaving', () {
    Future<void> leave(WidgetTester tester, {required bool asks}) async {
      await goBack(tester);
      expect(
        find.textContaining('Discard'),
        asks ? findsWidgets : findsNothing,
      );
      expect(day('First day'), asks ? findsOneWidget : findsNothing);
    }

    Future<void> open(WidgetTester tester) async {
      await pump(tester, location: '/intern/leave');
      await tap(tester, button);
    }

    testWidgets('an untouched form just closes', (tester) async {
      await open(tester);
      await leave(tester, asks: false);
    });

    testWidgets('asks first once a type was picked', (tester) async {
      await open(tester);
      await tap(tester, type('Casual'));
      await leave(tester, asks: true);
    });

    testWidgets('asks first once a day was picked', (tester) async {
      await open(tester);
      await pick(tester, 'Last day', DateTime(2027, 1, 13));
      await leave(tester, asks: true);
    });

    testWidgets('asks first once something was typed', (tester) async {
      await open(tester);
      await tester.enterText(reason, 'Trip');
      await tester.pump();
      await leave(tester, asks: true);
    });
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    await pump(tester, size: const Size(360, 640), textScale: 2);
    await tap(tester, button);
    expect(tester.takeException(), isNull);
    // The first field that is wrong is brought into view.
    expect(find.text('Pick a type of leave.').hitTestable(), findsOneWidget);
    await tester.ensureVisible(find.text('Say why you need it.'));
    await settleIntern(tester);
    expect(tester.takeException(), isNull);
  });
}
