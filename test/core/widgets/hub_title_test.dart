import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/widgets/hub_title.dart';

void main() {
  Future<void> pump(WidgetTester tester, {double textScale = 1}) {
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    return tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(width: 320, child: HubTitle('Intern workspace')),
          ),
        ),
      ),
    );
  }

  testWidgets('is a heading for a screen reader', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester);
    expect(
      tester.getSemantics(find.text('Intern workspace')),
      matchesSemantics(label: 'Intern workspace', isHeader: true),
    );
    semantics.dispose();
  });

  testWidgets('keeps its words whole at twice the text size', (tester) async {
    await pump(tester, textScale: 2);
    final text = tester.renderObject<RenderParagraph>(
      find.text('Intern workspace'),
    );
    // Each word is on one line.
    for (final (from, to) in [(0, 6), (7, 16)]) {
      final boxes = text.getBoxesForSelection(
        TextSelection(baseOffset: from, extentOffset: to),
      );
      expect(boxes, hasLength(1));
    }
    expect(tester.getSize(find.byType(HubTitle)).width, 320);
  });
}
