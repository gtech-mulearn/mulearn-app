import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

Widget _host(MuTheme mu, Widget child) => MaterialApp(
  theme: ThemeData(extensions: [mu]),
  home: Scaffold(body: Center(child: child)),
);

BoxDecoration _chip(WidgetTester tester, String label) {
  final box = tester.widget<AnimatedContainer>(
    find.ancestor(
      of: find.text(label),
      matching: find.byType(AnimatedContainer),
    ),
  );
  return box.decoration! as BoxDecoration;
}

void main() {
  for (final (name, mu) in [
    ('light', MuTheme.light()),
    ('dark', MuTheme.dark()),
  ]) {
    testWidgets(
      '$name: a selected chip has an ink-2 outline, others a hairline',
      (tester) async {
        await tester.pumpWidget(
          _host(
            mu,
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MuFilterChip(label: 'Web', selected: true, onTap: () {}),
                MuFilterChip(label: 'AI', selected: false, onTap: () {}),
              ],
            ),
          ),
        );
        final c = mu.colors;
        final on = _chip(tester, 'Web');
        final off = _chip(tester, 'AI');
        expect(on.color, c.night);
        expect(on.border, Border.all(color: c.ink2, width: 1.5));
        expect(off.color, c.surface);
        expect(off.border, Border.all(color: c.line));
      },
    );
  }

  testWidgets('is as high as a finger needs', (tester) async {
    await tester.pumpWidget(
      _host(
        MuTheme.light(),
        Column(
          children: [MuFilterChip(label: 'Web', selected: false, onTap: () {})],
        ),
      ),
    );
    expect(tester.getSize(find.byType(MuFilterChip)).height, MuSizes.touchMin);
  });

  testWidgets('reports its selected state to screen readers', (tester) async {
    await tester.pumpWidget(
      _host(
        MuTheme.dark(),
        MuFilterChip(label: 'Web', selected: true, onTap: () {}),
      ),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Web')),
      isSemantics(isSelected: true, isButton: true),
    );
  });

  testWidgets('a screen reader can toggle it', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      _host(
        MuTheme.light(),
        MuFilterChip(label: 'Web', selected: false, onTap: () => taps++),
      ),
    );
    tester.semantics.tap(find.semantics.byLabel('Web'));
    expect(taps, 1);
  });

  testWidgets('switched off, it says so and can’t be focused', (tester) async {
    await tester.pumpWidget(
      _host(
        MuTheme.light(),
        const MuFilterChip(label: 'Web', selected: true, onTap: null),
      ),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Web')),
      isSemantics(
        isSelected: true,
        isButton: true,
        hasEnabledState: true,
        isEnabled: false,
        hasTapAction: false,
      ),
    );
    final focus = Focus.of(tester.element(find.text('Web')))..requestFocus();
    await tester.pump();
    expect(focus.hasPrimaryFocus, isFalse);
  });

  testWidgets('a label is cut only where the screen ends', (tester) async {
    const label = 'Yesterday, Wednesday 30 December 2026';
    final chip = MuFilterChip(label: label, selected: true, onTap: () {});
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(360, 640);
    addTearDown(tester.view.reset);

    // In a form, between the edges.
    await tester.pumpWidget(_host(MuTheme.light(), Wrap(children: [chip])));
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(MuFilterChip)).width, 360);

    // In a row that scrolls sideways there is room for all of it.
    await tester.pumpWidget(
      _host(
        MuTheme.light(),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(children: [chip]),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(MuFilterChip)).width, greaterThan(360));
  });

  testWidgets('a keyboard reaches a chip, rings it and toggles it', (
    tester,
  ) async {
    final strategy = FocusManager.instance.highlightStrategy;
    FocusManager.instance.highlightStrategy =
        FocusHighlightStrategy.alwaysTraditional;
    addTearDown(() => FocusManager.instance.highlightStrategy = strategy);
    var taps = 0;
    await tester.pumpWidget(
      _host(
        MuTheme.light(),
        MuFilterChip(label: 'Web', selected: false, onTap: () => taps++),
      ),
    );

    Focus.of(tester.element(find.text('Web'))).requestFocus();
    await tester.pump();
    await tester.pump(); // the ring follows a frame after the focus
    final ring = tester.widget<CustomPaint>(
      find
          .descendant(
            of: find.byType(MuFocusRing),
            matching: find.byType(CustomPaint),
          )
          .first,
    );
    expect(ring.foregroundPainter, isNotNull);

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    expect(taps, 1);
  });
}
