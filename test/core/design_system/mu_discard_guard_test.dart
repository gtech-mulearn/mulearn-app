import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

void main() {
  late TextEditingController name;

  setUp(() => name = TextEditingController(text: 'Asha'));
  tearDown(() => name.dispose());

  Widget form() => MuDiscardGuard(
    controllers: [name],
    child: Scaffold(
      appBar: AppBar(),
      body: TextField(controller: name),
    ),
  );

  Future<NavigatorState> pumpPage(WidgetTester tester) async {
    final key = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        theme: MuThemeData.light(),
        navigatorKey: key,
        home: const Scaffold(body: Text('Home')),
      ),
    );
    unawaited(
      key.currentState!.push(MaterialPageRoute<void>(builder: (_) => form())),
    );
    await tester.pumpAndSettle();
    return key.currentState!;
  }

  Future<void> swipeFromLeftEdge(WidgetTester tester) async {
    final gesture = await tester.startGesture(const Offset(5, 300));
    await gesture.moveBy(const Offset(20, 0));
    await tester.pump();
    await gesture.moveBy(const Offset(400, 0));
    await tester.pump();
    await gesture.up();
    await tester.pumpAndSettle();
  }

  testWidgets('without changes, back leaves at once', (tester) async {
    final nav = await pumpPage(tester);
    await nav.maybePop();
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Discard your changes?'), findsNothing);
  });

  testWidgets('with changes, back asks; Keep editing stays, Discard leaves', (
    tester,
  ) async {
    final nav = await pumpPage(tester);
    await tester.enterText(find.byType(TextField), 'Asha Test');
    await tester.pump();

    unawaited(nav.maybePop());
    await tester.pumpAndSettle();
    expect(find.text('Discard your changes?'), findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.text('Asha Test'), findsOneWidget);

    unawaited(nav.maybePop());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('while saving, back does nothing and the save closes the form', (
    tester,
  ) async {
    final key = GlobalKey<NavigatorState>();
    final saving = ValueNotifier(false);
    addTearDown(saving.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: MuThemeData.light(),
        navigatorKey: key,
        home: const Scaffold(body: Text('Home')),
      ),
    );
    unawaited(
      key.currentState!.push(
        MaterialPageRoute<void>(
          builder: (_) => ValueListenableBuilder(
            valueListenable: saving,
            builder: (_, busy, _) => MuDiscardGuard(
              controllers: [name],
              saving: busy,
              child: Scaffold(body: TextField(controller: name)),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Asha Test');
    saving.value = true;
    await tester.pump();

    unawaited(key.currentState!.maybePop());
    await tester.pumpAndSettle();
    expect(find.text('Discard your changes?'), findsNothing);
    expect(find.byType(TextField), findsOneWidget);

    key.currentState!.pop(); // the save landed
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('while saving, a drag down on the sheet does nothing, even '
      'with the text typed back to the start', (tester) async {
    final saving = ValueNotifier(false);
    addTearDown(saving.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: MuThemeData.light(),
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showMuSheet<void>(
                context,
                builder: (_) => ValueListenableBuilder(
                  valueListenable: saving,
                  builder: (_, busy, _) => MuDiscardGuard(
                    controllers: [name],
                    saving: busy,
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: TextField(controller: name),
                    ),
                  ),
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Asha Test');
    await tester.pumpAndSettle();
    saving.value = true; // Save tapped
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Asha'); // typed back
    await tester.pumpAndSettle();

    final top = tester.getRect(find.byType(MuDiscardGuard)).topCenter;
    await tester.flingFrom(
      top - const Offset(0, 12),
      const Offset(0, 400),
      1500,
    );
    await tester.pumpAndSettle();
    expect(find.text('Discard your changes?'), findsNothing);
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('a sheet that is not dismissible never asks on a drag', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MuThemeData.light(),
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showMuSheet<void>(
                context,
                dismissible: false,
                builder: (_) => MuDiscardGuard(
                  controllers: [name],
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: TextField(controller: name),
                  ),
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Asha Test');
    await tester.pumpAndSettle();

    await tester.fling(find.byType(TextField), const Offset(0, 400), 1500);
    await tester.pumpAndSettle();
    expect(find.text('Discard your changes?'), findsNothing);
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('while busy, back never asks: with changes it waits, '
      'without it leaves', (tester) async {
    final key = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        theme: MuThemeData.light(),
        navigatorKey: key,
        home: const Scaffold(body: Text('Home')),
      ),
    );
    unawaited(
      key.currentState!.push(
        MaterialPageRoute<void>(
          builder: (_) => MuDiscardGuard(
            controllers: [name],
            busy: true,
            child: Scaffold(body: TextField(controller: name)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Asha Test');
    await tester.pump();

    unawaited(key.currentState!.maybePop());
    await tester.pumpAndSettle();
    expect(find.text('Discard your changes?'), findsNothing);
    expect(find.byType(TextField), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Asha');
    await tester.pump();
    unawaited(key.currentState!.maybePop());
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('typing back to the start counts as no changes', (tester) async {
    final nav = await pumpPage(tester);
    await tester.enterText(find.byType(TextField), 'Asha Test');
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'Asha');
    await tester.pump();
    unawaited(nav.maybePop());
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('on iOS the edge swipe goes back, or asks once there are '
      'changes', (tester) async {
    await pumpPage(tester);
    await tester.enterText(find.byType(TextField), 'Asha Test');
    await tester.pump();
    await swipeFromLeftEdge(tester);
    expect(find.text('Discard your changes?'), findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.text('Asha Test'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Asha');
    await tester.pump();
    await swipeFromLeftEdge(tester);
    expect(find.text('Discard your changes?'), findsNothing);
    expect(find.text('Home'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('a sheet with changes asks before a drag down closes it', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MuThemeData.light(),
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showMuSheet<void>(
                context,
                builder: (_) => MuDiscardGuard(
                  controllers: [name],
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: TextField(controller: name),
                  ),
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Asha Test');
    await tester.pumpAndSettle();

    await tester.fling(find.byType(TextField), const Offset(0, 400), 1500);
    await tester.pumpAndSettle();
    expect(find.text('Discard your changes?'), findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.text('Asha Test'), findsOneWidget);

    // The grabber, above the guarded content, asks too.
    final top = tester.getRect(find.byType(MuDiscardGuard)).topCenter;
    await tester.flingFrom(
      top - const Offset(0, 12),
      const Offset(0, 400),
      1500,
    );
    await tester.pumpAndSettle();
    expect(find.text('Discard your changes?'), findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.text('Asha Test'), findsOneWidget);

    await tester.tapAt(const Offset(10, 10)); // behind the sheet
    await tester.pumpAndSettle();
    expect(find.text('Discard your changes?'), findsOneWidget);
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsNothing);
  });
}
