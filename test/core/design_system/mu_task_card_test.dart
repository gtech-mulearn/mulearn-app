import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/content/mu_task_card.dart';
import 'package:mulearn_app/core/design_system/input/mu_filter_chip.dart';
import 'package:mulearn_app/core/design_system/tokens/mu_tokens.g.dart';

Widget _host(Widget child) => MaterialApp(
  home: Scaffold(
    body: Center(child: SizedBox(width: 320, child: child)),
  ),
);

void main() {
  testWidgets('task card prints the hashtag on its tab and opens', (
    tester,
  ) async {
    var opened = 0;
    await tester.pumpWidget(
      _host(
        MuTaskCard(
          title: 'Build a React to-do list',
          karma: 150,
          hashtag: '#cl-react-todo',
          eyebrow: 'Level 3 · Web Development',
          description: 'Use hooks and push it to a public repo.',
          onTap: () => opened++,
        ),
      ),
    );
    expect(find.text('#cl-react-todo'), findsOneWidget);
    expect(find.text('LEVEL 3 · WEB DEVELOPMENT'), findsOneWidget);
    expect(find.text('+150'), findsOneWidget);
    expect(
      find.bySemanticsLabel(
        'Build a React to-do list, #cl-react-todo, 150 karma',
      ),
      findsOneWidget,
    );
    await tester.tap(find.byType(MuTaskCard));
    await tester.pumpAndSettle();
    expect(opened, 1);
  });

  testWidgets('a done task says it was earned, in words', (tester) async {
    await tester.pumpWidget(
      _host(
        const MuTaskCard(
          title: 'Self Introduction',
          karma: 20,
          hashtag: '#ge-self-intro',
          state: MuTaskState.done,
        ),
      ),
    );
    expect(find.text('+20 earned'), findsOneWidget);
    final tab = tester
        .widgetList<Container>(
          find.descendant(
            of: find.byType(MuTaskCard),
            matching: find.byType(Container),
          ),
        )
        .map((c) => (c.decoration as BoxDecoration?)?.color)
        .toList();
    expect(tab, contains(MuPalette.light.success));
  });

  testWidgets(
    'a missing hashtag prints "task" and a long title does not overflow',
    (tester) async {
      await tester.pumpWidget(
        _host(
          const MuTaskCard(
            title:
                'A very long task title that keeps going well past two lines on a narrow phone screen',
            karma: 1200,
          ),
        ),
      );
      expect(find.text('task'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  group('the hashtag tab on a night panel (#197)', () {
    BoxDecoration tabOf(WidgetTester tester, String tag) =>
        tester
                .widget<Container>(
                  find
                      .ancestor(
                        of: find.text(tag),
                        matching: find.byType(Container),
                      )
                      .first,
                )
                .decoration!
            as BoxDecoration;

    Widget card({bool onDark = false, MuTaskState state = MuTaskState.open}) =>
        MuTaskCard(
          title: 'Build a React to-do list',
          karma: 150,
          hashtag: '#cl-react-todo',
          state: state,
          onDark: onDark,
        );

    testWidgets('by default the tab is exactly as before: no outline', (
      tester,
    ) async {
      await tester.pumpWidget(_host(card()));
      final tab = tabOf(tester, '#cl-react-todo');
      expect(tab.color, MuPalette.light.night);
      expect(tab.border, isNull);
    });

    testWidgets('onDark outlines the open tab above the card, not below', (
      tester,
    ) async {
      await tester.pumpWidget(_host(card(onDark: true)));
      expect(tester.takeException(), isNull);
      final tab = tabOf(tester, '#cl-react-todo');
      expect(tab.color, MuPalette.light.night);
      final border = tab.border! as Border;
      final edge = MuPalette.light.onNight2.withValues(alpha: 0.5);
      expect(border.top.color, edge);
      expect(border.left.color, edge);
      expect(border.right.color, edge);
      expect(border.bottom, BorderSide.none);
    });

    testWidgets('onDark leaves coloured tabs alone', (tester) async {
      await tester.pumpWidget(
        _host(card(onDark: true, state: MuTaskState.done)),
      );
      final tab = tabOf(tester, '#cl-react-todo');
      expect(tab.color, MuPalette.light.success);
      expect(tab.border, isNull);
    });
  });

  testWidgets('filter chip reports selection to screen readers and taps', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      _host(MuFilterChip(label: 'All', selected: true, onTap: () => taps++)),
    );
    expect(
      tester.getSemantics(find.byType(MuFilterChip)),
      isSemantics(isSelected: true, isButton: true, label: 'All'),
    );
    await tester.tap(find.byType(MuFilterChip));
    await tester.pumpAndSettle();
    expect(taps, 1);
    expect(
      tester.getSize(find.byType(MuFilterChip)).height,
      greaterThanOrEqualTo(MuSizes.touchMin),
    );
  });
}
