import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// "New to μLearn? Create an account" under sign-in, and "Already on
/// μLearn? Sign in" under sign-up: a question, then a ghost button that
/// switches between the two.
///
/// The button sits in the question's line on the text baseline, so the two
/// read as one sentence, and drops to its own centred line when they don't
/// fit (a narrow phone, large text). The button keeps its 48dp hit area,
/// focus ring and button semantics.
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
                child: MuButton(
                  label: action,
                  variant: MuButtonVariant.ghost,
                  size: MuButtonSize.small,
                  onPressed: onPressed,
                ),
              ),
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
      style: mu.text.body.copyWith(color: mu.colors.ink2),
    );
  }
}
