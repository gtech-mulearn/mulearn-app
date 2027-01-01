import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_status.dart';

/// An intern's status as a pill, in the dashboard's words.
class InternStatusPill extends StatelessWidget {
  const InternStatusPill(this.status, {super.key});

  final InternStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, tone, icon) = switch (status) {
      InternStatus.active => ('Active', MuPillTone.success, LucideIcons.check),
      InternStatus.atRisk => (
        'At risk',
        MuPillTone.warning,
        LucideIcons.alertTriangle,
      ),
      InternStatus.onLeave => (
        'On leave',
        MuPillTone.cobalt,
        LucideIcons.palmtree,
      ),
      InternStatus.inactive => (
        'Inactive',
        MuPillTone.neutral,
        LucideIcons.minus,
      ),
    };
    return Semantics(
      container: true,
      label: 'Status: $label',
      excludeSemantics: true,
      child: MuPill(label, tone: tone, icon: icon),
    );
  }
}
