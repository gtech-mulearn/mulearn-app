import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/core/widgets/mu_markdown.dart';

/// Text someone typed into a plain field: its line breaks are kept, nothing
/// in it is read as Markdown ([MuMarkdown] does that), and the web links in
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
  static final _link = RegExp(r'https?://[^\s<>"]+', caseSensitive: false);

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
      final link = _withoutPunctuation(match[0]!);
      final uri = Uri.tryParse(link);
      if (uri == null || !isWebLink(uri)) continue;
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

  /// A full stop or a bracket right after a link belongs to the sentence,
  /// unless the bracket was opened inside the link.
  static String _withoutPunctuation(String link) {
    var end = link.length;
    while (end > 0) {
      final last = link[end - 1];
      final opening = switch (last) {
        ')' => '(',
        ']' => '[',
        _ => null,
      };
      final kept = link.substring(0, end);
      final belongs = opening == null
          ? !".,;:!?'’”…".contains(last)
          : opening.allMatches(kept).length >= last.allMatches(kept).length;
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
