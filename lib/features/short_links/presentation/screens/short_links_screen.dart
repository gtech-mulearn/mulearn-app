import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';

/// Admin workspace: Short links. mulearn.org/r links and their clicks.
///
/// Placeholder from the Admin workspace foundation; the tool itself replaces
/// this body.
class ShortLinksScreen extends StatelessWidget {
  const ShortLinksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MuWorkspacePage(
      title: 'Short links',
      body: SingleChildScrollView(
        padding: muListPadding,
        child: MuStateDisplay(
          variant: MuStateVariant.noResults,
          title: 'Coming soon',
          description: 'mulearn.org/r links and their clicks.',
        ),
      ),
    );
  }
}
