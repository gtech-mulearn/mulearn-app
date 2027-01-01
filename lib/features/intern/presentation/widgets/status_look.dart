import 'package:flutter/widgets.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// The icon of a status, and its colour in a row and in a pill.
typedef StatusLook = ({IconData icon, MuFeedTone tone, MuPillTone pill});

/// Someone else decides next.
const StatusLook waitingLook = (
  icon: LucideIcons.clock,
  tone: MuFeedTone.pending,
  pill: MuPillTone.warning,
);

/// It was approved.
const StatusLook approvedLook = (
  icon: LucideIcons.checkCircle2,
  tone: MuFeedTone.done,
  pill: MuPillTone.success,
);

/// It was refused.
const StatusLook refusedLook = (
  icon: LucideIcons.xCircle,
  tone: MuFeedTone.problem,
  pill: MuPillTone.danger,
);
