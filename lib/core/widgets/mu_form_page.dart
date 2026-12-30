import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// A form that fills a page: its [fields] below each other, and the button
/// that sends them pinned under those, where the keyboard doesn't hide it.
///
/// Going back asks first when something was changed (`MuDiscardGuard`). All
/// fields are built at once, so `FormErrors` can scroll to each of them.
class MuFormPage extends StatelessWidget {
  const MuFormPage({
    required this.title,
    required this.fields,
    required this.submitLabel,
    required this.onSubmit,
    required this.sending,
    this.controllers = const [],
    this.dirty = false,
    super.key,
  });

  /// The top bar's title.
  final String title;
  final List<Widget> fields;
  final String submitLabel;

  /// Null while there is nothing that can be sent.
  final VoidCallback? onSubmit;

  /// While true the button waits, and so does going back.
  final bool sending;

  /// The text fields' controllers.
  final List<TextEditingController> controllers;

  /// Something other than text was changed.
  final bool dirty;

  @override
  Widget build(BuildContext context) => MuDiscardGuard(
    controllers: controllers,
    dirty: dirty,
    saving: sending,
    child: MuWorkspacePage(
      title: title,
      bottom: MuButton(
        label: submitLabel,
        loadingLabel: 'Saving…',
        block: true,
        loading: sending,
        onPressed: sending ? null : onSubmit,
      ),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: muListPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, field) in fields.indexed) ...[
              if (i > 0) const SizedBox(height: MuSpacing.space4),
              field,
            ],
          ],
        ),
      ),
    ),
  );
}
