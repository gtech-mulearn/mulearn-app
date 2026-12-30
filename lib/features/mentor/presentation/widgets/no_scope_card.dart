import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// Shown when `mentor/overview/` lists nothing for a mentor: they are linked
/// to no interest group, campus or company. A platform-wide mentor starts
/// out like this.
class NoScopeCard extends StatelessWidget {
  const NoScopeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    return MuSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'No interest group, campus or company yet',
            style: mu.text.title3,
          ),
          const SizedBox(height: MuSpacing.space1),
          Text(
            'You can create sessions once you’re linked to one. Apply under '
            'Your applications, or ask an admin.',
            style: mu.text.body.copyWith(color: mu.colors.ink2),
          ),
        ],
      ),
    );
  }
}
