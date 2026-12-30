import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/mu_plain_text.dart';

/// What the Lead wrote about a task, where the intern acts on it.
class LeadRemarkCard extends StatelessWidget {
  const LeadRemarkCard(this.remark, {super.key});

  final String remark;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    return MuSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Your Lead wrote', style: mu.text.label),
          const SizedBox(height: 2),
          MuPlainText(remark, style: mu.text.body),
        ],
      ),
    );
  }
}
