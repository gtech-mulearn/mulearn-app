import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/features/auth/domain/password_rules.dart';
import 'package:mulearn_app/features/auth/presentation/providers/register_wizard_controller.dart';
import 'package:mulearn_app/features/auth/presentation/screens/register_basic_info_screen.dart';
import 'package:mulearn_app/features/auth/presentation/widgets/password_rule_list.dart';

/// Issue #194: a live checklist under the password, and Continue waits
/// until the password meets every rule.
void main() {
  setUpAll(() => FlavorConfig.initialize(Flavor.dev));

  Future<ProviderContainer> pumpScreen(
    WidgetTester tester, {
    bool google = false,
  }) async {
    tester.view.physicalSize = const Size(1080, 4000);
    addTearDown(tester.view.reset);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    if (google) {
      container
          .read(registerWizardControllerProvider.notifier)
          .setGoogleSignUp(
            tempToken: 't',
            email: 'ana@gmail.com',
            fullName: 'Ana Maria',
          );
    }
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const RegisterBasicInfoScreen()),
        GoRoute(
          path: RoutePaths.registerRoleSelection,
          builder: (_, _) => const Scaffold(body: Text('role step')),
        ),
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(
          theme: MuThemeData.light(),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return container;
  }

  Finder field(int i) => find.byType(EditableText).at(i);

  bool continueEnabled(WidgetTester tester) =>
      tester
          .widget<MuButton>(find.widgetWithText(MuButton, 'Continue'))
          .onPressed !=
      null;

  /// The rules the checklist marks as met, as a screen reader hears them.
  List<String> metRules(WidgetTester tester) => [
    for (final rule in tester.widgetList<Semantics>(
      find.descendant(
        of: find.byType(PasswordRuleList),
        matching: find.byType(Semantics),
      ),
    ))
      if (rule.properties.label case final label? when label.endsWith(', met'))
        label.substring(0, label.length - ', met'.length),
  ];

  /// The rules the checklist ticks, by their icon's shape.
  int ticked(WidgetTester tester) => find
      .descendant(
        of: find.byType(PasswordRuleList),
        matching: find.byIcon(LucideIcons.checkCircle2),
      )
      .evaluate()
      .length;

  Future<void> fill(WidgetTester tester, String password) async {
    await tester.enterText(field(0), 'Ana Maria');
    await tester.enterText(field(1), 'ana@college.edu');
    await tester.enterText(field(2), password);
    await tester.enterText(field(3), password);
    await tester.tap(find.byType(MuCheckbox));
    await tester.pumpAndSettle();
  }

  testWidgets('the checklist ticks rules off as the password is typed', (
    tester,
  ) async {
    await pumpScreen(tester);
    expect(find.byType(PasswordRuleList), findsOneWidget);
    expect(metRules(tester), isEmpty);

    await tester.enterText(field(2), 'abc');
    await tester.pump();
    expect(metRules(tester), ['A lowercase letter']);

    await tester.enterText(field(2), 'abcD1');
    await tester.pump();
    expect(metRules(tester), [
      'An uppercase letter',
      'A lowercase letter',
      'A number',
    ]);

    await tester.enterText(field(2), 'abcD1!xyz');
    await tester.pump();
    expect(metRules(tester), hasLength(5));
    expect(ticked(tester), 5);
  });

  testWidgets('past 100 characters, the checklist says so and waits', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpScreen(tester);
    tester.takeAnnouncements();
    // Every rule met, but emoji count twice towards the web's 100: 102.
    final long = 'Ab1!${'😀' * 49}';
    await fill(tester, long);

    expect(find.text(PasswordRule.tooLongLabel), findsOneWidget);
    expect(
      find.bySemanticsLabel('${PasswordRule.tooLongLabel}, still needed'),
      findsOneWidget,
    );
    expect(continueEnabled(tester), isFalse);
    expect(tester.takeAnnouncements(), isEmpty, reason: 'not every rule met');

    final short = 'Ab1!${'😀' * 48}';
    await tester.enterText(field(2), short);
    await tester.enterText(field(3), short);
    await tester.pumpAndSettle();
    expect(find.text(PasswordRule.tooLongLabel), findsNothing);
    expect(continueEnabled(tester), isTrue);
    semantics.dispose();
  });

  testWidgets('12345678 keeps Continue disabled', (tester) async {
    await pumpScreen(tester);
    await fill(tester, '12345678');

    expect(metRules(tester), ['At least 8 characters', 'A number']);
    expect(continueEnabled(tester), isFalse);
    await tester.tap(find.widgetWithText(MuButton, 'Continue'));
    await tester.pumpAndSettle();
    expect(find.text('role step'), findsNothing);
  });

  testWidgets('a password meeting every rule continues', (tester) async {
    final container = await pumpScreen(tester);
    await fill(tester, 'Str0ng!pw');

    expect(continueEnabled(tester), isTrue);
    await tester.tap(find.widgetWithText(MuButton, 'Continue'));
    await tester.pumpAndSettle();

    expect(find.text('role step'), findsOneWidget);
    expect(
      container.read(registerWizardControllerProvider).password,
      'Str0ng!pw',
    );
  });

  testWidgets('Continue goes back to waiting when a rule is broken again', (
    tester,
  ) async {
    await pumpScreen(tester);
    await fill(tester, 'Str0ng!pw');
    expect(continueEnabled(tester), isTrue);

    await tester.enterText(field(2), 'Strong!pw');
    await tester.pump();

    expect(continueEnabled(tester), isFalse);
  });

  testWidgets("the keyboard's Done with a weak password says why", (
    tester,
  ) async {
    await pumpScreen(tester);
    await fill(tester, '12345678');

    await tester.showKeyboard(field(3));
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(find.text('Meet every rule below.'), findsOneWidget);
    expect(find.text('role step'), findsNothing);
  });

  testWidgets('a screen reader hears each rule and whether it is met', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpScreen(tester);
    await tester.enterText(field(2), 'abcdefgh');
    await tester.pump();

    expect(find.bySemanticsLabel('At least 8 characters, met'), findsOneWidget);
    expect(
      find.bySemanticsLabel('An uppercase letter, still needed'),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel('A lowercase letter, met'), findsOneWidget);
    expect(
      find.bySemanticsLabel(
        'A symbol, like an exclamation mark or a hash, still needed',
      ),
      findsOneWidget,
    );
    semantics.dispose();
  });

  testWidgets('meeting the last rule is said aloud, once', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpScreen(tester);
    tester.takeAnnouncements();

    await tester.enterText(field(2), 'Str0ng!p');
    await tester.pump();
    await tester.enterText(field(2), 'Str0ng!pw');
    await tester.pump();
    await tester.enterText(field(2), 'Str0ng!pwd');
    await tester.pump();
    expect(tester.takeAnnouncements().map((a) => a.message), [
      'Every password rule met.',
    ]);

    await tester.enterText(field(2), 'Strong!pwd');
    await tester.pump();
    await tester.enterText(field(2), 'Str0ng!pwd');
    await tester.pump();
    expect(tester.takeAnnouncements(), hasLength(1), reason: 'met again');
    semantics.dispose();
  });

  group('on a small phone with the keyboard up', () {
    Future<void> smallPhone(WidgetTester tester) async {
      await pumpScreen(tester);
      tester.view
        ..physicalSize = const Size(1080, 1920)
        ..devicePixelRatio = 3;
      await tester.pumpAndSettle();
    }

    Future<void> keyboardUp(WidgetTester tester) async {
      tester.view.viewInsets = const FakeViewPadding(bottom: 900);
      addTearDown(tester.view.resetViewInsets);
      await tester.pumpAndSettle();
    }

    /// Whether the password field and every rule show above the keyboard
    /// (360×640 with a 300dp keyboard leaves room for little more).
    void expectRulesInView(WidgetTester tester) {
      final page = tester.getRect(find.byType(SingleChildScrollView));
      final rules = tester.getRect(find.text('A symbol, like ! or #'));
      final password = tester.getRect(field(2));
      expect(rules.bottom, lessThanOrEqualTo(page.bottom), reason: 'rules');
      expect(password.top, greaterThanOrEqualTo(page.top), reason: 'field');
    }

    testWidgets('Next onto the password brings its rules into view', (
      tester,
    ) async {
      await smallPhone(tester);
      await tester.showKeyboard(field(0));
      await keyboardUp(tester);

      await tester.testTextInput.receiveAction(TextInputAction.next);
      await tester.pumpAndSettle();
      await tester.testTextInput.receiveAction(TextInputAction.next);
      await tester.pumpAndSettle();

      expectRulesInView(tester);
    });

    testWidgets('the keyboard opening on the password keeps its rules', (
      tester,
    ) async {
      await smallPhone(tester);
      await tester.showKeyboard(field(2));
      await tester.pumpAndSettle();
      await keyboardUp(tester);

      expectRulesInView(tester);
    });
  });

  testWidgets('a Google sign-up has no password, so no checklist', (
    tester,
  ) async {
    await pumpScreen(tester, google: true);

    expect(find.byType(PasswordRuleList), findsNothing);
    expect(continueEnabled(tester), isTrue);
  });
}
