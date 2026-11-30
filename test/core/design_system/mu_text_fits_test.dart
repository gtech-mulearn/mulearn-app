import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/text_layout.dart';

/// Numbers and words are never broken across lines or cut off, on narrow
/// phones and with larger text. These are the shared pieces most screens use.
const _long = 'Data Structures and Algorithm';

void main() {
  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    double width = 320,
    double scale = 1,
  }) => tester.pumpWidget(
    MaterialApp(
      theme: MuThemeData.light(),
      home: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(scale)),
        child: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: width,
              child: SingleChildScrollView(child: child),
            ),
          ),
        ),
      ),
    ),
  );

  void expectReadable(WidgetTester tester) {
    expect(brokenWords(tester), isEmpty, reason: 'split inside a word');
    expect(cutTexts(tester), isEmpty, reason: 'cut off');
    expect(tester.takeException(), isNull);
  }

  for (final scale in [1.0, 1.3, 2.0]) {
    testWidgets('three stat tiles in a row at ${scale}x', (tester) async {
      await pump(
        tester,
        const Row(
          children: [
            Expanded(
              child: MuStatTile(label: 'Learners', value: '29,779'),
            ),
            Expanded(
              child: MuStatTile(label: 'Campuses', value: '35'),
            ),
            Expanded(
              child: MuStatTile(label: 'Karma', value: '4,239,367'),
            ),
          ],
        ),
        scale: scale,
      );

      expectReadable(tester);
      // The number stays whole, on one line.
      expect(find.text('4,239,367'), findsOneWidget);
    });

    testWidgets('half-width home tiles at ${scale}x', (tester) async {
      await pump(
        tester,
        MuBento(
          tiles: [
            MuTile(
              title: 'Problem statements',
              meta: 'Real problems',
              onTap: () {},
            ),
            MuTile(
              title: 'Jobs & internships',
              meta: 'Find work',
              onTap: () {},
            ),
            MuTile(
              title: 'Deploying Django on Render for production',
              size: MuTileSize.tall,
              pill: const MuPill('Circle · Fri 13 Nov'),
              onTap: () {},
            ),
            MuTile(title: 'Learning circles', meta: 'In a group', onTap: () {}),
          ],
        ),
        scale: scale,
      );

      expectReadable(tester);
    });

    testWidgets('karma meter rank at ${scale}x', (tester) async {
      await pump(
        tester,
        const MuKarmaMeter(
          total: 86731,
          level: 'Level 5',
          rank: 'Mentor rank #12457 · Top 100%',
        ),
        scale: scale,
      );

      expectReadable(tester);
    });

    testWidgets('a long button label at ${scale}x', (tester) async {
      await pump(
        tester,
        MuButton(label: 'Create a new session', onPressed: () {}),
        width: 150,
        scale: scale,
      );

      expect(cutTexts(tester), isEmpty);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a word wider than its space is drawn smaller, not split', (
    tester,
  ) async {
    await pump(
      tester,
      const MuKeepWords(
        child: Text('SREEKRISHNAPURAM', style: TextStyle(fontSize: 40)),
      ),
      width: 200,
    );

    expect(brokenWords(tester), isEmpty);
    final box = tester.getRect(find.byType(MuKeepWords));
    expect(box.width, lessThanOrEqualTo(200));
    expect(
      tester.getRect(find.text('SREEKRISHNAPURAM')).right,
      lessThanOrEqualTo(box.right + 0.5),
    );
  });

  testWidgets('text that already fits keeps its size', (tester) async {
    const style = TextStyle(fontSize: 20);
    await pump(tester, const Text(_long, style: style));
    final plain = tester.getSize(find.text(_long));

    await pump(tester, const MuKeepWords(child: Text(_long, style: style)));

    expect(tester.getSize(find.text(_long)), plain);
    expect(tester.getSize(find.byType(MuKeepWords)).height, plain.height);
  });

  testWidgets('it works where rows are sized to their tallest child', (
    tester,
  ) async {
    await pump(
      tester,
      const IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: MuKeepWords(
                child: Text('SREEKRISHNAPURAM', style: TextStyle(fontSize: 40)),
              ),
            ),
            Expanded(child: Text('short')),
          ],
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(brokenWords(tester), isEmpty);
  });
}
