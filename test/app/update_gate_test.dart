import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/app/widgets/update_gate.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../core/app_update/app_update_test_support.dart';
import '../support/fake_http_adapter.dart';
import '../support/fake_secure_storage.dart';

/// A screen that counts taps, to show the app keeps its state.
class _Counter extends StatefulWidget {
  const _Counter();

  @override
  State<_Counter> createState() => _CounterState();
}

class _CounterState extends State<_Counter> {
  int taps = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: TextButton(
        onPressed: () => setState(() => taps++),
        child: Text('taps $taps'),
      ),
    ),
  );
}

void main() {
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> pump(WidgetTester tester, Map<String, String> ios) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: updateOverrides(
          adapter: FakeHttpAdapter({versionPath: (_) => versions(ios: ios)}),
          play: FakePlay(),
          storage: FakeSecureStorage(),
          opened: [],
          platform: 'ios',
        ),
        child: MaterialApp(
          theme: MuThemeData.light(),
          builder: (_, child) => UpdateGate(child: child!),
          home: const _Counter(),
        ),
      ),
    );
    await settle(tester);
  }

  testWidgets('below the minimum the app is replaced by the update screen', (
    tester,
  ) async {
    await pump(tester, {
      'min_version': '2.0.0',
      'store_url': 'https://apps.apple.com/app/id1',
    });

    expect(find.text('Update μLearn to continue'), findsOneWidget);
    expect(find.text('taps 0'), findsNothing);
  });

  testWidgets('a newer version shows a bar; dismissing it keeps the screen', (
    tester,
  ) async {
    await pump(tester, {
      'latest_version': '1.4.0',
      'store_url': 'https://apps.apple.com/app/id1',
    });
    await tester.tap(find.text('taps 0'));
    await tester.pump();

    expect(find.text('A new version of μLearn is out.'), findsOneWidget);
    expect(find.widgetWithText(MuButton, 'Update'), findsOneWidget);

    await tester.tap(find.byIcon(LucideIcons.x));
    await settle(tester);
    expect(find.text('A new version of μLearn is out.'), findsNothing);
    // Same screen, same state: the app wasn't rebuilt from scratch.
    expect(find.text('taps 1'), findsOneWidget);
  });

  testWidgets('up to date: no bar', (tester) async {
    await pump(tester, {'latest_version': '1.3.0'});
    expect(find.text('A new version of μLearn is out.'), findsNothing);
    expect(find.text('taps 0'), findsOneWidget);
  });
}
