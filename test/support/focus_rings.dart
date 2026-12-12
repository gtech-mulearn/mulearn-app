import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/input/mu_focus_ring.dart';

/// Shows focus highlights as a hardware keyboard does, for this test only.
void keyboardHighlights() {
  final strategy = FocusManager.instance.highlightStrategy;
  FocusManager.instance.highlightStrategy =
      FocusHighlightStrategy.alwaysTraditional;
  addTearDown(() => FocusManager.instance.highlightStrategy = strategy);
}

/// Focus has just moved: the ring follows a frame later.
Future<void> focusMoved(WidgetTester tester) async {
  await tester.pump();
  await tester.pump();
}

/// The kit focus rings drawing their outline now.
List<MuFocusRing> ringsShown(WidgetTester tester) => [
  for (final ring in tester.widgetList<MuFocusRing>(find.byType(MuFocusRing)))
    if (_shows(tester, ring)) ring,
];

bool _shows(WidgetTester tester, MuFocusRing ring) {
  final of = find.byWidget(ring);
  if (ring.outside || ring.inside) {
    final paint = tester.widget<CustomPaint>(
      find.descendant(of: of, matching: find.byType(CustomPaint)).first,
    );
    return paint.foregroundPainter != null;
  }
  final box = tester.widget<DecoratedBox>(
    find.descendant(of: of, matching: find.byType(DecoratedBox)).first,
  );
  return (box.decoration as BoxDecoration).border != null;
}
