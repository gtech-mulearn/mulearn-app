import 'package:flutter/widgets.dart';
import 'package:mulearn_app/core/design_system/theme/mu_theme.dart';
import 'package:mulearn_app/core/design_system/tokens/mu_tokens.g.dart';

/// Keyboard and switch-access focus for a kit control that otherwise only
/// answers taps: Tab reaches it, Enter or Space runs [onActivate], and a
/// 2dp `focus-ring` outline around [child] shows while a keyboard is on it
/// (never on touch). Only the control the keyboard is on shows a ring: a
/// card whose button has focus leaves the ring to the button. Pointer taps
/// stay with [child].
class MuFocusRing extends StatefulWidget {
  /// Focus for [child], activated by [onActivate].
  const MuFocusRing({
    required this.onActivate,
    required this.child,
    this.enabled = true,
    this.outside = false,
    this.inside = false,
    this.radius = MuRadii.round,
    this.borderRadius,
    super.key,
  }) : assert(
         !(outside && inside),
         'a focus ring goes outside its control or inside it, not both',
       );

  /// What Enter or Space does.
  final VoidCallback? onActivate;

  /// Whether the control can take focus.
  final bool enabled;

  /// Paints the ring just outside [child] and leaves the layout alone, for
  /// controls that sit in rows and wraps (chips, switch rows). Otherwise the
  /// ring is the control's own edge, with [child] 2dp inside it.
  final bool outside;

  /// Paints the ring over [child]'s own edge, just inside it, and leaves the
  /// layout alone: for cells that fill a clipped strip or a ruled grid,
  /// where a ring outside would be cut off or cross a neighbour.
  final bool inside;

  /// The ring's corner radius; fully round by default.
  final double radius;

  /// Corners that differ (a card with one sharp corner); wins over [radius].
  final BorderRadiusGeometry? borderRadius;

  /// The control.
  final Widget child;

  @override
  State<MuFocusRing> createState() => _MuFocusRingState();
}

class _MuFocusRingState extends State<MuFocusRing> {
  final FocusNode _node = FocusNode(debugLabel: 'MuFocusRing');

  /// A keyboard is on this control or on one inside it.
  bool _highlight = false;

  @override
  void initState() {
    super.initState();
    // Focus moving between this control and one inside it stays within, so
    // the highlight callback is quiet: rebuild to move the ring.
    _node.addListener(_onFocusMoved);
  }

  void _onFocusMoved() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _node
      ..removeListener(_onFocusMoved)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.mu.colors.focusRing;
    final ringed = _highlight && _node.hasPrimaryFocus;
    final radius = (widget.borderRadius ?? BorderRadius.circular(widget.radius))
        .resolve(Directionality.maybeOf(context));
    return FocusableActionDetector(
      focusNode: _node,
      enabled: widget.enabled,
      onShowFocusHighlight: (v) => setState(() => _highlight = v),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) => widget.onActivate?.call(),
        ),
      },
      child: widget.outside || widget.inside
          ? CustomPaint(
              foregroundPainter: ringed
                  ? _Ring(
                      color: color,
                      radius: radius,
                      outset: widget.outside ? 1 : -1,
                    )
                  : null,
              child: widget.child,
            )
          : DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                borderRadius: radius,
                border: ringed ? Border.all(color: color, width: 2) : null,
              ),
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: widget.child,
              ),
            ),
    );
  }
}

/// A 2dp ring along the child's outline, centred [outset] beyond its box:
/// 1 hugs the outside, -1 lies just inside the edge.
class _Ring extends CustomPainter {
  const _Ring({
    required this.color,
    required this.radius,
    required this.outset,
  });

  final Color color;
  final BorderRadius radius;
  final double outset;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      radius.toRRect(Offset.zero & size).inflate(outset),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_Ring old) =>
      old.color != color || old.radius != radius || old.outset != outset;
}
