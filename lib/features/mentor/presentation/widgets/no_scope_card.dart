import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// Shown when `mentor/overview/` lists nothing for a mentor: they are linked
/// to no interest group, campus or company. A platform-wide mentor starts
/// out like this. So does an IG Mentor whose groups an Admin changed under
/// Manage users; they are still approved, so they can't apply again.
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
            'You’re not linked to an interest group, campus or company',
            style: mu.text.title3,
          ),
          const SizedBox(height: MuSpacing.space1),
          Text(
            'You need one to create sessions here. Ask an admin to link you, '
            'or apply under Your applications if you haven’t yet.',
            style: mu.text.body.copyWith(color: mu.colors.ink2),
          ),
        ],
      ),
    );
  }
}
