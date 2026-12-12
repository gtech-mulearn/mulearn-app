import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/navigation/mu_segmented.dart';
import 'package:mulearn_app/core/design_system/theme/mu_theme.dart';

/// Students / Colleges at 320dp, keeping each choice and reporting it.
Widget _studentsOrColleges(ValueChanged<String> onChanged) {
  var selected = 'Students';
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: SizedBox(
          width: 320,
          child: StatefulBuilder(
            builder: (context, setState) => MuSegmented<String>(
              values: const ['Students', 'Colleges'],
              selected: selected,
              label: (v) => v,
              onChanged: (v) {
                setState(() => selected = v);
                onChanged(v);
              },
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('segments are selectable buttons and report the tapped option', (
    tester,
  ) async {
    var selected = 'Students';
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 320,
              child: StatefulBuilder(
                builder: (context, setState) => MuSegmented<String>(
                  values: const ['Students', 'Colleges'],
                  selected: selected,
                  label: (v) => v,
                  onChanged: (v) => setState(() => selected = v),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Students')),
      isSemantics(isSelected: true, isButton: true),
    );
    await tester.tap(find.bySemanticsLabel('Colleges'));
    await tester.pumpAndSettle();
    expect(selected, 'Colleges');
    expect(
      tester.getSemantics(find.bySemanticsLabel('Colleges')),
      isSemantics(isSelected: true, isButton: true),
    );
  });

  testWidgets('a screen reader can choose a segment', (tester) async {
    String? chosen;
    await tester.pumpWidget(_studentsOrColleges((v) => chosen = v));
    tester.semantics.tap(find.semantics.byLabel('Colleges'));
    await tester.pumpAndSettle();
    expect(chosen, 'Colleges');
    expect(
      tester.getSemantics(find.bySemanticsLabel('Colleges')),
      isSemantics(isSelected: true, isButton: true, hasTapAction: true),
    );
  });

  for (final (name, mu) in [
    ('light', MuTheme.light()),
    ('dark', MuTheme.dark()),
  ]) {
    testWidgets('$name: the selected pill has an ink-2 outline', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: [mu]),
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: 320,
                child: MuSegmented<String>(
                  values: const ['Karma', 'Achievements'],
                  selected: 'Karma',
                  label: (v) => v,
                  onChanged: (_) {},
                ),
              ),
            ),
          ),
        ),
      );
      final pill = tester.widget<DecoratedBox>(
        find.descendant(
          of: find.byType(FractionallySizedBox),
          matching: find.byType(DecoratedBox),
        ),
      );
      final d = pill.decoration as BoxDecoration;
      expect(d.color, mu.colors.surface);
      expect(d.border, Border.all(color: mu.colors.ink2, width: 1.5));
      expect(d.boxShadow, isNull);
    });
  }
}
