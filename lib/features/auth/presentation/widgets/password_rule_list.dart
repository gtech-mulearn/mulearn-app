import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/auth/domain/password_rules.dart';

/// The rules a new password needs, ticked off as [password] meets them.
/// Each says whether it's met in words and in its icon's shape, never by
/// colour alone, and a screen reader reads it as "met" or "still needed".
/// Past [PasswordRule.maxLength], a last row says so.
class PasswordRuleList extends StatelessWidget {
  const PasswordRuleList({required this.password, super.key});

  final String password;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final rule in PasswordRule.values)
          _RuleRow(
            label: rule.label,
            spoken: rule.spoken,
            met: rule.isMetBy(password),
            metColor: c.success,
            pendingColor: c.ink3,
            style: mu.text.caption.copyWith(color: c.ink2),
          ),
        if (PasswordRule.tooLong(password))
          _RuleRow(
            label: PasswordRule.tooLongLabel,
            spoken: PasswordRule.tooLongLabel,
            met: false,
            metColor: c.success,
            pendingColor: c.ink3,
            style: mu.text.caption.copyWith(color: c.ink2),
          ),
      ],
    );
  }
}

class _RuleRow extends StatelessWidget {
  const _RuleRow({
    required this.label,
    required this.spoken,
    required this.met,
    required this.metColor,
    required this.pendingColor,
    required this.style,
  });

  final String label;
  final String spoken;
  final bool met;
  final Color metColor;
  final Color pendingColor;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    label: '$spoken, ${met ? 'met' : 'still needed'}',
    excludeSemantics: true,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: MuSpacing.space1),
      child: Row(
        children: [
          Icon(
            met ? LucideIcons.checkCircle2 : LucideIcons.circle,
            size: MuSizes.iconSm,
            color: met ? metColor : pendingColor,
          ),
          const SizedBox(width: MuSpacing.space2),
          Expanded(child: Text(label, style: style)),
        ],
      ),
    ),
  );
}
