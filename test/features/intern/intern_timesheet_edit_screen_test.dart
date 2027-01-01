import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _sheet = 'GET $internBase/timesheets/sheet-dec-28/';
const _change = 'PATCH $internBase/timesheets/sheet-dec-28/';
const _page = '/intern/timesheets/sheet-dec-28';

const _before =
    'Planned the week with the team and started the onboarding checklist.';

/// Changing the timesheet of Monday 28 December 2026.
void main() {
  late FakeHttpAdapter adapter;

  /// Makes the backend answer with the recorded timesheet, [changes]
  /// applied.
  void answer([Map<String, dynamic> changes = const {}]) =>
      adapter.routes[_sheet] = (_) =>
          FakeResponse(200, internFixture('intern_timesheet', changes));

  setUp(() {
    adapter = internAdapter();
    answer();
    adapter.routes[_change] = (_) =>
        FakeResponse(200, loadFixture('serializer/intern_timesheet_edited'));
  });

  Finder field(String label) => find.widgetWithText(MuTextField, label);

  String typed(WidgetTester tester, String label) => tester
      .widget<EditableText>(
        find.descendant(of: field(label), matching: find.byType(EditableText)),
      )
      .controller
      .text;

  /// Opens the form from the timesheet's page, as an intern does.
  Future<void> open(
    WidgetTester tester, {
    DateTime Function()? clock,
    Size size = const Size(360, 1200),
    double textScale = 1,
  }) async {
    await pumpIntern(
      tester,
      adapter,
      _page,
      clock: clock,
      size: size,
      textScale: textScale,
    );
    await tester.tap(find.widgetWithText(MuButton, 'Edit'));
    await settleIntern(tester);
  }

  Future<void> type(WidgetTester tester, Map<String, String> texts) async {
    for (final MapEntry(key: label, value: text) in texts.entries) {
      await tester.enterText(field(label), text);
    }
    await tester.pump();
  }

  Future<void> save(WidgetTester tester) async {
    await tester.tap(find.widgetWithText(MuButton, 'Save changes'));
    await settleIntern(tester);
  }

  /// What was sent, in order.
  List<Object?> sent() => [
    for (final request in adapter.requests)
      if ('${request.method} ${request.uri.path}' == _change) request.data,
  ];

  testWidgets('starts from what is there', (tester) async {
    await open(tester);
    expect(find.text('Mon 28 Dec 2026'), findsOneWidget);
    expect(find.textContaining('until the end of Wed 30 Dec'), findsOneWidget);
    expect(typed(tester, 'Hours worked'), '7');
    expect(typed(tester, 'What you did'), _before);
    expect(
      typed(tester, 'What held you up (optional)'),
      'Waiting for the copy from the content team.',
    );
    expect(
      typed(tester, 'End of day note (optional)'),
      'Checklist first, then icons.',
    );
    // The reason of the last change isn't the one of this.
    expect(typed(tester, 'Why you’re changing it'), isEmpty);
    // The tasks are what they were that day.
    expect(find.byType(MuCheckboxTile), findsNothing);
  });

  group('sends', () {
    testWidgets('only what differs, and why', (tester) async {
      await open(tester);
      await type(tester, {
        'Hours worked': '6,5',
        // The same but for the spaces around it.
        'What you did': ' $_before ',
        'Why you’re changing it': ' Counted lunch ',
      });
      await save(tester);

      expect(sent(), [
        {'hours': 6.5, 'edit_reason': 'Counted lunch'},
      ]);
      expect(find.text('Changes saved.'), findsOneWidget);
      expect(find.text('Edit timesheet'), findsNothing);
      await letToastLeave(tester);
    });

    testWidgets('a note that was emptied as none', (tester) async {
      await open(tester);
      await type(tester, {
        'What held you up (optional)': '',
        'Why you’re changing it': 'It is sorted out',
      });
      await save(tester);
      expect(sent(), [
        {'blockers': null, 'edit_reason': 'It is sorted out'},
      ]);
      await letToastLeave(tester);
    });

    testWidgets('once, and waits with the fields switched off', (tester) async {
      await open(tester);
      await type(tester, {
        'Hours worked': '6',
        'Why you’re changing it': 'Counted lunch',
      });
      final reply = Completer<void>();
      adapter.holds[_change] = reply.future;
      final button = find.widgetWithText(MuButton, 'Save changes');
      await tester.tap(button);
      await tester.tap(button);
      await settleIntern(tester);
      for (final field in tester.widgetList<MuTextField>(
        find.byType(MuTextField),
      )) {
        expect(field.enabled, isFalse, reason: field.label);
      }

      reply.complete();
      await settleIntern(tester);
      expect(sent(), hasLength(1));
      await letToastLeave(tester);
    });
  });

  group('without a change', () {
    testWidgets('it closes, and nothing is sent', (tester) async {
      await open(tester);
      await save(tester);
      expect(sent(), isEmpty);
      expect(find.text('Edit timesheet'), findsNothing);
      // The page below is as it was.
      expect(find.text('7 hours'), findsOneWidget);
      expect(find.text('Changes saved.'), findsNothing);
    });

    testWidgets('a reason alone isn’t sent, and that is said', (tester) async {
      await open(tester);
      await type(tester, {'Why you’re changing it': 'Counted lunch'});
      await save(tester);
      expect(sent(), isEmpty);
      expect(find.text('You haven’t changed anything yet.'), findsOneWidget);
      expect(field('Hours worked'), findsOneWidget);
      await letToastLeave(tester);
    });
  });

  testWidgets('what is wrong is said under the fields', (tester) async {
    await open(tester);
    await type(tester, {'Hours worked': '0', 'What you did': 'Too short'});
    await save(tester);
    expect(find.text('Enter more than 0 hours.'), findsOneWidget);
    expect(find.text('Write at least 30 characters.'), findsOneWidget);
    expect(find.text('Say why you’re changing it.'), findsOneWidget);
    expect(sent(), isEmpty);

    await type(tester, {'Why you’re changing it': 'C'});
    expect(find.text('Say why you’re changing it.'), findsNothing);
  });

  group('a refusal', () {
    Future<void> change(WidgetTester tester) => type(tester, {
      'Hours worked': '6',
      'Why you’re changing it': 'Counted lunch',
    });

    testWidgets('is said, and what was typed stays', (tester) async {
      adapter.routes[_change] = (_) => FakeResponse(
        400,
        loadFixture('serializer/intern_timesheet_edit_closed'),
      );
      await open(tester);
      await change(tester);
      await save(tester);
      expect(
        find.text('The edit window for this timesheet has closed.'),
        findsOneWidget,
      );
      expect(typed(tester, 'Hours worked'), '6');
      expect(find.text('Edit timesheet'), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('of a field is under that field', (tester) async {
      adapter.routes[_change] = (_) => const FakeResponse(400, {
        'hasError': true,
        'statusCode': 400,
        'message': {'general': <String>[]},
        'response': {
          'edit_reason': ['Say more.'],
        },
      });
      await open(tester);
      await change(tester);
      await save(tester);
      expect(find.text('Say more.'), findsOneWidget);
      expect(
        tester.widget<MuTextField>(field('Why you’re changing it')).error,
        'Say more.',
      );
    });

    testWidgets('because it is saved already is fine', (tester) async {
      await open(tester);
      await change(tester);
      // It arrived, but the answer didn't.
      adapter.routes[_change] = (_) {
        answer({'hours': '6.00', 'edit_reason': 'Counted lunch'});
        return const FakeResponse(-1, null);
      };
      await save(tester);
      expect(find.textContaining('Could not reach the server'), findsOne);
      await letToastLeave(tester);

      adapter.routes[_change] = (_) => FakeResponse(
        400,
        loadFixture('serializer/intern_timesheet_edit_no_change'),
      );
      await save(tester);
      expect(find.text('Changes saved.'), findsOneWidget);
      expect(find.text('Edit timesheet'), findsNothing);
      expect(find.text('6 hours'), findsOneWidget);
      await letToastLeave(tester);
    });
  });

  testWidgets('a reason that came too late isn’t said to be saved', (
    tester,
  ) async {
    await open(tester);
    await type(tester, {
      'Hours worked': '6',
      'Why you’re changing it': 'Cuonted lunch',
    });
    // It arrived, but the answer didn't.
    adapter.routes[_change] = (_) {
      answer({'hours': '6.00', 'edit_reason': 'Cuonted lunch'});
      return const FakeResponse(-1, null);
    };
    await save(tester);
    await letToastLeave(tester);

    await type(tester, {'Why you’re changing it': 'Counted lunch'});
    adapter.routes[_change] = (_) => FakeResponse(
      400,
      loadFixture('serializer/intern_timesheet_edit_no_change'),
    );
    await save(tester);
    expect(
      find.text('Changes saved, but with the reason you gave before.'),
      findsOneWidget,
    );
    expect(find.text('Edit timesheet'), findsNothing);
    expect(find.text('Cuonted lunch'), findsOneWidget);
    await letToastLeave(tester);
  });

  testWidgets('nor is one that never came said to be there', (tester) async {
    await open(tester);
    await type(tester, {
      'Hours worked': '6',
      'Why you’re changing it': 'Counted lunch',
    });
    adapter.routes[_change] = (_) => const FakeResponse(-1, null);
    await save(tester);
    await letToastLeave(tester);

    // So all is as it was, and there is nothing to change.
    await type(tester, {'Hours worked': '7'});
    adapter.routes[_change] = (_) => FakeResponse(
      400,
      loadFixture('serializer/intern_timesheet_edit_no_change'),
    );
    await save(tester);
    expect(find.text('Changes saved.'), findsOneWidget);
    expect(find.text('Edit timesheet'), findsNothing);
    expect(find.text('7 hours'), findsOneWidget);
    await letToastLeave(tester);
  });

  testWidgets('a long reason is refused, not cut', (tester) async {
    await open(tester);
    await type(tester, {
      'Hours worked': '6',
      'Why you’re changing it': 'a' * 301,
    });
    await save(tester);
    expect(find.text('Use at most 300 characters.'), findsOneWidget);
    expect(typed(tester, 'Why you’re changing it'), hasLength(301));
    expect(sent(), isEmpty);
  });

  testWidgets('a change that may be saved all the same can be undone', (
    tester,
  ) async {
    await open(tester);
    await type(tester, {
      'Hours worked': '6',
      'Why you’re changing it': 'Counted lunch',
    });
    final works = adapter.routes[_change]!;
    // It arrived, but the answer didn't.
    adapter.routes[_change] = (_) => const FakeResponse(-1, null);
    await save(tester);
    await letToastLeave(tester);

    adapter.routes[_change] = works;
    await type(tester, {'Hours worked': '7'});
    await save(tester);
    expect(sent(), [
      {'hours': 6.0, 'edit_reason': 'Counted lunch'},
      {'hours': 7.0, 'edit_reason': 'Counted lunch'},
    ]);
    expect(find.text('Changes saved.'), findsOneWidget);
    await letToastLeave(tester);
  });

  testWidgets('what was changed elsewhere meanwhile stays', (tester) async {
    await open(tester);
    await type(tester, {
      'Hours worked': '6',
      'Why you’re changing it': 'Counted lunch',
    });
    // The note was changed on the web after the form was opened.
    answer({'end_of_day_note': 'Changed on the web.'});
    await save(tester);
    expect(sent(), [
      {'hours': 6.0, 'edit_reason': 'Counted lunch'},
    ]);
    await letToastLeave(tester);
  });

  testWidgets('the fields wait for the timesheet as it is now', (tester) async {
    await pumpIntern(tester, adapter, _page);
    // It was changed on the web after its page was loaded.
    answer({'hours': '5.00'});
    final reply = Completer<void>();
    adapter.holds[_sheet] = reply.future;
    await tester.tap(find.widgetWithText(MuButton, 'Edit'));
    await settleIntern(tester);
    expect(field('Hours worked'), findsNothing);

    reply.complete();
    await settleIntern(tester);
    expect(typed(tester, 'Hours worked'), '5');
  });

  group('when its last day ends meanwhile', () {
    /// Types in the form shortly before midnight, and comes back after.
    Future<void> typeOverMidnight(WidgetTester tester) async {
      var now = DateTime.utc(2026, 12, 30, 18, 20);
      await open(tester, clock: () => now);
      await type(tester, {
        'Hours worked': '6',
        'Why you’re changing it': 'Counted lunch',
      });
      now = now.add(const Duration(minutes: 20));
      await leaveAndComeBack(tester);
    }

    testWidgets('the form stays, with what was typed', (tester) async {
      await typeOverMidnight(tester);
      expect(typed(tester, 'Hours worked'), '6');
      expect(
        find.text('You could change it until the end of Wed 30 Dec.'),
        findsOneWidget,
      );
      expect(find.textContaining('You can change it'), findsNothing);

      adapter.routes[_change] = (_) => FakeResponse(
        400,
        loadFixture('serializer/intern_timesheet_edit_closed'),
      );
      await save(tester);
      expect(
        find.text('The edit window for this timesheet has closed.'),
        findsOneWidget,
      );
      expect(typed(tester, 'Hours worked'), '6');
      await letToastLeave(tester);
    });

    testWidgets('a change that is there by then is saved', (tester) async {
      await typeOverMidnight(tester);
      adapter.routes[_change] = (_) {
        answer({'hours': '6.00', 'edit_reason': 'Counted lunch'});
        return FakeResponse(
          400,
          loadFixture('serializer/intern_timesheet_edit_closed'),
        );
      };
      await save(tester);
      expect(find.text('Changes saved.'), findsOneWidget);
      expect(find.text('6 hours'), findsOneWidget);
      await letToastLeave(tester);
    });
  });

  testWidgets('the form stays when the timesheet is gone meanwhile', (
    tester,
  ) async {
    var now = internTestNow;
    await open(tester, clock: () => now);
    await type(tester, {
      'Hours worked': '6',
      'Why you’re changing it': 'Counted lunch',
    });
    final gone = FakeResponse(
      400,
      loadFixture('serializer/intern_timesheet_missing'),
    );
    adapter
      ..routes[_sheet] = ((_) => gone)
      ..routes[_change] = (_) => gone;
    now = now.add(const Duration(hours: 1));
    await leaveAndComeBack(tester);
    await save(tester);
    expect(find.text('Timesheet not found.'), findsOneWidget);
    expect(typed(tester, 'Hours worked'), '6');
    await letToastLeave(tester);
  });

  group('when it is too late', () {
    testWidgets('opened by a link, it leads to the timesheet', (tester) async {
      await pumpIntern(
        tester,
        adapter,
        '$_page/edit',
        clock: () => DateTime.utc(2026, 12, 31, 6, 30),
      );
      expect(
        find.text('This timesheet can’t be changed any more'),
        findsOneWidget,
      );
      expect(
        find.text('You could change it until the end of Wed 30 Dec.'),
        findsOneWidget,
      );
      expect(field('Hours worked'), findsNothing);

      await tester.tap(find.text('See the timesheet'));
      await settleIntern(tester);
      expect(find.text('7 hours'), findsOneWidget);
      expect(find.text('Edit timesheet'), findsNothing);
    });

    testWidgets('one that isn’t there says so', (tester) async {
      adapter.routes[_sheet] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_timesheet_missing'));
      await pumpIntern(tester, adapter, '$_page/edit');
      expect(find.text('Timesheet not found'), findsOneWidget);
    });

    testWidgets('a failed load can be tried again', (tester) async {
      adapter.routes[_sheet] = (_) => internRefusal('Down.', status: 500);
      await pumpIntern(tester, adapter, '$_page/edit');
      answer();
      await tester.tap(find.text('Retry'));
      await settleIntern(tester);
      expect(typed(tester, 'Hours worked'), '7');
    });
  });

  testWidgets('from a link it leads to the timesheet once saved', (
    tester,
  ) async {
    await pumpIntern(tester, adapter, '$_page/edit');
    final reload = Completer<void>();
    adapter.routes[_change] = (_) {
      answer({'hours': '6.00'});
      adapter.holds[_sheet] = reload.future;
      return FakeResponse(
        200,
        loadFixture('serializer/intern_timesheet_edited'),
      );
    };
    await type(tester, {
      'Hours worked': '6',
      'Why you’re changing it': 'Counted lunch',
    });
    await save(tester);
    expect(find.text('Edit timesheet'), findsNothing);
    // The page doesn't show the old state.
    expect(find.text('7 hours'), findsNothing);
    expect(find.byType(MuDotsLoader), findsOneWidget);

    reload.complete();
    await settleIntern(tester);
    expect(find.text('6 hours'), findsOneWidget);
    await letToastLeave(tester);
  });

  group('leaving', () {
    testWidgets('an untouched form just closes', (tester) async {
      await open(tester);
      await goBack(tester);
      expect(field('Hours worked'), findsNothing);
      expect(find.text('7 hours'), findsOneWidget);
    });

    for (final label in ['Hours worked', 'Why you’re changing it']) {
      testWidgets('asks first once “$label” was typed in', (tester) async {
        await open(tester);
        await type(tester, {label: '5'});
        await goBack(tester);
        expect(find.textContaining('Discard'), findsWidgets);
        expect(field('Hours worked'), findsOneWidget);
      });
    }
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    await open(tester, size: const Size(360, 700), textScale: 2);
    expect(tester.takeException(), isNull);
    await tester.enterText(field('Hours worked'), '');
    // The page follows the caret first.
    await settleIntern(tester);
    await save(tester);
    expect(tester.takeException(), isNull);
    expect(
      find.text('Enter how many hours you worked.').hitTestable(),
      findsOneWidget,
    );
  });
}
