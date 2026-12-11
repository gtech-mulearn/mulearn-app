import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';

/// Admin workspace: Karma vouchers. Give karma by hand.
///
/// Placeholder from the Admin workspace foundation; the tool itself replaces
/// this body.
class KarmaVouchersScreen extends StatelessWidget {
  const KarmaVouchersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MuWorkspacePage(
      title: 'Karma vouchers',
      body: SingleChildScrollView(
        padding: muListPadding,
        child: MuStateDisplay(
          variant: MuStateVariant.noResults,
          title: 'Coming soon',
          description: 'Give karma by hand.',
        ),
      ),
    );
  }
}
