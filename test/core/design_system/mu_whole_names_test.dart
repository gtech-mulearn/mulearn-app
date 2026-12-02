import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// Names of people and colleges are never cut off: on a narrow phone, with
/// normal and doubled text, every one wraps and can be read in full.
const _college =
    'GOVERNMENT ENGINEERING COLLEGE SREEKRISHNAPURAM PALAKKAD KERALA';
const _person = 'Muhammad Safwan Chirakkal Sulaiman Puthiyapurayil';

const _top = [
  MuRankEntry(name: _person, karma: 86731, subtitle: _college),
  MuRankEntry(name: 'Vedha Mahadevan', karma: 78179),
  MuRankEntry(name: 'Chris Thomas Abraham', karma: 75230),
];

void main() {
  Future<void> pump(WidgetTester tester, Widget child, double scale) =>
      tester.pumpWidget(
        MaterialApp(
          theme: MuThemeData.light(),
          home: MediaQuery(
            data: MediaQueryData(
              size: const Size(320, 640),
              textScaler: TextScaler.linear(scale),
            ),
            child: Scaffold(
              body: Center(
                child: SizedBox(
                  width: 320,
                  child: SingleChildScrollView(child: child),
                ),
              ),
            ),
          ),
        ),
      );

  /// [text] is laid out whole: no ellipsis and no line dropped.
  void expectWhole(WidgetTester tester, String text) {
    final paragraph = tester.renderObject<RenderParagraph>(
      find.descendant(
        of: find.text(text),
        matching: find.byType(RichText),
        matchRoot: true,
      ),
    );
    expect(paragraph.overflow, isNot(TextOverflow.ellipsis), reason: text);
    expect(paragraph.maxLines, isNull, reason: text);
    expect(paragraph.didExceedMaxLines, isFalse, reason: text);
  }

  for (final scale in [1.0, 2.0]) {
    testWidgets('leaderboard row at ${scale}x text', (tester) async {
      await pump(
        tester,
        MuRankRow(rank: 4, entry: _top.first, maxKarma: 86731),
        scale,
      );

      expectWhole(tester, _person);
      expectWhole(tester, _college);
      expect(tester.takeException(), isNull);
    });

    testWidgets('podium at ${scale}x text', (tester) async {
      await pump(tester, const MuPodium(top: _top), scale);

      expectWhole(tester, _person);
      expectWhole(tester, 'Chris Thomas Abraham');
      expect(tester.takeException(), isNull);
    });

    testWidgets('campus card at ${scale}x text', (tester) async {
      await pump(
        tester,
        const MuCampusCrest(
          code: 'GECSKP',
          name: _college,
          caption: 'Computer Science and Engineering · Member since 2025',
          rank: 8,
          scope: 'in Kerala',
        ),
        scale,
      );

      expectWhole(tester, _college);
      expectWhole(
        tester,
        'Computer Science and Engineering · Member since 2025',
      );
      expect(tester.takeException(), isNull);
    });
  }
}
