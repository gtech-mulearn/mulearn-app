import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/core/widgets/mu_plain_text.dart';

void main() {
  final opened = <Uri>[];
  setUp(opened.clear);

  Future<void> pump(WidgetTester tester, String text) => tester.pumpWidget(
    ProviderScope(
      overrides: [
        openExternalProvider.overrideWithValue((uri) async {
          opened.add(uri);
          return true;
        }),
      ],
      child: MaterialApp(home: Scaffold(body: MuPlainText(text))),
    ),
  );

  /// The parts that open something, as they read.
  List<String> links(WidgetTester tester) {
    final found = <String>[];
    tester
        .widget<RichText>(
          find.descendant(
            of: find.byType(MuPlainText),
            matching: find.byType(RichText),
          ),
        )
        .text
        .visitChildren((span) {
          if (span is TextSpan && span.recognizer != null) {
            found.add(span.text!);
          }
          return true;
        });
    return found;
  }

  testWidgets('keeps the line breaks and reads nothing as Markdown', (
    tester,
  ) async {
    const text = 'First.\n\n- *one*\n- # two';
    await pump(tester, text);
    expect(find.text(text), findsOneWidget);
    expect(links(tester), isEmpty);
  });

  for (final (text, expected) in [
    (
      'See https://example.org/a?b=c#d for more',
      ['https://example.org/a?b=c#d'],
    ),
    ('https://a.org and\nhttp://b.org/x', ['https://a.org', 'http://b.org/x']),
    ('Read https://a.org/x. Then', ['https://a.org/x']),
    ('Is it https://a.org/x?!', ['https://a.org/x']),
    ('(at https://a.org/x)', ['https://a.org/x']),
    ('https://a.org/Foo_(bar)', ['https://a.org/Foo_(bar)']),
    ('(https://a.org/Foo_(bar)).', ['https://a.org/Foo_(bar)']),
    (
      '[https://a.org/x], “https://b.org”',
      ['https://a.org/x', 'https://b.org'],
    ),
    ('HTTPS://A.org/x', ['HTTPS://A.org/x']),
    ('<https://a.org/x>', ['https://a.org/x']),
    ('javascript:alert(1) file:///etc/x tel:123', <String>[]),
    ('https:// is no link, nor is https://.', <String>[]),
    ('', <String>[]),
  ]) {
    testWidgets('links in “${text.replaceAll('\n', '/')}”', (tester) async {
      await pump(tester, text);
      expect(find.text(text), findsOneWidget, reason: 'nothing is lost');
      expect(links(tester), expected);
    });
  }

  testWidgets('a link opens in the browser, the rest does nothing', (
    tester,
  ) async {
    await pump(tester, 'https://example.org/brief');
    await tester.tap(find.byType(MuPlainText));
    expect(opened, [Uri.parse('https://example.org/brief')]);
  });

  testWidgets('another text has its own links', (tester) async {
    await pump(tester, 'https://a.org');
    await pump(tester, 'Now https://b.org');
    expect(links(tester), ['https://b.org']);

    tester.widget<RichText>(find.byType(RichText)).text.visitChildren((part) {
      if (part case TextSpan(recognizer: final TapGestureRecognizer tap)) {
        tap.onTap!();
      }
      return true;
    });
    expect(opened, [Uri.parse('https://b.org')]);
  });
}
