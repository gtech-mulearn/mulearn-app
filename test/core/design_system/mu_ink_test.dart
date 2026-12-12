import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

// A row on a filled card, the way a group or list shows it.
Widget _onACard(Widget child) => MaterialApp(
  home: Scaffold(
    body: Center(
      child: SizedBox(
        width: 340,
        child: ColoredBox(color: Colors.white, child: child),
      ),
    ),
  ),
);

void main() {
  final rows = <(String, Type, Widget)>[
    (
      'MuCampusCrest',
      MuCampusCrest,
      MuCampusCrest(
        code: 'CET',
        name: 'College of Engineering Trivandrum',
        onTap: () {},
      ),
    ),
    (
      'MuFeedRow',
      MuFeedRow,
      MuFeedRow(
        leading: const MuFeedIcon(LucideIcons.bell),
        subject: 'Aysha',
        body: 'joined your circle',
        onTap: () {},
      ),
    ),
  ];
  for (final (name, type, row) in rows) {
    testWidgets("$name's ink shows over its fill and the card's", (
      tester,
    ) async {
      await tester.pumpWidget(_onACard(row));

      // Ink paints on the nearest Material, under everything drawn above
      // it: that Material has to be the row's own, over the card, and no
      // fill between it and the ink may cover the row.
      final ink = find.byType(InkWell);
      final material = find
          .ancestor(of: ink, matching: find.byType(Material))
          .first;
      expect(
        find.ancestor(of: material, matching: find.byType(type)),
        findsOneWidget,
        reason: "the ink paints on the row's own material, over the card",
      );
      final rowSize = tester.getSize(ink);
      final fills = tester
          .widgetList<Container>(
            find.descendant(of: ink, matching: find.byType(Container)),
          )
          .where(
            (box) =>
                (box.decoration as BoxDecoration?)?.color != null &&
                tester.getSize(find.byWidget(box)) == rowSize,
          );
      expect(fills, isEmpty, reason: 'no fill over the ink covers the row');
    });
  }
}
