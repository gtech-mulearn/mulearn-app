import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/focus_rings.dart';

// Every tappable kit control can be pressed without a pointer: Tab reaches
// it, the kit's focus ring shows on it, Enter or Space presses it, and a
// screen reader's double tap presses it too.

Widget _host(Widget child) => MaterialApp(
  home: Scaffold(
    body: Center(child: SizedBox(width: 340, child: child)),
  ),
);

/// Lets a press finish: a spring back, a slide's "Done" pause.
Future<void> _settle(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
}

const _ranks = [
  MuRankEntry(name: 'Aysha', karma: 300),
  MuRankEntry(name: 'Ben', karma: 200),
  MuRankEntry(name: 'Chitra', karma: 100),
];

/// A control, built to call `press`, and what a screen reader calls it.
final List<(String, Widget Function(VoidCallback press), Pattern)> _controls = [
  (
    'MuIconButton',
    (press) => MuIconButton(
      icon: LucideIcons.bell,
      tooltip: 'Notifications',
      onPressed: press,
    ),
    'Notifications',
  ),
  (
    'MuRadioCard',
    (press) => MuRadioCard<String>(
      value: 'mentor',
      groupValue: 'student',
      title: 'Mentor',
      subtitle: 'Guide learners',
      onChanged: (_) => press(),
    ),
    'Mentor, Guide learners',
  ),
  (
    'MuChoiceTile',
    (press) => MuChoiceTile<String>(
      value: 'college',
      groupValue: null,
      title: 'College',
      icon: LucideIcons.school,
      onChanged: (_) => press(),
    ),
    'College',
  ),
  (
    'MuSlideToConfirm',
    (press) => MuSlideToConfirm(
      label: 'Slide to check in',
      onConfirmed: () async => press(),
    ),
    'Slide to check in',
  ),
  (
    'MuFeedRow',
    (press) => MuFeedRow(
      leading: const MuFeedIcon(LucideIcons.bell),
      subject: 'Aysha',
      body: 'joined your circle',
      onTap: press,
    ),
    'Aysha, joined your circle',
  ),
  (
    'MuOpportunityRow',
    (press) =>
        MuOpportunityRow(org: 'Acme', role: 'Design intern', onTap: press),
    RegExp('^Design intern, Acme'),
  ),
  (
    'MuDoorCard',
    (press) => MuDoorCard(
      icon: LucideIcons.users,
      title: 'Mentor workspace',
      subtitle: 'Sessions and requests',
      onTap: press,
    ),
    'Mentor workspace, Sessions and requests',
  ),
  (
    'MuTaskCard',
    (press) => MuTaskCard(
      title: 'Build a portfolio',
      karma: 200,
      hashtag: '#portfolio',
      onTap: press,
    ),
    'Build a portfolio, #portfolio, 200 karma',
  ),
  (
    'MuTaskCard with a footer',
    (press) => MuTaskCard(
      title: 'Build a portfolio',
      karma: 200,
      hashtag: '#portfolio',
      footer: const Text('Due Friday'),
      onTap: press,
    ),
    RegExp('^Build a portfolio, #portfolio, 200 karma'),
  ),
  (
    'MuCircleCard',
    (press) => MuCircleCard(title: 'Web Wizards', total: 8, onTap: press),
    RegExp('^Web Wizards, 8 members'),
  ),
  (
    'MuSlab',
    (press) => MuSlab(
      title: 'Karma week',
      body: 'Double karma on every task',
      onTap: press,
    ),
    RegExp('Karma week'),
  ),
  (
    'MuTile',
    (press) =>
        MuTile(title: 'Design sprint', meta: 'Sat · Online', onTap: press),
    RegExp('Design sprint'),
  ),
  (
    'MuEventTicket',
    (press) => MuEventTicket(
      title: 'Hack night',
      when: 'Sat 19 Dec · 6 PM',
      stub: const SizedBox(height: 56),
      onTap: press,
    ),
    RegExp(r'^Hack night\. Sat 19 Dec'),
  ),
  (
    'MuIgSticker',
    (press) => MuIgSticker(
      name: 'Web Development',
      category: IgCategory.coder,
      onTap: press,
    ),
    RegExp('^Web Development, coder Interest Group'),
  ),
  (
    "MuIgSticker's Join",
    (press) => MuIgSticker(
      name: 'Web Development',
      category: IgCategory.coder,
      onJoin: press,
    ),
    'Join Web Development',
  ),
  (
    'MuIgChip',
    (press) => MuIgChip(
      name: 'Web Development',
      category: IgCategory.coder,
      onTap: press,
    ),
    'Web Development Interest Group',
  ),
  (
    'MuNavCapsule',
    (press) => MuNavCapsule(
      items: const [
        MuNavItem(icon: LucideIcons.home, label: 'Home'),
        MuNavItem(icon: LucideIcons.calendar, label: 'Events'),
      ],
      currentIndex: 1,
      onSelect: (_) => press(),
    ),
    'Home',
  ),
  (
    'MuSwitchboard',
    (press) => MuSwitchboard(
      doors: [
        for (final door in ['Events', 'Interest Groups', 'Circles', 'Jobs'])
          MuDoor(
            label: door,
            icon: LucideIcons.hash,
            tone: IgCategory.coder,
            onTap: press,
          ),
      ],
    ),
    'Events',
  ),
  (
    'MuDateStrip',
    (press) =>
        MuDateStrip(selected: DateTime(2026, 12, 9), onSelect: (_) => press()),
    RegExp('^Monday 7 December'),
  ),
  (
    "MuMonthCalendar's day",
    (press) => MuMonthCalendar(
      month: DateTime(2026, 12),
      today: DateTime(2026, 12, 9),
      first: DateTime(2026, 12),
      last: DateTime(2026, 12),
      dayOf: (day) => (
        mark: MuDayMark.open,
        meaning: null,
        onTap: day.day == 9 ? press : null,
      ),
      onMonth: (_) {},
    ),
    'Wednesday 9 December, today',
  ),
  (
    'MuKarmaMeter',
    (press) => MuKarmaMeter(total: 1250, onTap: press),
    '1,250 karma',
  ),
  (
    "MuSectionTitle's See all",
    (press) => MuSectionTitle('Up next', onSeeAll: press),
    'See all Up next',
  ),
  (
    'MuCampusCrest',
    (press) => MuCampusCrest(
      code: 'CET',
      name: 'College of Engineering Trivandrum',
      onTap: press,
    ),
    'College of Engineering Trivandrum',
  ),
  (
    'MuCampusPodium',
    (press) => MuCampusPodium(
      top: const [
        MuCampusRank(name: 'CET', karma: 1200, detail: '120 learners'),
      ],
      onOpen: (_) => press(),
    ),
    RegExp('^Rank 1, CET'),
  ),
  (
    'MuCampusRankRow',
    (press) => MuCampusRankRow(
      rank: 4,
      entry: const MuCampusRank(
        name: 'GEC Thrissur',
        karma: 900,
        detail: '80 learners',
      ),
      maxKarma: 1200,
      onTap: press,
    ),
    RegExp('^Rank 4, GEC Thrissur'),
  ),
  (
    'MuLevelPath',
    (press) => MuLevelPath(
      stops: const [
        MuLevelStop(number: 4, title: 'Level 4', state: MuStopState.now),
      ],
      onOpen: (_) => press(),
    ),
    "Level 4, you're here",
  ),
  (
    'MuPodium',
    (press) => MuPodium(top: _ranks, onOpen: (_) => press()),
    'Rank 1, Aysha, 300 karma',
  ),
  (
    'MuRankRow',
    (press) => MuRankRow(
      rank: 4,
      entry: const MuRankEntry(name: 'Dev', karma: 90),
      maxKarma: 300,
      onTap: press,
    ),
    'Rank 4, Dev, 90 karma',
  ),
  (
    "MuNudge's Dismiss",
    (press) => MuNudge(
      message: 'You have 2 circle meetings today.',
      icon: LucideIcons.calendar,
      onDismiss: press,
    ),
    'Dismiss',
  ),
];

