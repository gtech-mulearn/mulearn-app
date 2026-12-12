import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

Widget _host(Widget child, {TextScaler scaler = TextScaler.noScaling}) =>
    MaterialApp(
      theme: ThemeData(extensions: [MuTheme.light()]),
      home: MediaQuery(
        data: MediaQueryData(size: const Size(390, 844), textScaler: scaler),
        child: Scaffold(
          body: Center(child: SizedBox(width: 350, child: child)),
        ),
      ),
    );

void main() {
  testWidgets('a short action sits on the right edge, not mid-row', (
    tester,
  ) async {
    var opened = 0;
    await tester.pumpWidget(
      _host(
        MuSectionEyebrow(
          'Mentors (15)',
          action: 'See all',
          onAction: () => opened++,
        ),
      ),
    );

    final heading = tester.getRect(find.byType(MuSectionEyebrow));
    final action = tester.getRect(find.widgetWithText(MuButton, 'See all'));
    expect(action.right, moreOrLessEquals(heading.right, epsilon: 0.5));

    await tester.tap(find.text('See all'));
    expect(opened, 1);
  });

  testWidgets('at a large text size, both still fit', (tester) async {
    await tester.pumpWidget(
      _host(
        MuSectionEyebrow(
          'Organisations (1775)',
          action: 'See all',
          onAction: () {},
        ),
        scaler: const TextScaler.linear(2),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('ORGANISATIONS (1775)'), findsOneWidget);
    expect(find.text('See all'), findsOneWidget);
  });
}
