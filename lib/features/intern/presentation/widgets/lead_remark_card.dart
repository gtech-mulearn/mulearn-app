import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/mu_plain_text.dart';

/// What the Lead, or an admin, wrote about something the intern did, where
/// the intern sees it first.
class LeadRemarkCard extends StatelessWidget {
  const LeadRemarkCard(this.remark, {this.by, super.key});

  final String remark;

  /// Who wrote it, where the backend says so.
  final String? by;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    return MuSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(by == null ? 'Note' : '$by wrote', style: mu.text.label),
          const SizedBox(height: 2),
          MuPlainText(remark, style: mu.text.body),
        ],
      ),
    );
  }
}
