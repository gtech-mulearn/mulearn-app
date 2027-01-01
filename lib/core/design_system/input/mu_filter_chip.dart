import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/input/mu_focus_ring.dart';
import 'package:mulearn_app/core/design_system/motion/mu_pressable.dart';
import 'package:mulearn_app/core/design_system/theme/mu_theme.dart';
import 'package:mulearn_app/core/design_system/tokens/mu_tokens.g.dart';

/// A 36dp filter pill: `surface` with a hairline ring; when selected,
/// `night` with a 1.5px `ink-2` outline. In dark mode `night` is only one
/// step above `surface`, so the outline is what shows the chip is on.
/// Rows of these scroll sideways, first chip "All". As a choice in a form,
/// see `MuChipField`.
class MuFilterChip extends StatelessWidget {
  /// A chip reading [label].
  const MuFilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    super.key,
  });

  /// Short label.
  final String label;

  /// Whether this filter is on.
  final bool selected;

  /// Toggles or selects. Null switches the chip off, while a form is being
  /// saved for example.
  final VoidCallback? onTap;

  /// Optional leading 16dp icon.
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final fg = selected ? c.onNight : c.ink;
    return Semantics(
      container: true,
      button: true,
      enabled: onTap != null,
      selected: selected,
      label: label,
      // excludeSemantics drops MuPressable's tap, so a screen reader
      // toggles through this one.
      onTap: onTap,
      excludeSemantics: true,
      child: MuPressable(
        onTap: onTap,
        pressedScale: 0.95,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: MuSizes.touchMin),
          child: Center(
            widthFactor: 1,
            // Tab reaches the chip and Enter or Space toggles it; the ring
            // hugs the pill, so rows and wraps of chips keep their size.
            child: MuFocusRing(
              onActivate: onTap,
              enabled: onTap != null,
              outside: true,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: selected ? c.night : c.surface,
                  borderRadius: BorderRadius.circular(MuRadii.round),
                  border: selected
                      ? Border.all(color: c.ink2, width: 1.5)
                      : Border.all(color: c.line),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icon != null) ...[
                      Icon(icon, size: MuSizes.iconSm, color: fg),
                      const SizedBox(width: 6),
                    ],
                    // Cut only where it is wider than the screen, in big text.
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: mu.text.label.copyWith(color: fg),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
