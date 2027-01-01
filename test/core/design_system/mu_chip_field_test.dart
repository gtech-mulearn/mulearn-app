import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

enum _Size { small, medium, large }

void main() {
  Future<void> pump(
    WidgetTester tester, {
    _Size? selected,
    ValueChanged<_Size>? onChanged,
    String? help,
    String? error,
  }) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: 340,
            child: MuChipField<_Size>(
              label: 'Size',
              values: _Size.values,
              labelOf: (size) => 'It is ${size.name}',
              selected: selected,
              onChanged: onChanged,
              help: help,
              error: error,
            ),
          ),
        ),
      ),
    ),
  );

  MuFilterChip chip(WidgetTester tester, _Size size) =>
      tester.widget(find.widgetWithText(MuFilterChip, 'It is ${size.name}'));

  testWidgets('shows every choice, the one that is made, and reports a tap', (
    tester,
  ) async {
    final picked = <_Size>[];
    await pump(tester, selected: _Size.medium, onChanged: picked.add);
    expect(find.text('Size'), findsOneWidget);
    expect(
      [for (final size in _Size.values) chip(tester, size).selected],
      [false, true, false],
    );

    await tester.tap(find.text('It is large'));
    await tester.tap(find.text('It is medium'));
    expect(picked, [_Size.large, _Size.medium]);
  });

  testWidgets('has none chosen until one is', (tester) async {
    await pump(tester, onChanged: (_) {});
    expect(
      [for (final size in _Size.values) chip(tester, size).selected],
      [false, false, false],
    );
  });

  testWidgets('says what helps, or else what is wrong', (tester) async {
    await pump(tester, onChanged: (_) {}, help: 'Pick the closest.');
    expect(find.text('Pick the closest.'), findsOneWidget);

    await pump(
      tester,
      onChanged: (_) {},
      help: 'Pick the closest.',
      error: 'Pick one.',
    );
    expect(find.text('Pick one.'), findsOneWidget);
    expect(find.text('Pick the closest.'), findsNothing);
  });

  testWidgets('switched off, it keeps its choice and takes no tap', (
    tester,
  ) async {
    await pump(tester, selected: _Size.small);
    expect(chip(tester, _Size.small).selected, isTrue);
    expect(chip(tester, _Size.large).onTap, isNull);
    expect(
      tester
          .widget<Opacity>(
            find.descendant(
              of: find.byType(MuChipField<_Size>),
              matching: find.byType(Opacity),
            ),
          )
          .opacity,
      MuOpacity.disabled,
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('It is large')),
      isSemantics(isButton: true, hasEnabledState: true, isEnabled: false),
    );
  });
}
