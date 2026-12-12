import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/admin_achievements/domain/entities/issued_achievement.dart';

/// One issued achievement: who holds it, since when and who gave it.
/// "Revoke achievement" closes the sheet with `true`.
class IssuedAchievementSheet extends StatelessWidget {
  const IssuedAchievementSheet({required this.entry, super.key});

  final IssuedAchievement entry;

  /// Opens the sheet; resolves to `true` when the person chose to revoke.
  static Future<bool?> show(BuildContext context, IssuedAchievement entry) =>
      showMuSheet<bool>(
        context,
        builder: (_) => IssuedAchievementSheet(entry: entry),
      );

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final e = entry;
    final at = e.issuedAt?.toLocal();
    final facts = <(String, String)>[
      ('Member', e.memberName),
      ('muid', e.muid),
      if (at != null)
        ('Since', '${formatDay(at)} ${at.year} · ${formatTime(at)}'),
      if (e.issuedBy case final by?) ('By', by),
    ];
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
          Semantics(
            header: true,
            child: Text(e.achievementName, style: mu.text.title2),
          ),
          const SizedBox(height: MuSpacing.space3),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: e.issued
                ? const MuPill(
                    'Issued',
                    tone: MuPillTone.success,
                    icon: LucideIcons.checkCircle2,
                  )
                : const MuPill(
                    'Not issued yet',
                    tone: MuPillTone.warning,
                    icon: LucideIcons.hourglass,
                  ),
          ),
          const SizedBox(height: MuSpacing.space4),
          MuSurfaceCard(
            padding: const EdgeInsets.symmetric(horizontal: MuSpacing.space4),
            child: Column(
              children: [
                for (final (i, (label, value)) in facts.indexed)
                  _Fact(label, value, last: i == facts.length - 1),
              ],
            ),
          ),
          const SizedBox(height: MuSpacing.space5),
          MuButton(
            label: 'Revoke achievement',
            icon: LucideIcons.undo2,
            variant: MuButtonVariant.danger,
            block: true,
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
  }
}

/// One "label  value" line of the details card.
class _Fact extends StatelessWidget {
  const _Fact(this.label, this.value, {required this.last});

  final String label;
  final String value;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    // Read as one line: "Member, Learner 1".
    return MergeSemantics(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: MuSpacing.space3),
        decoration: BoxDecoration(
          border: last ? null : Border(bottom: BorderSide(color: c.line)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 72,
              child: Text(label, style: mu.text.label.copyWith(color: c.ink3)),
            ),
            Expanded(
              child: Text(
                value.isEmpty ? '—' : value,
                style: mu.text.body.copyWith(color: c.ink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
