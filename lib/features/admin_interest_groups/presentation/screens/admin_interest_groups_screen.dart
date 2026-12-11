import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';

/// Admin workspace: Interest Groups. Edit, activate or deactivate Interest Groups.
///
/// Placeholder from the Admin workspace foundation; the tool itself replaces
/// this body.
class AdminInterestGroupsScreen extends StatelessWidget {
  const AdminInterestGroupsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MuWorkspacePage(
      title: 'Interest Groups',
      body: SingleChildScrollView(
        padding: muListPadding,
        child: MuStateDisplay(
          variant: MuStateVariant.noResults,
          title: 'Coming soon',
          description: 'Edit, activate or deactivate Interest Groups.',
        ),
      ),
    );
  }
}
