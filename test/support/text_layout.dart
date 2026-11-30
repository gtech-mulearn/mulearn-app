import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

/// Every laid-out text that was broken inside a word or a number ("4,23" /
/// "9,367"), as "what | rest".
List<String> brokenWords(WidgetTester tester) {
  final found = <String>[];
  for (final p in _paragraphs(tester)) {
    final text = p.text.toPlainText();
    final painter =
        TextPainter(
          text: p.text,
          textAlign: p.textAlign,
          textDirection: p.textDirection,
          textScaler: p.textScaler,
          maxLines: p.maxLines,
          strutStyle: p.strutStyle,
          textWidthBasis: p.textWidthBasis,
          locale: p.locale,
        )..layout(
          minWidth: p.constraints.minWidth,
          maxWidth: p.softWrap ? p.constraints.maxWidth : double.infinity,
        );
    var offset = 0;
    while (offset < text.length) {
      final line = painter.getLineBoundary(TextPosition(offset: offset));
      if (line.end <= offset) {
        offset++;
        continue;
      }
      if (_insideWord(text, line.end)) {
        found.add(
          '${text.substring(offset, line.end)} | ${text.substring(line.end)}',
        );
        break;
      }
      offset = line.end;
    }
    painter.dispose();
  }
  return found;
}

/// Every text that ran past its line limit, so part of it can't be read.
List<String> cutTexts(WidgetTester tester) => [
  for (final p in _paragraphs(tester))
    if (p.maxLines != null && p.didExceedMaxLines) p.text.toPlainText(),
];

Iterable<RenderParagraph> _paragraphs(WidgetTester tester) =>
    tester.allRenderObjects.whereType<RenderParagraph>().where((p) {
      if (!p.attached || !p.hasSize) return false;
      final text = p.text.toPlainText();
      // Icon glyphs are single private-use characters.
      return text.trim().isNotEmpty &&
          !(text.runes.length == 1 && text.runes.first >= 0xE000);
    });

bool _insideWord(String text, int at) {
  if (at <= 0 || at >= text.length) return false;
  final before = text[at - 1];
  final after = text[at];
  final space = RegExp(r'\s');
  if (space.hasMatch(before) || space.hasMatch(after)) return false;
  const breakable = '-–—/·.@_:()￼';
  return !breakable.contains(before) && !breakable.contains(after);
}
