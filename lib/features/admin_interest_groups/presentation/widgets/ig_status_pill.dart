import 'package:flutter/widgets.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/entities/admin_interest_group.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/ig_labels.dart';

/// An Interest Group's status as a pill, always with a word.
class IgStatusPill extends StatelessWidget {
  const IgStatusPill(this.status, {super.key});

  final IgStatus status;

  @override
  Widget build(BuildContext context) {
    final label = igStatusLabel(status);
    return switch (status) {
      IgStatus.active => MuPill(
        label,
        tone: MuPillTone.success,
        icon: LucideIcons.checkCircle2,
      ),
      IgStatus.inactive => MuPill(
        label,
        tone: MuPillTone.warning,
        icon: LucideIcons.pauseCircle,
      ),
      IgStatus.requested => MuPill(
        label,
        tone: MuPillTone.warning,
        icon: LucideIcons.clock,
      ),
      IgStatus.rejected => MuPill(
        label,
        tone: MuPillTone.danger,
        icon: LucideIcons.xCircle,
      ),
      IgStatus.cancelled => MuPill(label),
    };
  }
}