void main() {
  for (final (name, build, reads) in _controls) {
    testWidgets('$name: Tab rings it, Enter and Space press it, and so does a '
        'screen reader', (tester) async {
      keyboardHighlights();
      var presses = 0;
      await tester.pumpWidget(_host(build(() => presses++)));

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await focusMoved(tester);
      expect(ringsShown(tester), hasLength(1), reason: 'Tab rings it');
      final ring = ringsShown(tester).single;
      expect(
        ring.outside || ring.inside,
        isTrue,
        reason: 'the ring leaves the layout alone',
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await _settle(tester);
      expect(presses, 1, reason: 'Enter presses it');
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await _settle(tester);
      expect(presses, 2, reason: 'Space presses it');

      tester.semantics.tap(find.semantics.byLabel(reads));
      await _settle(tester);
      expect(presses, 3, reason: 'a screen reader presses it');
    });
  }

  testWidgets("a search field's clear button: Tab after the text, Enter clears "
      'and hands the keyboard back to the field', (tester) async {
    keyboardHighlights();
    String? query;
    await tester.pumpWidget(
      _host(MuSearchField(hint: 'Search', onChanged: (v) => query = v)),
    );
    await tester.enterText(find.byType(TextField), 'react');
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(ringsShown(tester), hasLength(1), reason: 'Tab rings it');

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await focusMoved(tester);
    expect(query, '');
    expect(find.text('react'), findsNothing);
    expect(
      tester.widget<TextField>(find.byType(TextField)).focusNode!.hasFocus,
      isTrue,
      reason: 'the button leaves with the text',
    );

    await tester.enterText(find.byType(TextField), 'flutter');
    await tester.pump();
    tester.semantics.tap(find.semantics.byLabel('Clear search'));
    await tester.pump();
    expect(query, '', reason: 'a screen reader clears it');
  });

  testWidgets("a password field's show toggle: Tab after the text, Space flips "
      'it', (tester) async {
    keyboardHighlights();
    bool hidden() =>
        tester.widget<TextField>(find.byType(TextField)).obscureText;
    await tester.pumpWidget(
      _host(const MuTextField(label: 'Password', obscure: true)),
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(ringsShown(tester), hasLength(1), reason: 'Tab rings it');

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(hidden(), isFalse);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(hidden(), isTrue);

    tester.semantics.tap(find.semantics.byLabel('Show password'));
    await tester.pump();
    expect(hidden(), isFalse, reason: 'a screen reader flips it');
  });

  testWidgets("a disabled password field's toggle takes no focus and does "
      'nothing', (tester) async {
    keyboardHighlights();
    bool hidden() =>
        tester.widget<TextField>(find.byType(TextField)).obscureText;
    await tester.pumpWidget(
      _host(
        const MuTextField(label: 'Password', obscure: true, enabled: false),
      ),
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(ringsShown(tester), isEmpty, reason: 'no Tab stop');
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.tap(find.byType(MuFocusRing));
    await tester.pump();
    expect(hidden(), isTrue, reason: 'the password stays hidden');

    expect(
      find.semantics.byLabel('Show password').evaluate().single,
      isSemantics(
        isButton: true,
        hasEnabledState: true,
        isEnabled: false,
        hasTapAction: false,
      ),
      reason: 'a screen reader hears it is off',
    );
  });

  testWidgets("a feed row's inline action is a stop of its own after the row", (
    tester,
  ) async {
    keyboardHighlights();
    var opened = 0;
    var accepted = 0;
    await tester.pumpWidget(
      _host(
        MuFeedRow(
          leading: const MuFeedIcon(LucideIcons.users),
          subject: 'Web Wizards',
          body: 'invited you',
          onTap: () => opened++,
          actions: [
            MuButton(
              label: 'Accept',
              size: MuButtonSize.small,
              onPressed: () => accepted++,
            ),
          ],
        ),
      ),
    );
    MuFocusRing ringOf(String text) => tester.widget<MuFocusRing>(
      find
          .ancestor(of: find.text(text), matching: find.byType(MuFocusRing))
          .first,
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(ringsShown(tester), [ringOf('Web Wizards invited you')]);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(ringsShown(tester), [
      ringOf('Accept'),
    ], reason: 'the row leaves the ring to its action');
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await _settle(tester);
    expect((opened, accepted), (0, 1));
  });

  // A card that holds its own button: the card, then the button.
  final cardsWithAButton =
      <(String, Widget Function(VoidCallback open, VoidCallback act))>[
        (
          'MuCircleCard',
          (open, act) => MuCircleCard(
            title: 'Web Wizards',
            total: 8,
            action: MuButton(
              label: 'Act',
              size: MuButtonSize.small,
              onPressed: act,
            ),
            onTap: open,
          ),
        ),
        (
          'MuTaskCard',
          (open, act) => MuTaskCard(
            title: 'Build a portfolio',
            karma: 200,
            footer: MuButton(
              label: 'Act',
              size: MuButtonSize.small,
              onPressed: act,
            ),
            onTap: open,
          ),
        ),
        (
          'MuEventTicket',
          (open, act) => MuEventTicket(
            title: 'Hack night',
            when: 'Sat 19 Dec',
            stub: MuButton(label: 'Act', block: true, onPressed: act),
            onTap: open,
          ),
        ),
      ];
  for (final (name, build) in cardsWithAButton) {
    testWidgets("$name's own button is the next stop and a node of its own", (
      tester,
    ) async {
      keyboardHighlights();
      var opened = 0;
      var acted = 0;
      await tester.pumpWidget(_host(build(() => opened++, () => acted++)));

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await focusMoved(tester);
      expect(ringsShown(tester), hasLength(1));
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await _settle(tester);
      expect((opened, acted), (0, 1), reason: 'Enter presses the button');

      tester.semantics.tap(find.semantics.byLabel('Act'));
      await _settle(tester);
      expect(
        (opened, acted),
        (0, 2),
        reason: 'a screen reader finds the button on its own',
      );
    });
  }

  // What a screen reader hears from a row or card: its label once, then
  // only what the label leaves out, with its own button a node apart.
  final saidOnce = <(String, Widget, String, String?)>[
    (
      'MuOpportunityRow',
      MuOpportunityRow(
        org: 'Acme',
        role: 'Design intern',
        terms: 'Remote',
        status: const MuPill('Applied'),
        onTap: () {},
      ),
      'Design intern, Acme, Remote\nApplied',
      null,
    ),
    (
      'MuEventTicket',
      MuEventTicket(
        title: 'Hack night',
        when: 'Sat 19 Dec · 6 PM',
        pills: const [MuPill('Earn karma')],
        going: const Text('3 going from your campus'),
        stub: MuButton(label: 'Register', block: true, onPressed: () {}),
        onTap: () {},
      ),
      'Hack night. Sat 19 Dec · 6 PM\nEarn karma\n3 going from your campus',
      'Register',
    ),
    (
      'MuTaskCard with a footer',
      MuTaskCard(
        title: 'Build a portfolio',
        karma: 200,
        hashtag: '#portfolio',
        eyebrow: 'Level 3',
        footer: MuButton(label: 'Post on Discord', onPressed: () {}),
        onTap: () {},
      ),
      'Build a portfolio, #portfolio, 200 karma\nLEVEL 3',
      'Post on Discord',
    ),
  ];
  for (final (name, widget, says, button) in saidOnce) {
    testWidgets('$name says each thing once', (tester) async {
      await tester.pumpWidget(_host(widget));

      expect(find.semantics.byLabel(says), findsOne);
      if (button != null) {
        expect(
          find.semantics.byLabel(button),
          findsOne,
          reason: 'its button is a node of its own',
        );
      }
    });
  }

  // A Leave button that shows a toast with Undo, the way a screen does.
  Widget leaveWithUndo(VoidCallback undo) => Builder(
    builder: (context) => MuButton(
      label: 'Leave',
      onPressed: () => MuToast.show(
        context,
        message: 'Left Web Development',
        action: MuToastAction('Undo', undo),
      ),
    ),
  );
  MuFocusRing ringOf(WidgetTester tester, String text) =>
      tester.widget<MuFocusRing>(
        find
            .ancestor(of: find.text(text), matching: find.byType(MuFocusRing))
            .first,
      );

  testWidgets("a toast's action: Tab goes on to it after the page, Enter "
      'presses it and the keyboard goes back where it was, and a screen '
      'reader finds it on its own', (tester) async {
    keyboardHighlights();
    var undone = 0;
    await tester.pumpWidget(_host(leaveWithUndo(() => undone++)));

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('Left Web Development'), findsOneWidget);
    expect(ringsShown(tester), [
      ringOf(tester, 'Leave'),
    ], reason: 'the toast leaves the keyboard where it is');

    // The toast floats over the page in the root overlay: Tab goes on to its
    // action after the page's last stop.
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(ringsShown(tester), [ringOf(tester, 'Undo')]);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(undone, 1, reason: 'Enter presses it');
    expect(find.text('Left Web Development'), findsNothing);
    expect(ringsShown(tester), [
      ringOf(tester, 'Leave'),
    ], reason: 'the keyboard goes back where it was');

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    tester.semantics.tap(find.semantics.byLabel('Undo'));
    await tester.pumpAndSettle();
    expect(undone, 2, reason: 'a screen reader presses it');
  });

  testWidgets('a toast waits while the keyboard is on its action, and Escape '
      'closes it', (tester) async {
    keyboardHighlights();
    var undone = 0;
    await tester.pumpWidget(_host(leaveWithUndo(() => undone++)));
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(ringsShown(tester), [ringOf(tester, 'Undo')]);

    await tester.pump(const Duration(seconds: 20));
    await tester.pumpAndSettle();
    expect(
      find.text('Left Web Development'),
      findsOneWidget,
      reason: 'it waits while the keyboard is on it',
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Left Web Development'), findsNothing);
    expect(undone, 0, reason: 'Escape closes it without the action');
    expect(ringsShown(tester), [
      ringOf(tester, 'Leave'),
    ], reason: 'the keyboard goes back where it was');

    // Once the keyboard moves on, the toast goes in its own time again.
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(ringsShown(tester), [ringOf(tester, 'Leave')]);
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
    expect(find.text('Left Web Development'), findsNothing);
  });

  // The day the keyboard is on in a date strip, as it reads ("Mon 16").
  String dayShown(WidgetTester tester) => [
    for (final text in tester.widgetList<Text>(
      find.descendant(
        of: find.byWidget(ringsShown(tester).single),
        matching: find.byType(Text),
      ),
    ))
      text.data,
  ].join(' ');

  testWidgets("a date strip's Page Down and Page Up turn the week and keep "
      'the weekday', (tester) async {
    keyboardHighlights();
    DateTime? week;
    DateTime? picked;
    await tester.pumpWidget(
      _host(
        MuDateStrip(
          selected: DateTime(2026, 11, 12),
          onSelect: (day) => picked = day,
          onWeekChanged: (monday) => week = monday,
        ),
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(dayShown(tester), 'Mon 9');

    await tester.sendKeyEvent(LogicalKeyboardKey.pageDown);
    await tester.pumpAndSettle();
    expect((week, dayShown(tester)), (DateTime(2026, 11, 16), 'Mon 16'));

    await tester.sendKeyEvent(LogicalKeyboardKey.pageUp);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.pageUp);
    await tester.pumpAndSettle();
    expect((week, dayShown(tester)), (DateTime(2026, 11, 2), 'Mon 2'));

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(picked, DateTime(2026, 11, 2), reason: 'Enter picks the day');
  });

  testWidgets("a date strip's arrow keys step a day, into the next or last "
      'week at its ends', (tester) async {
    keyboardHighlights();
    DateTime? week;
    await tester.pumpWidget(
      _host(
        MuDateStrip(
          selected: DateTime(2026, 11, 12),
          onSelect: (_) {},
          onWeekChanged: (monday) => week = monday,
        ),
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await focusMoved(tester);
    expect(dayShown(tester), 'Tue 10');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await focusMoved(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect((week, dayShown(tester)), (DateTime(2026, 11, 2), 'Sun 8'));

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect((week, dayShown(tester)), (DateTime(2026, 11, 9), 'Mon 9'));
  });

  testWidgets('a date strip turns the week by calendar days, across a '
      'clock change', (tester) async {
    // Clocks go forward on 8 March 2026 in the US and on 29 March in Europe:
    // those weeks are an hour short where the tests run in such a zone.
    keyboardHighlights();
    DateTime? week;
    await tester.pumpWidget(
      _host(
        MuDateStrip(
          selected: DateTime(2026, 3, 4),
          onSelect: (_) {},
          onWeekChanged: (monday) => week = monday,
        ),
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    for (final (monday, shown) in [
      (DateTime(2026, 3, 9), 'Mon 9'),
      (DateTime(2026, 3, 16), 'Mon 16'),
      (DateTime(2026, 3, 23), 'Mon 23'),
      (DateTime(2026, 3, 30), 'Mon 30'),
    ]) {
      await tester.sendKeyEvent(LogicalKeyboardKey.pageDown);
      await tester.pumpAndSettle();
      expect((week, dayShown(tester)), (monday, shown));
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(
      (week, dayShown(tester)),
      (DateTime(2026, 3, 23), 'Sun 29'),
      reason: 'the day a clock change shortens',
    );
  });

  testWidgets('a date strip turns back when a key reverses mid-turn', (
    tester,
  ) async {
    keyboardHighlights();
    DateTime? week;
    await tester.pumpWidget(
      _host(
        MuDateStrip(
          selected: DateTime(2026, 11, 12),
          onSelect: (_) {},
          onWeekChanged: (monday) => week = monday,
        ),
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);

    // Left from Monday turns to last week; Right comes back before the turn
    // is halfway.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 40));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(dayShown(tester), 'Mon 9');
    expect(
      week,
      anyOf(isNull, DateTime(2026, 11, 9)),
      reason: 'the strip settles on this week again',
    );
  });

  testWidgets("a date strip doesn't take the keyboard back once it has moved "
      'on', (tester) async {
    keyboardHighlights();
    await tester.pumpWidget(
      _host(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MuDateStrip(selected: DateTime(2026, 11, 12), onSelect: (_) {}),
            MuButton(label: 'After', onPressed: () {}),
          ],
        ),
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);

    // Page Down asks for next Monday, which isn't built yet; the keyboard
    // moves on before it is.
    await tester.sendKeyEvent(LogicalKeyboardKey.pageDown);
    Focus.of(tester.element(find.text('After'))).requestFocus();
    await tester.pumpAndSettle();

    expect(ringsShown(tester), [
      tester.widget<MuFocusRing>(
        find
            .ancestor(
              of: find.text('After'),
              matching: find.byType(MuFocusRing),
            )
            .first,
      ),
    ]);
  });

  testWidgets("an icon button's ring hugs its circle inside the 48dp target", (
    tester,
  ) async {
    keyboardHighlights();
    await tester.pumpWidget(
      _host(
        Center(
          child: MuIconButton(
            icon: LucideIcons.bell,
            tooltip: 'Notifications',
            onPressed: () {},
          ),
        ),
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);

    expect(tester.getSize(find.byType(MuIconButton)), const Size.square(48));
    final ring = find.descendant(
      of: find.byType(MuFocusRing),
      matching: find.byType(CustomPaint),
    );
    expect(tester.getSize(ring.first), const Size.square(MuSizes.iconBtn));
    expect(
      tester.renderObject(ring.first),
      paints..rrect(
        // 2dp around the 44dp circle: exactly the 48dp target.
        rrect: RRect.fromLTRBR(-1, -1, 45, 45, const Radius.circular(1000)),
        strokeWidth: 2,
      ),
    );
  });

  testWidgets('a disabled icon button takes no focus', (tester) async {
    keyboardHighlights();
    await tester.pumpWidget(
      _host(
        const MuIconButton(
          icon: LucideIcons.bell,
          tooltip: 'Notifications',
          onPressed: null,
        ),
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(ringsShown(tester), isEmpty);
  });
}
