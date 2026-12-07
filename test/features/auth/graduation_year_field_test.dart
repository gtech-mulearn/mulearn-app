import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/auth/presentation/widgets/graduation_year_field.dart';

/// Year of passing at sign-up: any year from 2000 to 2040, a past one too.
/// Someone who has passed out joins as alumni, and the learner form says so
/// (#204).
void main() {
  const note = "This year has passed, so you'll be listed as alumni.";
  const error = 'Enter a year from 2000 to 2040.';

  test('takes any year from 2000 to 2040', () {
    for (final year in ['2000', '2015', '2026', '2040', ' 2027 ']) {
      expect(GraduationYearField.validate(year), isNull, reason: year);
    }
  });

  test('refuses anything else, saying what goes', () {
    for (final year in [null, '', '1999', '2041', '20', 'abcd']) {
      expect(GraduationYearField.validate(year), error, reason: '$year');
    }
  });

  Future<Finder> pump(WidgetTester tester, {bool alumniNote = true}) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          clockProvider.overrideWithValue(() => DateTime(2026, 12, 7)),
        ],
        child: MaterialApp(
          theme: MuThemeData.light(),
          home: Scaffold(
            body: Form(
              child: GraduationYearField(
                controller: controller,
                alumniNote: alumniNote,
              ),
            ),
          ),
        ),
      ),
    );
    return find.byType(TextField);
  }

  testWidgets('a past year is noted as alumni', (tester) async {
    final field = await pump(tester);
    expect(find.text(note), findsNothing);

    await tester.enterText(field, '2015');
    await tester.pump();
    expect(find.text(note), findsOneWidget);

    // This year's class hasn't passed out yet.
    for (final year in ['2026', '2029', '1999']) {
      await tester.enterText(field, year);
      await tester.pump();
      expect(find.text(note), findsNothing, reason: year);
    }
  });

  testWidgets('the mentor form leaves the note out', (tester) async {
    final field = await pump(tester, alumniNote: false);

    await tester.enterText(field, '2015');
    await tester.pump();
    expect(find.text(note), findsNothing);
  });
}
