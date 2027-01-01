import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/filter_chips.dart';

/// "All" and a chip for each value, above a list.
void main() {
  late List<int?> picked;

  setUp(() => picked = []);

  Future<void> pump(
    WidgetTester tester, {
    int? selected,
    List<int> values = const [1, 2],
  }) async {
    tester.view
      ..physicalSize = const Size(360, 200)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(extensions: [MuTheme.light()]),
        home: Scaffold(
          body: FilterChips<int>(
            values: values,
            labelOf: (value) => 'Number $value',
            selected: selected,
            onSelected: picked.add,
          ),
        ),
      ),
    );
  }

  List<(String, bool)> chips(WidgetTester tester) => [
    for (final chip in tester.widgetList<MuFilterChip>(
      find.byType(MuFilterChip),
    ))
      (chip.label, chip.selected),
  ];

  testWidgets('without a filter, All is selected', (tester) async {
    await pump(tester);
    expect(chips(tester), [
      ('All', true),
      ('Number 1', false),
      ('Number 2', false),
    ]);

    await tester.tap(find.text('Number 2'));
    expect(picked, [2]);
  });

  testWidgets('a filter is selected, and All takes it off', (tester) async {
    await pump(tester, selected: 1);
    expect(chips(tester), [
      ('All', false),
      ('Number 1', true),
      ('Number 2', false),
    ]);

    await tester.tap(find.text('All'));
    expect(picked, [null]);
  });

  testWidgets('more than fit are reached by scrolling sideways', (
    tester,
  ) async {
    await pump(tester, values: [for (var i = 1; i <= 9; i++) i]);
    expect(tester.takeException(), isNull);
    expect(find.text('Number 9').hitTestable(), findsNothing);

    await tester.scrollUntilVisible(find.text('Number 9'), 200);
    await tester.tap(find.text('Number 9'));
    expect(picked, [9]);
  });
}
