import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _sheet = 'GET $internBase/timesheets/sheet-dec-28/';
const _page = '/intern/timesheets/sheet-dec-28';

/// The page of one day's timesheet: Monday 28 December 2026.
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
  });

  Future<void> pump(
    WidgetTester tester, {
    DateTime Function()? clock,
    Size size = const Size(360, 1400),
    double textScale = 1,
  }) => pumpIntern(
    tester,
    adapter,
    _page,
    clock: clock,
    size: size,
    textScale: textScale,
  );

  Finder fact(String label, String value) => find.byWidgetPredicate(
    (widget) =>
        widget is MuFact && widget.label == label && widget.value == value,
  );

  /// The headings over the parts of the page.
  List<String> sections(WidgetTester tester) => [
    for (final heading in tester.widgetList<MuSectionEyebrow>(
      find.byType(MuSectionEyebrow),
    ))
      heading.text,
  ];

  testWidgets('shows all of it, the Lead’s note first', (tester) async {
    await pump(tester);

    expect(
      tester.getSemantics(find.text('Mon 28 Dec 2026')),
      isSemantics(isHeader: true),
    );
    expect(find.text('7 hours'), findsOneWidget);
    expect(
      find.text('You can change it until the end of Wed 30 Dec.'),
      findsOneWidget,
    );
    expect(find.text('Meera Nair wrote'), findsOneWidget);
    final note = find.text('Ask me for the copy, I have it.');
    final description = find.textContaining('Planned the week with the team');
    expect(
      tester.getTopLeft(note).dy,
      lessThan(tester.getTopLeft(description).dy),
    );
    expect(sections(tester), [
      'What you did',
      'Tasks',
      'What held you up',
      'End of day note',
      'Details',
    ]);
    expect(
      [
        for (final row in tester.widgetList<MuFeedRow>(find.byType(MuFeedRow)))
          (row.subject, row.body, row.time),
      ],
      [
        ('Onboarding checklist', 'First three steps done', 'In progress'),
        ('Storybook setup', null, 'On hold'),
      ],
    );
    expect(
      find.text('Waiting for the copy from the content team.'),
      findsOneWidget,
    );
    expect(find.text('Checklist first, then icons.'), findsOneWidget);
    expect(fact('Team', 'Pixel Pioneers'), findsOneWidget);
    expect(fact('Why it was changed', 'Forgot the evening call'), findsOne);
    expect(find.widgetWithText(MuFact, 'Logged'), findsOneWidget);
  });

  testWidgets('the day it was logged is India’s', (tester) async {
    // Past midnight there, but not yet in London or New York.
    answer({'created_at': '2026-12-28T20:00:00Z'});
    await pump(tester);
    expect(fact('Logged', '29 Dec 2026'), findsOneWidget);
  });

  testWidgets('leaves out what it doesn’t have', (tester) async {
    answer({
      'task': null,
      'blockers': null,
      'end_of_day_note': '',
      'edit_reason': null,
      'review_note': null,
      'reviewed_by': null,
      'team': null,
      'created_at': null,
    });
    await pump(tester);
    expect(sections(tester), ['What you did']);
    expect(find.textContaining('wrote'), findsNothing);
    expect(find.byType(MuSurfaceCard), findsNothing);
  });

  testWidgets('a note without a name is the Lead’s', (tester) async {
    answer({'reviewed_by': null});
    await pump(tester);
    expect(find.text('Note'), findsOneWidget);
  });

  testWidgets('says which team it was, when that was an earlier one', (
    tester,
  ) async {
    answer({
      'team': {'id': 'team-be', 'name': 'Backend Builders', 'code': 'BE'},
      'is_current_team': false,
    });
    await pump(tester);
    expect(fact('Previous team', 'Backend Builders'), findsOneWidget);
    expect(find.text('Team'), findsNothing);
  });

  testWidgets('what others wrote is text, not markup', (tester) async {
    answer({
      'review_note': '**Good** [work](https://example.org) <b>x</b>',
      'description': '# Planned the week with the team, all of it.',
    });
    await pump(tester);
    expect(
      find.text('**Good** [work](https://example.org) <b>x</b>'),
      findsOneWidget,
    );
    expect(
      find.text('# Planned the week with the team, all of it.'),
      findsOneWidget,
    );
  });

  testWidgets('a task opens as it is now', (tester) async {
    serveInternTask(adapter, 'task-checklist');
    await pump(tester);
    await tester.tap(find.textContaining('Onboarding checklist'));
    await settleIntern(tester);

    expect(find.textContaining('What to do for'), findsOneWidget);
    await goBack(tester);
    expect(find.text('Mon 28 Dec 2026'), findsOneWidget);
  });

  group('changing it', () {
    final edit = find.widgetWithText(MuButton, 'Edit');

    testWidgets('is offered until the end of the second day after', (
      tester,
    ) async {
      // 23:59 in India, on the 30th.
      var now = DateTime.utc(2026, 12, 30, 18, 29);
      await pump(tester, clock: () => now);
      expect(edit, findsOneWidget);

      now = now.add(const Duration(minutes: 1));
      await leaveAndComeBack(tester);
      expect(edit, findsNothing);
      expect(find.text('It can’t be changed any more.'), findsOneWidget);
      expect(find.textContaining('You can change it'), findsNothing);
    });

    for (final (who, answer, offered) in [
      (
        'to someone who isn’t active',
        internRefusal('Not an active intern.'),
        false,
      ),
      (
        'after the internship',
        FakeResponse(
          400,
          loadFixture('serializer/intern_timesheet_prefill_ended'),
        ),
        true,
      ),
      (
        'on leave',
        FakeResponse(
          200,
          loadFixture('serializer/intern_timesheet_prefill_on_leave'),
        ),
        true,
      ),
      (
        'while that can’t be found out',
        internRefusal('Down.', status: 500),
        true,
      ),
    ]) {
      testWidgets('is ${offered ? 'also ' : 'not '}offered $who', (
        tester,
      ) async {
        adapter.routes['GET $internBase/timesheets/prefill/'] = (_) => answer;
        await pump(tester);
        expect(edit, offered ? findsOneWidget : findsNothing);
        expect(
          find.text('Not an active intern. You can’t change it now.'),
          offered ? findsNothing : findsOneWidget,
        );
      });
    }

    testWidgets('is offered again after a pull, once they are active', (
      tester,
    ) async {
      const prefill = 'GET $internBase/timesheets/prefill/';
      final works = adapter.routes[prefill]!;
      adapter.routes[prefill] = (_) => internRefusal('Not an active intern.');
      await pump(tester);
      expect(edit, findsNothing);
      adapter.routes[prefill] = works;
      await pullToRefresh(tester, find.text('Mon 28 Dec 2026'));
      expect(edit, findsOneWidget);
    });

    testWidgets('shows the new state afterwards, never the old one', (
      tester,
    ) async {
      await pump(tester);
      await tester.tap(edit);
      await settleIntern(tester);
      expect(find.text('Edit timesheet'), findsOneWidget);

      final reload = Completer<void>();
      adapter.routes['PATCH $internBase/timesheets/sheet-dec-28/'] = (_) {
        answer({'hours': '6.50', 'edit_reason': 'Counted lunch'});
        adapter.holds[_sheet] = reload.future;
        return FakeResponse(
          200,
          loadFixture('serializer/intern_timesheet_edited'),
        );
      };
      await tester.enterText(
        find.widgetWithText(MuTextField, 'Hours worked'),
        '6.5',
      );
      await tester.enterText(
        find.widgetWithText(MuTextField, 'Why you’re changing it'),
        'Counted lunch',
      );
      await tester.tap(find.text('Save changes'));
      await settleIntern(tester);

      expect(find.text('Edit timesheet'), findsNothing);
      expect(find.text('7 hours'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);

      reload.complete();
      await settleIntern(tester);
      expect(find.text('6.5 hours'), findsOneWidget);
      expect(fact('Why it was changed', 'Counted lunch'), findsOneWidget);
      await letToastLeave(tester);
    });

    testWidgets('nor after an attempt whose answer got lost', (tester) async {
      await pump(tester);
      await tester.tap(edit);
      await settleIntern(tester);
      final reload = Completer<void>();
      adapter.routes['PATCH $internBase/timesheets/sheet-dec-28/'] = (_) {
        adapter
          ..routes[_sheet] = ((_) => const FakeResponse(-1, null))
          ..holds[_sheet] = reload.future;
        return const FakeResponse(-1, null);
      };
      await tester.enterText(
        find.widgetWithText(MuTextField, 'Hours worked'),
        '6.5',
      );
      await tester.enterText(
        find.widgetWithText(MuTextField, 'Why you’re changing it'),
        'Counted lunch',
      );
      await tester.tap(find.text('Save changes'));
      await settleIntern(tester);
      await letToastLeave(tester);
      await goBack(tester);
      await tester.tap(find.text('Discard'));
      await settleIntern(tester);
      expect(find.text('Edit timesheet'), findsNothing);
      expect(find.text('7 hours'), findsNothing);
      expect(find.byType(MuDotsLoader), findsOneWidget);

      reload.complete();
      await settleIntern(tester);
      expect(find.text('7 hours'), findsNothing);
      answer({'hours': '6.50'});
      await tester.tap(find.text('Retry'));
      await settleIntern(tester);
      expect(find.text('6.5 hours'), findsOneWidget);
    });

    for (final offline in [false, true]) {
      testWidgets('leaving the form keeps the page as it is'
          '${offline ? ', also offline' : ''}', (tester) async {
        await pump(tester);
        if (offline) {
          adapter.routes[_sheet] = (_) => const FakeResponse(-1, null);
        }
        await tester.tap(edit);
        await settleIntern(tester);
        await goBack(tester);
        expect(find.text('7 hours'), findsOneWidget);
        expect(find.byType(MuDotsLoader), findsNothing);
        expect(find.text('Retry'), findsNothing);
      });
    }
  });

  group('when it can’t be shown', () {
    testWidgets('one that isn’t there says so', (tester) async {
      adapter.routes[_sheet] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_timesheet_missing'));
      await pump(tester);
      expect(find.text('Timesheet not found'), findsOneWidget);
      expect(find.text('Retry'), findsNothing);
      expect(find.widgetWithText(MuButton, 'Edit'), findsNothing);
    });

    testWidgets('a failure says so, and Retry loads it', (tester) async {
      adapter.routes[_sheet] = (_) => internRefusal('Down.', status: 500);
      await pump(tester);
      expect(find.text('Retry'), findsOneWidget);
      expect(find.text('Timesheet not found'), findsNothing);

      answer();
      await tester.tap(find.text('Retry'));
      await settleIntern(tester);
      expect(find.text('Mon 28 Dec 2026'), findsOneWidget);
    });
  });

  testWidgets('pull-to-refresh loads it again', (tester) async {
    await pump(tester);
    answer({'review_note': 'Well planned.'});
    await pullToRefresh(tester, find.text('Mon 28 Dec 2026'));
    expect(find.text('Well planned.'), findsOneWidget);
    expect(sentTo(adapter, _sheet), hasLength(2));
  });

  testWidgets('fits a small phone with twice the text size', (tester) async {
    await pump(tester, size: const Size(360, 3000), textScale: 2);
    expect(tester.takeException(), isNull);
    expect(find.text('Meera Nair wrote'), findsOneWidget);
  });
}
