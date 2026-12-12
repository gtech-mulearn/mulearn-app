import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// The row at the end of a paged list: the design system's dots while the
/// next page loads, or a retry after it failed (the items already shown
/// stay in place).
class MuLoadMoreFooter extends StatelessWidget {
  const MuLoadMoreFooter({
    required this.isLoading,
    required this.error,
    required this.onRetry,
    super.key,
  });

  final bool isLoading;
  final Object? error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (error != null && !isLoading) {
      final mu = context.mu;
      // Laid out like the select field's retry: the note, then an
      // outlined small button.
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: MuSpacing.space4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Couldn't load more.",
              textAlign: TextAlign.center,
              style: mu.text.body.copyWith(color: mu.colors.ink3),
            ),
            const SizedBox(height: MuSpacing.space3),
            MuButton(
              label: 'Try again',
              variant: MuButtonVariant.outline,
              size: MuButtonSize.small,
              icon: LucideIcons.refreshCw,
              onPressed: onRetry,
            ),
          ],
        ),
      );
    }
    return const Padding(
      padding: EdgeInsets.all(MuSpacing.space4),
      child: Center(child: MuDotsLoader()),
    );
  }
}
