import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

Widget _field({
  bool focused = false,
  String? error,
  bool readOnly = false,
  bool multiline = false,
  double textScale = 1,
}) => MaterialApp(
  home: Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(textScale)),
      child: Scaffold(
        body: Center(
          child: SizedBox(
            width: 320,
            child: MuFieldChrome(
              label: 'Name',
              focused: focused,
              error: error,
              readOnly: readOnly,
              multiline: multiline,
              child: const Text('Aysha'),
            ),
          ),
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('the line under a field: the error, else the help, else none', (
    tester,
  ) async {
    Future<void> pump(MuFieldNote note) => tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: Center(child: note)),
      ),
    );

    await pump(const MuFieldNote(help: 'As on your card.'));
    expect(find.text('As on your card.'), findsOneWidget);

    await pump(const MuFieldNote(help: 'As on your card.', error: ''));
    expect(find.text('As on your card.'), findsOneWidget);

    await pump(
      const MuFieldNote(help: 'As on your card.', error: 'Add your name'),
    );
    expect(find.text('As on your card.'), findsNothing);
    expect(
      tester.getSemantics(find.text('Add your name')),
      isSemantics(isLiveRegion: true),
    );

    await pump(const MuFieldNote(help: ''));
    expect(tester.getSize(find.byType(MuFieldNote)), Size.zero);
  });

  testWidgets('a screen reader hears the frame, unless the child is a field', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    Future<Iterable<Object>> stops({required bool childIsField}) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MuFieldChrome(
              label: 'Name',
              childIsField: childIsField,
              onTap: () {},
              child: Semantics(container: true, child: const Text('Aysha')),
            ),
          ),
        ),
      );
      expect(find.text('Name'), findsOneWidget);
      return tester.semantics.simulatedAccessibilityTraversal();
    }

    final name = isSemantics(label: 'Aysha', hasTapAction: false);
    expect(await stops(childIsField: true), [name]);
    expect(await stops(childIsField: false), [
      isSemantics(label: 'Name'),
      isSemantics(label: '', hasTapAction: true),
      name,
    ]);
    handle.dispose();
  });

  // At large text sizes a single line outgrows the box's 56dp minimum.
  final cases = <(String, bool, double)>[
    ('', false, 1),
    (', on many lines', true, 1),
    (', on one tall line', false, 4),
  ];
  for (final (name, multiline, textScale) in cases) {
    testWidgets('the text and box stay put when the ring thickens$name', (
      tester,
    ) async {
      Future<(Offset, Size)> shown({
        bool focused = false,
        String? error,
        bool readOnly = false,
      }) async {
        await tester.pumpWidget(
          _field(
            multiline: multiline,
            textScale: textScale,
            focused: focused,
            error: error,
            readOnly: readOnly,
          ),
        );
        await tester.pumpAndSettle();
        // From the label, since an error line below moves the field.
        return (
          tester.getTopLeft(find.text('Aysha')) -
              tester.getTopLeft(find.text('Name')),
          tester.getSize(find.byType(AnimatedContainer)),
        );
      }

      final rest = await shown();
      expect(await shown(focused: true), rest, reason: 'focused');
      expect(
        await shown(error: 'Add your name'),
        rest,
        reason: 'with an error',
      );
      expect(await shown(readOnly: true), rest, reason: 'read-only');
    });
  }
}
