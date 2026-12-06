import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/auth/presentation/widgets/auth_switch_prompt.dart';

/// #195: "New to μLearn?" and "Create an account" were centred on each
/// other, not set on one baseline, so the link sat higher than the question.
/// (The test font hides most of the old offset; the real fonts showed it.)
void main() {
  Future<void> pump(
    WidgetTester tester, {
    required double width,
    double textScale = 1,
    VoidCallback? onPressed,
  }) async {
    await tester.binding.setSurfaceSize(Size(width, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        theme: MuThemeData.light(),
        home: MediaQuery(
          data: MediaQueryData(
            size: Size(width, 800),
            textScaler: TextScaler.linear(textScale),
          ),
          child: Scaffold(
            body: Padding(
              // The sign-in screen's gutter.
              padding: const EdgeInsets.symmetric(horizontal: MuSpacing.space5),
              child: Center(
                child: AuthSwitchPrompt(
                  question: 'New to μLearn?',
                  action: 'Create an account',
                  onPressed: onPressed ?? () {},
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  /// Where [text]'s first line sits on screen.
  double baselineOf(WidgetTester tester, Finder text) {
    final p = tester.renderObject<RenderParagraph>(text);
    final baseline = p.getDryBaseline(p.constraints, TextBaseline.alphabetic)!;
    return p.localToGlobal(Offset(0, baseline)).dy;
  }

  final question = find.textContaining('New to μLearn?', findRichText: true);
  final link = find.text('Create an account');

  /// Where the line holding the question's words ends on screen.
  double questionLineBottom(WidgetTester tester) {
    final p = tester.renderObject<RenderParagraph>(question);
    final boxes = p.getBoxesForSelection(
      const TextSelection(baseOffset: 0, extentOffset: 'New to μLearn?'.length),
    );
    final bottom = boxes.map((b) => b.bottom).reduce((a, b) => a > b ? a : b);
    return p.localToGlobal(Offset(0, bottom)).dy;
  }

  testWidgets('the question and the link share a baseline', (tester) async {
    // Wide enough for one line in the test font.
    await pump(tester, width: 720);

    expect(
      baselineOf(tester, link),
      moreOrLessEquals(baselineOf(tester, question), epsilon: 0.01),
    );
  });

  for (final scale in [1.0, 2.0]) {
    testWidgets('at 360dp and ${scale}x text it wraps without overflow', (
      tester,
    ) async {
      var taps = 0;
      await pump(tester, width: 360, textScale: scale, onPressed: () => taps++);

      expect(tester.takeException(), isNull);
      final prompt = tester.getRect(find.byType(AuthSwitchPrompt));
      expect(prompt.width, lessThanOrEqualTo(360 - 2 * MuSpacing.space5));
      // The link moved under the question instead of running off: it starts
      // below the bottom of the question's own line, not just lower than
      // the paragraph's top (which the taller button would also give).
      expect(
        tester.getRect(link).top,
        greaterThanOrEqualTo(questionLineBottom(tester)),
      );
      expect(
        tester.getSize(find.byType(MuButton)).height,
        greaterThanOrEqualTo(MuSizes.touchMin),
      );

      await tester.tap(link);
      await tester.pumpAndSettle();
      expect(taps, 1);
    });
  }

  for (final scale in [0.85, 0.7]) {
    testWidgets('at ${scale}x text the link keeps a 48dp hit area on screen', (
      tester,
    ) async {
      var taps = 0;
      await pump(tester, width: 720, textScale: scale, onPressed: () => taps++);

      // As drawn: the inline button is scaled with the text around it.
      final drawn = tester.getRect(find.byType(MuButton));
      expect(drawn.height, greaterThanOrEqualTo(MuSizes.touchMin - 0.01));
      // Still on the question's line, on its baseline.
      expect(
        baselineOf(tester, link),
        moreOrLessEquals(baselineOf(tester, question), epsilon: 0.01),
      );

      // The edge of the 48dp area still taps.
      await tester.tapAt(drawn.bottomCenter - const Offset(0, 2));
      expect(taps, 1);
    });
  }

  testWidgets('the link is still a button to screen readers', (tester) async {
    final handle = tester.ensureSemantics();
    await pump(tester, width: 720);

    // Its own node, not folded into the question.
    expect(
      tester.getSemantics(find.bySemanticsLabel('Create an account')),
      isSemantics(label: 'Create an account', isButton: true, isEnabled: true),
    );
    expect(find.bySemanticsLabel('New to μLearn?'), findsOneWidget);
    handle.dispose();
  });
}
