import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// Asks why an achievement is being revoked. The backend takes revoking
/// without a reason; the app asks for one so the audit log says why.
class RevokeReasonSheet extends StatefulWidget {
  const RevokeReasonSheet({required this.achievementName, super.key});

  final String achievementName;

  /// Opens the sheet; resolves to the reason, or null when closed.
  static Future<String?> show(BuildContext context, String achievementName) =>
      showMuSheet<String>(
        context,
        builder: (_) => RevokeReasonSheet(achievementName: achievementName),
      );

  @override
  State<RevokeReasonSheet> createState() => _RevokeReasonSheetState();
}

class _RevokeReasonSheetState extends State<RevokeReasonSheet> {
  final _reason = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  void _next() {
    final reason = _reason.text.trim();
    if (reason.isEmpty) {
      setState(() => _error = 'Say why you are revoking it.');
      return;
    }
    Navigator.of(context).pop(reason);
  }

  @override
  Widget build(BuildContext context) {
    final content = MuFormSheet(
      title: 'Revoke ${widget.achievementName}',
      lead: 'The reason is kept in the achievement audit log.',
      action: MuButton(
        label: 'Revoke achievement',
        variant: MuButtonVariant.danger,
        block: true,
        onPressed: _next,
      ),
      children: [
        MuTextField(
          label: 'Reason',
          controller: _reason,
          error: _error,
          autofocus: true,
          minLines: 2,
          maxLines: 4,
          textCapitalization: TextCapitalization.sentences,
          onChanged: (_) {
            if (_error != null) setState(() => _error = null);
          },
        ),
      ],
    );
    return MuDiscardGuard(controllers: [_reason], child: content);
  }
}
