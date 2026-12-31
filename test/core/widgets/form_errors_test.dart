import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/widgets/form_errors.dart';

class _Form extends StatefulWidget {
  const _Form();

  @override
  State<_Form> createState() => _FormState();
}

class _FormState extends State<_Form> with FormErrors<_Form> {
  /// A field that isn't always there.
  bool asksWhy = false;

  @override
  List<String> get fields => const ['first', 'last', 'why'];

  void ask(Map<String, String> errors) {
    setState(() => asksWhy = true);
    showErrors(errors);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SingleChildScrollView(
      child: Column(
        children: [
          MuTextField(
            key: fieldKey('first'),
            label: 'First',
            error: errorOf('first'),
            onChanged: (_) => clearError('first'),
          ),
          const SizedBox(height: 700),
          MuTextField(
            key: fieldKey('last'),
            label: 'Last',
            error: errorOf('last'),
            onChanged: (_) => clearError('last'),
          ),
          if (asksWhy)
            MuTextField(
              key: fieldKey('why'),
              label: 'Why',
              error: errorOf('why'),
            ),
          const SizedBox(height: 900),
        ],
      ),
    ),
  );
}

void main() {
  Future<_FormState> pump(WidgetTester tester) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(360, 640);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: _Form()));
    return tester.state(find.byType(_Form));
  }

  /// What only a toast that says something failed has.
  final errorToast = find.byIcon(LucideIcons.alertTriangle);

  /// Long enough for a toast to leave.
  Future<void> letToastLeave(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 7));
    await tester.pumpAndSettle();
  }

  testWidgets('puts each error under its field and shows the first', (
    tester,
  ) async {
    final form = await pump(tester);
    form.showErrors({'last': 'Too short.'});
    await tester.pumpAndSettle();
    // The field was below the edge of the screen.
    final field = tester.getRect(find.byKey(form.fieldKey('last')));
    expect(field.top, inInclusiveRange(0, 300));
    expect(find.text('Too short.'), findsOneWidget);

    form.showErrors({'last': 'Too short.', 'first': 'Missing.'});
    await tester.pumpAndSettle();
    expect(find.text('Missing.'), findsOneWidget);
    expect(
      tester.getRect(find.byKey(form.fieldKey('first'))).top,
      inInclusiveRange(0, 300),
    );
  });

  testWidgets('can show another part of the form than the first error', (
    tester,
  ) async {
    final form = await pump(tester);
    double topOf(String field) =>
        tester.getRect(find.byKey(form.fieldKey(field))).top;
    form.showErrors({'first': 'Missing.'}, inView: 'last');
    await tester.pumpAndSettle();
    expect(form.errors, {'first': 'Missing.'});
    expect(topOf('last'), inInclusiveRange(0, 300));

    form.showErrors(const {}, inView: 'first');
    await tester.pumpAndSettle();
    expect(topOf('first'), inInclusiveRange(0, 300));

    // That part can be gone by then.
    form.showErrors(const {}, inView: 'why');
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('new errors replace the ones before', (tester) async {
    final form = await pump(tester);
    form.showErrors({'first': 'Missing.'});
    await tester.pumpAndSettle();
    form.showErrors(const {});
    await tester.pumpAndSettle();
    expect(find.text('Missing.'), findsNothing);
    expect(form.errorOf('first'), isNull);
  });

  testWidgets('typing clears that field’s error only', (tester) async {
    final form = await pump(tester);
    form.showErrors({'first': 'Missing.', 'last': 'Too short.'});
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'a');
    await tester.pumpAndSettle();

    expect(find.text('Missing.'), findsNothing);
    expect(form.errorOf('first'), isNull);
    expect(form.errorOf('last'), 'Too short.');
  });

  testWidgets('a refusal about fields goes under them, without a toast', (
    tester,
  ) async {
    final form = await pump(tester);
    form.showFailure(
      const ApiException(
        message: 'Bad first.',
        fieldErrors: {
          'first': ['Bad first.', 'Also this.'],
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Bad first.'), findsOneWidget);
    expect(find.text('Also this.'), findsNothing);
    expect(errorToast, findsNothing);
  });

  testWidgets('a refusal about something else is a toast', (tester) async {
    final form = await pump(tester);
    form
      ..showErrors({'first': 'Missing.'})
      ..showFailure(const ApiException(message: 'You are on leave.'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('You are on leave.'), findsOneWidget);
    expect(errorToast, findsOneWidget);
    expect(find.text('Missing.'), findsNothing);
    await letToastLeave(tester);
  });

  testWidgets('one about a field and something else shows both', (
    tester,
  ) async {
    final form = await pump(tester);
    form.showFailure(
      const ApiException(
        message: 'Bad first.',
        fieldErrors: {
          'first': ['Bad first.'],
          'elsewhere': ['Something else.'],
        },
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Bad first.'), findsOneWidget);
    expect(find.text('Something else.'), findsOneWidget);
    await letToastLeave(tester);
  });

  testWidgets('a sentence besides them is a toast, too', (tester) async {
    final form = await pump(tester);
    form.showFailure(
      const ApiException(
        message: 'The task changed meanwhile.',
        fieldErrors: {
          'first': ['Bad first.'],
        },
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Bad first.'), findsOneWidget);
    expect(find.text('The task changed meanwhile.'), findsOneWidget);
    await letToastLeave(tester);
  });

  testWidgets('one that names its field isn’t said twice', (tester) async {
    final form = await pump(tester);
    form.showFailure(
      const ApiException(
        message: 'First: This field is required.',
        fieldErrors: {
          'first': ['This field is required.'],
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('This field is required.'), findsOneWidget);
    expect(errorToast, findsNothing);
  });

  testWidgets('one about a field that isn’t on screen is a toast', (
    tester,
  ) async {
    final form = await pump(tester);
    form.showFailure(
      const ApiException(
        message: 'Give a reason.',
        fieldErrors: {
          'why': ['Give a reason.'],
        },
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Give a reason.'), findsOneWidget);
    expect(errorToast, findsOneWidget);
    await letToastLeave(tester);
  });

  testWidgets('a field that appears with its error comes into view', (
    tester,
  ) async {
    final form = await pump(tester);
    form.ask({'why': 'Give a reason.'});
    await tester.pumpAndSettle();

    expect(find.text('Give a reason.'), findsOneWidget);
    expect(
      tester.getRect(find.byKey(form.fieldKey('why'))).top,
      inInclusiveRange(0, 300),
    );
  });

  testWidgets('without motion it is in view at once', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final form = await pump(tester);
    form.showErrors({'last': 'Too short.'});
    await tester.pump();
    await tester.pump();

    expect(
      tester.getRect(find.byKey(form.fieldKey('last'))).top,
      inInclusiveRange(0, 300),
    );
  });

  testWidgets('a form that closes at once stays quiet', (tester) async {
    final form = await pump(tester);
    form.showErrors({'why': 'Give a reason.'});
    await tester.pumpWidget(const SizedBox());
    expect(tester.takeException(), isNull);
  });

  testWidgets('a field without a message counts for nothing', (tester) async {
    final form = await pump(tester);
    form.showFailure(
      const ApiException(message: 'Not saved.', fieldErrors: {'first': []}),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(form.errorOf('first'), isNull);
    expect(find.text('Not saved.'), findsOneWidget);
    await letToastLeave(tester);
  });

  testWidgets('any other failure says something went wrong', (tester) async {
    final form = await pump(tester);
    form.showFailure(StateError('secret'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.textContaining('secret'), findsNothing);
    expect(
      find.text(ApiException.messageFor(StateError('secret'))),
      findsOneWidget,
    );
    await letToastLeave(tester);
  });
}
