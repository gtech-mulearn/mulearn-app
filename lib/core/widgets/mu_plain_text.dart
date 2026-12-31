import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/core/utils/web_link.dart';

/// Text someone typed into a plain field: its line breaks are kept, nothing
/// in it is read as Markdown (`MuMarkdown` does that), and the web links in
/// it open in the browser.
class MuPlainText extends ConsumerStatefulWidget {
  const MuPlainText(this.text, {this.style, super.key});

  final String text;

  /// Body text in ink-2 when left out.
  final TextStyle? style;

  @override
  ConsumerState<MuPlainText> createState() => _MuPlainTextState();
}

class _MuPlainTextState extends ConsumerState<MuPlainText> {
  /// A bar or a backtick can't be in a link: it stands around one, in a
  /// table or as Markdown.
  static final _link = RegExp(r'https?://[^\s<>"|`]+', caseSensitive: false);

  /// The end of a line in which an underscore has begun italics, as Markdown
  /// has them, that go on.
  static final _inItalics = RegExp(
    r'(?<![\p{L}\p{N}_])_+(?!\s)[^_\n]*$',
    unicode: true,
  );

  /// The text in parts; a part with a link opens it.
  List<({String text, TapGestureRecognizer? open})> _parts = const [];

  @override
  void initState() {
    super.initState();
    _parts = _split(widget.text);
  }

  @override
  void didUpdateWidget(MuPlainText old) {
    super.didUpdateWidget(old);
    if (old.text == widget.text) return;
    _forgetLinks();
    _parts = _split(widget.text);
  }

  @override
  void dispose() {
    _forgetLinks();
    super.dispose();
  }

  void _forgetLinks() {
    for (final part in _parts) {
      part.open?.dispose();
    }
  }

  List<({String text, TapGestureRecognizer? open})> _split(String text) {
    final parts = <({String text, TapGestureRecognizer? open})>[];
    var from = 0;
    for (final match in _link.allMatches(text)) {
      final link = _withoutPunctuation(
        match[0]!,
        before: text.substring(0, match.start),
      );
      final uri = tryParseWebLink(link);
      if (uri == null) continue;
      if (match.start > from) {
        parts.add((text: text.substring(from, match.start), open: null));
      }
      parts.add((
        text: link,
        open: TapGestureRecognizer()
          ..onTap = () => unawaited(ref.read(openExternalProvider)(uri)),
      ));
      from = match.start + link.length;
    }
    if (from < text.length) {
      parts.add((text: text.substring(from), open: null));
    }
    return parts;
  }

  /// A full stop, a Markdown mark or a bracket right after a link belongs to
  /// the sentence, unless the bracket was opened inside the link. Ids can end
  /// in an underscore, so that one only does if it ends italics that began
  /// [before] the link.
  static String _withoutPunctuation(String link, {required String before}) {
    /// How many more brackets are closed than opened.
    int unopened(String open, String close) =>
        close.allMatches(link).length - open.allMatches(link).length;
    late final inItalics = _inItalics.hasMatch(before);
    var round = unopened('(', ')');
    var square = unopened('[', ']');
    var end = link.length;
    while (end > 0) {
      final belongs = switch (link[end - 1]) {
        ')' => round-- <= 0,
        ']' => square-- <= 0,
        '_' => !inItalics,
        final last => !".,;:!?'’”…*~".contains(last),
      };
      if (belongs) break;
      end--;
    }
    return link.substring(0, end);
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final style =
        widget.style ??
        mu.text.body.copyWith(color: mu.colors.ink2, height: 1.55);
    return Text.rich(
      TextSpan(
        style: style,
        children: [
          for (final part in _parts)
            TextSpan(
              text: part.text,
              recognizer: part.open,
              style: part.open == null
                  ? null
                  : TextStyle(
                      color: mu.colors.cobaltText,
                      decoration: TextDecoration.underline,
                    ),
            ),
        ],
      ),
    );
  }
}
