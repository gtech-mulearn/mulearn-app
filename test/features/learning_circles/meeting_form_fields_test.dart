import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/learning_circles/presentation/widgets/meeting_form_fields.dart';

import '../../support/focus_rings.dart';

void main() {
  testWidgets('the meeting time opens its picker from the keyboard and '
      'reads as one button', (tester) async {
    keyboardHighlights();
    // Tall enough to build the whole form.
    tester.view.physicalSize = const Size(1170, 7500);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MeetingFormFields(
            title: 'New meeting',
            isSubmitting: false,
            submitLabel: 'Create meeting',
            onSubmit: (_) async {},
          ),
        ),
      ),
    );
    expect(find.semantics.byLabel('When, Pick a date and time'), findsOne);

    Focus.of(tester.element(find.text('When'))).requestFocus();
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<MuFieldChrome>(find.widgetWithText(MuFieldChrome, 'When'))
          .focused,
      isTrue,
      reason: 'framed like a focused field',
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('Select date'), findsOneWidget);
  });
}
