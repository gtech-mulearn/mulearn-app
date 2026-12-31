import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/core/widgets/mu_plain_text.dart';

void main() {
  final opened = <Uri>[];
  setUp(opened.clear);

  Future<void> pump(WidgetTester tester, String text, {TextStyle? style}) =>
      tester.pumpWidget(
        ProviderScope(
          overrides: [
            openExternalProvider.overrideWithValue((uri) async {
              opened.add(uri);
              return true;
            }),
          ],
          child: MaterialApp(
            home: Scaffold(body: MuPlainText(text, style: style)),
          ),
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
    (
      'https://a.org/x; https://b.org/y: https://c.org/z…',
      ['https://a.org/x', 'https://b.org/y', 'https://c.org/z'],
    ),
    (
      "'https://a.org/x' ‘https://b.org/y’",
      ['https://a.org/x', 'https://b.org/y'],
    ),
    (
      '**https://a.org/x** _https://b.org/y_ ~https://c.org/z~',
      ['https://a.org/x', 'https://b.org/y', 'https://c.org/z'],
    ),
    // The ids of files and videos can end in one.
    (
      'https://a.org/x_ (https://b.org/y_).',
      ['https://a.org/x_', 'https://b.org/y_'],
    ),
    (
      '*see https://a.org/x* and ~https://b.org/y_~',
      ['https://a.org/x', 'https://b.org/y_'],
    ),
    // Italics can hold more than the link.
    ('_see https://a.org/x_', ['https://a.org/x']),
    ('_Read https://a.org/x._ Then', ['https://a.org/x']),
    (
      '_(https://a.org/x)_ _[here](https://b.org/y)_ _**https://c.org/z**_',
      ['https://a.org/x', 'https://b.org/y', 'https://c.org/z'],
    ),
    // Here they are over, or there are none.
    ('_See_ https://a.org/x_', ['https://a.org/x_']),
    ('_see\nhttps://a.org/x_', ['https://a.org/x_']),
    ('my_ _ é_ https://a.org/x_', ['https://a.org/x_']),
    ('snake_case https://a.org/x_', ['https://a.org/x_']),
    ('café_crème https://a.org/x_', ['https://a.org/x_']),
    ('a _ https://a.org/x_', ['https://a.org/x_']),
    (
      '`https://a.org/x`|https://b.org/y|',
      ['https://a.org/x', 'https://b.org/y'],
    ),
    ('https://a.org/snake_case*x', ['https://a.org/snake_case*x']),
    ('https://a.org/(x)[y])]', ['https://a.org/(x)[y]']),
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
    await pump(tester, 'Read https://example.org/brief');
    final line = tester.getRect(find.byType(MuPlainText));
    await tester.tapAt(line.centerLeft + const Offset(4, 0));
    expect(opened, isEmpty);
    await tester.tapAt(line.centerRight - const Offset(4, 0));
    expect(opened, [Uri.parse('https://example.org/brief')]);
  });

  testWidgets('a link looks like one, the rest like body text', (tester) async {
    await pump(tester, 'Read https://a.org');
    final mu = tester.element(find.byType(MuPlainText)).mu;
    InlineSpan text() => tester.widget<Text>(find.byType(Text)).textSpan!;
    final looks = <String?, TextStyle?>{};
    text().visitChildren((span) {
      if (span is TextSpan) looks[span.text] = span.style;
      return true;
    });
    expect(looks['https://a.org']?.decoration, TextDecoration.underline);
    expect(looks['https://a.org']?.color, mu.colors.cobaltText);
    expect(looks['Read '], isNull);
    expect(text().style?.color, mu.colors.ink2);

    const own = TextStyle(fontSize: 11, color: Color(0xFF123456));
    await pump(tester, 'Read this', style: own);
    expect(text().style, own);
  });

  testWidgets('lets go of the links it no longer shows', (tester) async {
    final kept = <Object>{};
    void note(ObjectEvent event) {
      if (event.object is! TapGestureRecognizer) return;
      if (event is ObjectCreated) kept.add(event.object);
      if (event is ObjectDisposed) kept.remove(event.object);
    }

    FlutterMemoryAllocations.instance.addListener(note);
    addTearDown(() => FlutterMemoryAllocations.instance.removeListener(note));
    await pump(tester, 'https://a.org https://b.org');
    expect(kept, hasLength(2));
    await pump(tester, 'https://c.org');
    expect(kept, hasLength(1));
    await tester.pumpWidget(const SizedBox());
    expect(kept, isEmpty);
  });

  testWidgets('a long run of brackets is read in one go', (tester) async {
    final time = Stopwatch()..start();
    await pump(tester, 'https://a.org/${')' * 60000}');
    expect(links(tester), ['https://a.org/']);
    expect(time.elapsed, lessThan(const Duration(seconds: 10)));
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
