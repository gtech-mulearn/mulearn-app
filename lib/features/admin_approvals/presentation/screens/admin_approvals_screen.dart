import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';

/// Admin workspace: Approvals. Role, mentor, task, organisation and IG requests.
///
/// Placeholder from the Admin workspace foundation; the tool itself replaces
/// this body.
class AdminApprovalsScreen extends StatelessWidget {
  const AdminApprovalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MuWorkspacePage(
      title: 'Approvals',
      body: SingleChildScrollView(
        padding: muListPadding,
        child: MuStateDisplay(
          variant: MuStateVariant.noResults,
          title: 'Coming soon',
          description: 'Role, mentor, task, organisation and IG requests.',
        ),
      ),
    );
  }
}
