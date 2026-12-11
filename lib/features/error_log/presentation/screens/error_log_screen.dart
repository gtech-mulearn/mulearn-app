import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';

/// Admin workspace: Error log. Recent backend errors.
///
/// Placeholder from the Admin workspace foundation; the tool itself replaces
/// this body.
class ErrorLogScreen extends StatelessWidget {
  const ErrorLogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MuWorkspacePage(
      title: 'Error log',
      body: SingleChildScrollView(
        padding: muListPadding,
        child: MuStateDisplay(
          variant: MuStateVariant.noResults,
          title: 'Coming soon',
          description: 'Recent backend errors.',
        ),
      ),
    );
  }
}
