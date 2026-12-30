import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/mu_form_page.dart';

void _nothing() {}

void main() {
  final name = TextEditingController();

  /// Opens the form over another page.
  Future<void> open(
    WidgetTester tester, {
    VoidCallback? onSubmit = _nothing,
    bool sending = false,
    bool dirty = false,
    int fields = 1,
    Size size = const Size(360, 640),
  }) async {
    name.clear();
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = size;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(extensions: [MuTheme.light()]),
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push<void>(
              MaterialPageRoute(
                builder: (_) => MuFormPage(
                  title: 'New thing',
                  submitLabel: 'Create thing',
                  onSubmit: onSubmit,
                  sending: sending,
                  dirty: dirty,
                  controllers: [name],
                  fields: [
                    MuTextField(label: 'Name', controller: name),
                    for (var i = 1; i < fields; i++)
                      SizedBox(height: 200, child: Text('Field $i')),
                  ],
                ),
              ),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> goBack(WidgetTester tester) async {
    await tester.binding.handlePopRoute();
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  testWidgets('the button sends the form', (tester) async {
    var sent = 0;
    await open(tester, onSubmit: () => sent++);
    expect(find.text('New thing'), findsOneWidget);

    await tester.tap(find.text('Create thing'));
    expect(sent, 1);
  });

  testWidgets('without anything to send the button is off, not the page', (
    tester,
  ) async {
    await open(tester, onSubmit: null);
    expect(tester.widget<MuButton>(find.byType(MuButton)).onPressed, isNull);
    expect(find.text('Create thing'), findsOneWidget);
    await goBack(tester);
    expect(find.text('New thing'), findsNothing);
  });

  testWidgets('while it is sent the button and going back wait', (
    tester,
  ) async {
    var sent = 0;
    await open(tester, onSubmit: () => sent++, sending: true);
    expect(find.text('Create thing'), findsNothing);
    await tester.tap(find.text('Saving…'));
    expect(sent, 0);

    await goBack(tester);
    expect(find.text('New thing'), findsOneWidget);
  });

  testWidgets('leaving asks first once something was typed', (tester) async {
    await open(tester);
    await goBack(tester);
    expect(find.text('open'), findsOneWidget);

    await open(tester);
    await tester.enterText(find.byType(TextField), 'Ada');
    await tester.pump();
    await goBack(tester);
    expect(find.text('New thing'), findsOneWidget);
    expect(find.textContaining('Discard'), findsWidgets);
  });

  testWidgets('or something else was changed', (tester) async {
    await open(tester, dirty: true);
    await goBack(tester);
    expect(find.textContaining('Discard'), findsWidgets);
  });

  testWidgets('builds every field at once, and the button stays in view', (
    tester,
  ) async {
    await open(tester, fields: 12);
    expect(find.text('Field 11'), findsOneWidget);
    expect(find.text('Field 11').hitTestable(), findsNothing);
    expect(find.text('Create thing').hitTestable(), findsOneWidget);
  });
}
