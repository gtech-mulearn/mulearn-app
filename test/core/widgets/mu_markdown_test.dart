import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/core/widgets/mu_markdown.dart';

/// Descriptions come from the dashboard: their links open in the browser,
/// and nothing else (an app handoff, a file) is handed to the device.
void main() {
  Future<List<Uri>> tapLink(WidgetTester tester, String href) async {
    final opened = <Uri>[];
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          openExternalProvider.overrideWithValue((uri) async {
            opened.add(uri);
            return true;
          }),
        ],
        child: MaterialApp(
          theme: MuThemeData.light(),
          home: Scaffold(body: MuMarkdown('Post it [here]($href).')),
        ),
      ),
    );
    await tester.tapOnText(find.textRange.ofSubstring('here'));
    await tester.pump();
    return opened;
  }

  testWidgets('a web link opens', (tester) async {
    expect(await tapLink(tester, 'https://mulearn.org/tasks'), [
      Uri.parse('https://mulearn.org/tasks'),
    ]);
  });

  for (final href in [
    'intent://scan/#Intent;scheme=zxing;end',
    'file:///etc/hosts',
    'tel:123',
    'javascript:alert(1)',
  ]) {
    testWidgets('$href does not open', (tester) async {
      expect(await tapLink(tester, href), isEmpty);
    });
  }
}
