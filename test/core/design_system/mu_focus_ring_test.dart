import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/focus_rings.dart';

Widget _host(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

/// A 100×40 control ringed as asked.
MuFocusRing _control({
  bool outside = false,
  bool inside = false,
  BorderRadiusGeometry? borderRadius,
  Widget child = const SizedBox(width: 100, height: 40),
}) => MuFocusRing(
  onActivate: () {},
  outside: outside,
  inside: inside,
  radius: 8,
  borderRadius: borderRadius,
  child: child,
);

/// The ring's painting, once Tab has put a keyboard on the control.
Future<RenderObject> _ringed(WidgetTester tester, MuFocusRing control) async {
  keyboardHighlights();
  await tester.pumpWidget(_host(control));
  await tester.sendKeyEvent(LogicalKeyboardKey.tab);
  await focusMoved(tester);
  return tester.renderObject(
    find
        .descendant(
          of: find.byType(MuFocusRing),
          matching: find.byType(CustomPaint),
        )
        .first,
  );
}

void main() {
  final ring = MuPalette.light.focusRing;

  testWidgets('outside, the ring hugs the control and keeps its size', (
    tester,
  ) async {
    final paint = await _ringed(tester, _control(outside: true));
    expect(tester.getSize(find.byType(MuFocusRing)), const Size(100, 40));
    expect(
      paint,
      paints..rrect(
        rrect: RRect.fromLTRBR(-1, -1, 101, 41, const Radius.circular(9)),
        color: ring,
        strokeWidth: 2,
        style: PaintingStyle.stroke,
      ),
    );
  });

  testWidgets(
    'inside, the ring lies over the control edge and keeps its size',
    (tester) async {
      final paint = await _ringed(tester, _control(inside: true));
      expect(tester.getSize(find.byType(MuFocusRing)), const Size(100, 40));
      expect(
        paint,
        paints..rrect(
          rrect: RRect.fromLTRBR(1, 1, 99, 39, const Radius.circular(7)),
          color: ring,
          strokeWidth: 2,
        ),
      );
    },
  );

  testWidgets('the ring follows uneven corners', (tester) async {
    final paint = await _ringed(
      tester,
      _control(
        outside: true,
        borderRadius: const BorderRadius.horizontal(
          left: Radius.circular(6),
          right: Radius.circular(20),
        ),
      ),
    );
    expect(
      paint,
      paints..rrect(
        rrect: RRect.fromLTRBAndCorners(
          -1,
          -1,
          101,
          41,
          topLeft: const Radius.circular(7),
          bottomLeft: const Radius.circular(7),
          topRight: const Radius.circular(21),
          bottomRight: const Radius.circular(21),
        ),
      ),
    );
  });

  testWidgets('only the control a keyboard is on shows a ring', (tester) async {
    keyboardHighlights();
    final inner = _control(outside: true);
    final outer = _control(
      outside: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [const SizedBox(width: 100, height: 40), inner],
      ),
    );
    await tester.pumpWidget(_host(outer));

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(ringsShown(tester), [outer]);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(ringsShown(tester), [
      inner,
    ], reason: 'the card leaves it to the button');

    await tester.sendKeyDownEvent(LogicalKeyboardKey.shift);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shift);
    await focusMoved(tester);
    expect(ringsShown(tester), [outer], reason: 'Shift+Tab goes back');
  });
}
