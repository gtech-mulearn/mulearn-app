import 'package:flutter/widgets.dart';
import 'package:mulearn_app/core/design_system/theme/mu_theme.dart';
import 'package:mulearn_app/core/design_system/tokens/mu_tokens.g.dart';

/// Keyboard and switch-access focus for a kit control that otherwise only
/// answers taps: Tab reaches it, Enter or Space runs [onActivate], and a
/// 2dp `focus-ring` outline around [child] shows while a keyboard is on it
/// (never on touch). Pointer taps stay with [child].
class MuFocusRing extends StatefulWidget {
  /// Focus for [child], activated by [onActivate].
  const MuFocusRing({
    required this.onActivate,
    required this.child,
    this.enabled = true,
    this.outside = false,
    this.radius = MuRadii.round,
    super.key,
  });

  /// What Enter or Space does.
  final VoidCallback? onActivate;

  /// Whether the control can take focus.
  final bool enabled;

  /// Paints the ring just outside [child] and leaves the layout alone, for
  /// controls that sit in rows and wraps (chips, switch rows). Otherwise the
  /// ring is the control's own edge, with [child] 2dp inside it.
  final bool outside;

  /// The ring's corner radius; fully round by default.
  final double radius;

  /// The control.
  final Widget child;

  @override
  State<MuFocusRing> createState() => _MuFocusRingState();
}

class _MuFocusRingState extends State<MuFocusRing> {
  bool _highlight = false;

  @override
  Widget build(BuildContext context) {
    final color = context.mu.colors.focusRing;
    return FocusableActionDetector(
      enabled: widget.enabled,
      onShowFocusHighlight: (v) => setState(() => _highlight = v),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) => widget.onActivate?.call(),
        ),
      },
      child: widget.outside
          ? CustomPaint(
              foregroundPainter: _highlight
                  ? _OutsideRing(color: color, radius: widget.radius)
                  : null,
              child: widget.child,
            )
          : DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(widget.radius),
                border: _highlight ? Border.all(color: color, width: 2) : null,
              ),
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: widget.child,
              ),
            ),
    );
  }
}

/// A 2dp ring hugging the outside of the child's box.
class _OutsideRing extends CustomPainter {
  const _OutsideRing({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        (Offset.zero & size).inflate(1),
        Radius.circular(radius + 1),
      ),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_OutsideRing old) =>
      old.color != color || old.radius != radius;
}
