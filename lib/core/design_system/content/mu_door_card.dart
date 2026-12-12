import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/input/mu_focus_ring.dart';
import 'package:mulearn_app/core/design_system/motion/mu_pressable.dart';
import 'package:mulearn_app/core/design_system/theme/mu_theme.dart';
import 'package:mulearn_app/core/design_system/theme/mu_tones.dart';
import 'package:mulearn_app/core/design_system/tokens/mu_tokens.g.dart';

/// A door to a place: a printed-colour icon well, the place and a one-line
/// summary, and a chevron, on a `surface` card. Home's doors into the role
/// workspaces, and the tools on the Admin workspace's home.
class MuDoorCard extends StatelessWidget {
  /// A door to [title]; [tone] colours its icon well.
  const MuDoorCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.tone = IgCategory.coder,
    super.key,
  });

  /// Glyph in the well.
  final IconData icon;

  /// Well colour.
  final IgCategory tone;

  /// The place ("Mentor workspace", "Members").
  final String title;

  /// One line on what is there.
  final String subtitle;

  /// Opens the place.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    return Semantics(
      button: true,
      label: '$title, $subtitle',
      excludeSemantics: true,
      // The pressable's own tap is excluded with the text, so the door
      // takes it here for screen readers.
      onTap: onTap,
      // Tab reaches the door and Enter or Space opens it. The ring hugs the
      // card, so a stack of doors keeps its gaps.
      child: MuFocusRing(
        onActivate: onTap,
        outside: true,
        radius: MuRadii.card,
        child: MuPressable(
          onTap: onTap,
          pressedScale: 0.98,
          child: Container(
            padding: const EdgeInsets.all(MuSpacing.space4),
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(MuRadii.card),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: MuTones.forIgCategory(c, tone),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: MuSizes.iconMd, color: c.inkPrint),
                ),
                const SizedBox(width: MuSpacing.space3),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: mu.text.title3),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: mu.text.caption,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Icon(
                  LucideIcons.chevronRight,
                  size: MuSizes.iconSm,
                  color: c.ink3,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
