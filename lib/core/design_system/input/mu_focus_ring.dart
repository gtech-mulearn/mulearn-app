import 'package:flutter/widgets.dart';
import 'package:mulearn_app/core/design_system/theme/mu_theme.dart';
import 'package:mulearn_app/core/design_system/tokens/mu_tokens.g.dart';

/// Keyboard and switch-access focus for a kit control that otherwise only
/// answers taps: Tab reaches it, Enter or Space runs [onActivate], and a
/// 2dp `focus-ring` outline, 2dp out from [child], shows while a keyboard
/// is on it (never on touch). Pointer taps stay with [child].
class MuFocusRing extends StatefulWidget {
  /// Focus for [child], activated by [onActivate].
  const MuFocusRing({
    required this.onActivate,
    required this.child,
    this.enabled = true,
    super.key,
  });

  /// What Enter or Space does.
  final VoidCallback? onActivate;

  /// Whether the control can take focus.
  final bool enabled;

  /// The control.
  final Widget child;

  @override
  State<MuFocusRing> createState() => _MuFocusRingState();
}

class _MuFocusRingState extends State<MuFocusRing> {
  bool _highlight = false;

  @override
  Widget build(BuildContext context) {
    return FocusableActionDetector(
      enabled: widget.enabled,
      onShowFocusHighlight: (v) => setState(() => _highlight = v),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) => widget.onActivate?.call(),
        ),
      },
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(MuRadii.round),
          border: _highlight
              ? Border.all(color: context.mu.colors.focusRing, width: 2)
              : null,
        ),
        child: Padding(padding: const EdgeInsets.all(2), child: widget.child),
      ),
    );
  }
}
