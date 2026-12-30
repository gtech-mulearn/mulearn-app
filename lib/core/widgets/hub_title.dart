import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// The heading of a workspace's home, which has no title in its top bar.
class HubTitle extends StatelessWidget {
  const HubTitle(this.title, {super.key});

  /// "Intern workspace".
  final String title;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: MuKeepWords(
      child: Text(title, style: context.mu.text.display.copyWith(fontSize: 32)),
    ),
  );
}
