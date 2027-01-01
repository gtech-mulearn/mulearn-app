import 'package:flutter/widgets.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_status.dart';

/// Opens the form for a monthly review: a first one, or with a [status] the
/// one that was sent.
class ReviewButton extends StatelessWidget {
  const ReviewButton(this.status, {required this.onPressed, super.key});

  /// Null while nothing was sent.
  final ReviewStatus? status;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => MuButton(
    label: switch (status) {
      ReviewStatus.pending => 'Change your review',
      ReviewStatus.rejected => 'Change and send again',
      ReviewStatus.approved || null => 'Write your review',
    },
    icon: LucideIcons.pencil,
    // One that waits for the Lead doesn't need anything.
    variant: status == ReviewStatus.pending
        ? MuButtonVariant.outline
        : MuButtonVariant.cobalt,
    block: true,
    onPressed: onPressed,
  );
}
