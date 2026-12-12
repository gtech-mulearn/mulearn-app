import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/input/mu_focus_ring.dart';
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

/// Whether the keyboard focus ring shows around the [label] segment.
bool _ringed(WidgetTester tester, String label) {
  final ring = tester.widget<DecoratedBox>(
    find
        .descendant(
          of: find.ancestor(
            of: find.text(label),
            matching: find.byType(MuFocusRing),
          ),
          matching: find.byType(DecoratedBox),
        )
        .first,
  );
  return (ring.decoration as BoxDecoration).border != null;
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

  testWidgets(
    'a keyboard reaches a segment, rings it and picks it with Space',
    (tester) async {
      final strategy = FocusManager.instance.highlightStrategy;
      FocusManager.instance.highlightStrategy =
          FocusHighlightStrategy.alwaysTraditional;
      addTearDown(() => FocusManager.instance.highlightStrategy = strategy);
      String? chosen;
      await tester.pumpWidget(_studentsOrColleges((v) => chosen = v));

      Focus.of(tester.element(find.text('Colleges'))).requestFocus();
      await tester.pump();
      await tester.pump(); // the ring follows a frame after the focus
      expect(_ringed(tester, 'Colleges'), isTrue);
      expect(_ringed(tester, 'Students'), isFalse);

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(chosen, 'Colleges');
    },
  );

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
