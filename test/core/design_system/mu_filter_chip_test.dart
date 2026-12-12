import 'package:flutter/material.dart';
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
}
