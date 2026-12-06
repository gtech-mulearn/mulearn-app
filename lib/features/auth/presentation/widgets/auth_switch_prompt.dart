import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// "New to μLearn? Create an account" under sign-in, and "Already on
/// μLearn? Sign in" under sign-up: a question, then a ghost button that
/// switches between the two.
///
/// The button sits in the question's line on the text baseline, so the two
/// read as one sentence, and drops to its own centred line when they don't
/// fit (a narrow phone, large text). The button keeps its 48dp hit area at
/// every text size, its focus ring and its button semantics.
class AuthSwitchPrompt extends StatelessWidget {
  const AuthSwitchPrompt({
    required this.question,
    required this.action,
    required this.onPressed,
    super.key,
  });

  /// "New to μLearn?".
  final String question;

  /// The button's label ("Create an account").
  final String action;

  /// Null disables the button.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final style = mu.text.body.copyWith(color: mu.colors.ink2);
    // An inline widget is drawn scaled by the text scale, so below 1x the
    // 48dp hit area would shrink with it; ask for that much more height so
    // it still comes out at 48dp on screen.
    final fontSize = style.fontSize ?? 14;
    final scale = MediaQuery.textScalerOf(context).scale(fontSize) / fontSize;
    final minHeight = scale < 1 && scale > 0 ? MuSizes.touchMin / scale : 0.0;
    return Text.rich(
      TextSpan(
        children: [
          // No space: the ghost button's own padding is the gap.
          TextSpan(text: question),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            // An inline widget is already scaled with the text around it,
            // so the button must not scale its own label a second time.
            child: MediaQuery.withNoTextScaling(
              // Its own node, so screen readers don't fold the question into
              // the button.
              child: Semantics(
                container: true,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: minHeight),
                  child: MuButton(
                    label: action,
                    variant: MuButtonVariant.ghost,
                    size: MuButtonSize.small,
                    onPressed: onPressed,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
      style: style,
    );
  }
}
