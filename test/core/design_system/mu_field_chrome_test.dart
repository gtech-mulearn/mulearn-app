import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

Widget _field({
  bool focused = false,
  String? error,
  bool readOnly = false,
  bool multiline = false,
}) => MaterialApp(
  home: Scaffold(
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
);

void main() {
  for (final multiline in [false, true]) {
    testWidgets('the text stays put when the ring thickens'
        '${multiline ? ', on many lines' : ''}', (tester) async {
      Future<Offset> textAt(Widget field) async {
        await tester.pumpWidget(field);
        await tester.pumpAndSettle();
        // From the label, since an error line below moves the field.
        return tester.getTopLeft(find.text('Aysha')) -
            tester.getTopLeft(find.text('Name'));
      }

      final rest = await textAt(_field(multiline: multiline));
      expect(
        await textAt(_field(multiline: multiline, focused: true)),
        rest,
        reason: 'focused',
      );
      expect(
        await textAt(_field(multiline: multiline, error: 'Add your name')),
        rest,
        reason: 'with an error',
      );
      expect(
        await textAt(_field(multiline: multiline, readOnly: true)),
        rest,
        reason: 'read-only',
      );
    });
  }
}
