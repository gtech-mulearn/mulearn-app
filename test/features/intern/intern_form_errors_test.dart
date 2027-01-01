import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/fake_http_adapter.dart';
import 'intern_test_support.dart';

/// A form of the intern workspace: its button, what to type before it can
/// find fault with every field, and what it then says about each of them.
typedef _Form = ({
  String button,
  Map<String, String> first,
  Map<String, String> errors,
});

const _forms = <String, _Form>{
  '/intern/timesheets/new': (
    button: 'Save timesheet',
    first: {},
    errors: {
      'Hours worked': 'Enter how many hours you worked.',
      'What you did': 'Write what you did, in at least 30 characters.',
    },
  ),
  '/intern/timesheets/sheet-dec-28/edit': (
    button: 'Save changes',
    first: {'Hours worked': '0', 'What you did': 'Too short'},
    errors: {
      'Hours worked': 'Enter more than 0 hours.',
      'What you did': 'Write at least 30 characters.',
      'Why you’re changing it': 'Say why you’re changing it.',
    },
  ),
  '/intern/tasks/task-notes/submit': (
    button: 'Submit task',
    first: {},
    errors: {
      'Link to your work': 'Enter the link to your work.',
      'Reason for the delay': 'Give a reason for the delay.',
    },
  ),
  '/intern/leave/new': (
    button: 'Request leave',
    first: {},
    errors: {'Reason': 'Say why you need it.'},
  ),
  '/intern/monthly-review/write': (
    button: 'Send review',
    first: {},
    errors: {
      'Your month in your own words':
          'Write about your month, here or in one of the three fields above.',
    },
  ),
};

/// What is wrong stands under its field until that changes. A field that
/// ends up as wrong as it was gets its error again: a form that still held
/// the old one would stay silent, and the button seem to do nothing.
void main() {
  Finder field(String label) => find.widgetWithText(MuTextField, label);

  String typed(WidgetTester tester, String label) => tester
      .widget<EditableText>(
        find.descendant(of: field(label), matching: find.byType(EditableText)),
      )
      .controller
      .text;

  for (final MapEntry(key: path, value: form) in _forms.entries) {
    testWidgets('$path says again what is still wrong', (tester) async {
      final adapter = internAdapter()
        ..routes['GET $internBase/timesheets/sheet-dec-28/'] = (_) =>
            FakeResponse(200, internFixture('intern_timesheet'));
      serveInternTask(adapter, 'task-notes');
      await pumpIntern(tester, adapter, path, size: const Size(360, 2000));
      for (final MapEntry(key: label, value: text) in form.first.entries) {
        await tester.enterText(field(label), text);
      }

      Future<void> send() async {
        await tester.tap(find.widgetWithText(MuButton, form.button));
        await settleIntern(tester);
      }

      await send();
      for (final MapEntry(key: label, value: error) in form.errors.entries) {
        expect(find.text(error), findsOneWidget, reason: label);
        final before = typed(tester, label);
        await tester.enterText(field(label), '$before…');
        await tester.enterText(field(label), before);
        await tester.pump();
        expect(find.text(error), findsNothing, reason: label);
      }

      await send();
      for (final MapEntry(key: label, value: error) in form.errors.entries) {
        expect(find.text(error), findsOneWidget, reason: label);
      }
      expect([
        for (final request in adapter.requests) request.method,
      ], everyElement('GET'));
    });
  }
}
