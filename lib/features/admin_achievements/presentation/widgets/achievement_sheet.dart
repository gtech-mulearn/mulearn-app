import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/admin_achievements/domain/entities/admin_achievement.dart';

/// One achievement in the catalogue: its type, whether it carries a
/// verifiable credential, what it's for and its tags. "Award to a member"
/// closes the sheet with `true`.
class AchievementSheet extends StatelessWidget {
  const AchievementSheet({required this.achievement, super.key});

  final AdminAchievement achievement;

  /// Opens the sheet; resolves to `true` when the person chose to award it.
  static Future<bool?> show(BuildContext context, AdminAchievement a) =>
      showMuSheet<bool>(
        context,
        builder: (_) => AchievementSheet(achievement: a),
      );

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final a = achievement;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        MuSpacing.space5,
        0,
        MuSpacing.space5,
        MuSpacing.space6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(header: true, child: Text(a.name, style: mu.text.title2)),
          if (a.type.isNotEmpty || a.hasVc) ...[
            const SizedBox(height: MuSpacing.space3),
            Wrap(
              spacing: MuSpacing.space2,
              runSpacing: MuSpacing.space2,
              children: [
                if (a.type.isNotEmpty) MuPill(a.type),
                if (a.hasVc)
                  const MuPill(
                    'Verifiable credential',
                    tone: MuPillTone.cobalt,
                    icon: LucideIcons.badgeCheck,
                  ),
              ],
            ),
          ],
          if (a.description.isNotEmpty) ...[
            const SizedBox(height: MuSpacing.space4),
            Text(
              a.description,
              style: mu.text.body.copyWith(color: mu.colors.ink2),
            ),
          ],
          if (a.tags.isNotEmpty) ...[
            const SizedBox(height: MuSpacing.space4),
            Text('Tags', style: mu.text.label),
            const SizedBox(height: MuSpacing.space2),
            Wrap(
              spacing: MuSpacing.space2,
              runSpacing: MuSpacing.space2,
              children: [for (final tag in a.tags) MuPill(tag)],
            ),
          ],
          const SizedBox(height: MuSpacing.space5),
          MuButton(
            label: 'Award to a member',
            icon: LucideIcons.award,
            block: true,
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
  }
}
