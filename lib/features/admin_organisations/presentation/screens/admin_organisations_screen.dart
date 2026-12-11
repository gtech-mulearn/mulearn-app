import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';

/// Admin workspace: Organisations. Colleges, companies and communities.
///
/// Placeholder from the Admin workspace foundation; the tool itself replaces
/// this body.
class AdminOrganisationsScreen extends StatelessWidget {
  const AdminOrganisationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MuWorkspacePage(
      title: 'Organisations',
      body: SingleChildScrollView(
        padding: muListPadding,
        child: MuStateDisplay(
          variant: MuStateVariant.noResults,
          title: 'Coming soon',
          description: 'Colleges, companies and communities.',
        ),
      ),
    );
  }
}
