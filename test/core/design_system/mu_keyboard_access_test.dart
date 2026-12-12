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
