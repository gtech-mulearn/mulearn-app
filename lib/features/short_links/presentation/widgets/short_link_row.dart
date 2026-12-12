import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link.dart';
import 'package:mulearn_app/features/short_links/presentation/widgets/copy_short_link.dart';

/// A short link in the list: its title and `mulearn.org/r/<code>`, opening
/// the link's page, with Copy beside it (what people come for).
class ShortLinkRow extends StatelessWidget {
  const ShortLinkRow({
    required this.link,
    required this.onOpen,
    this.divider = true,
    super.key,
  });

  final ShortLink link;
  final VoidCallback onOpen;

  /// A hairline under the row (off for the last one).
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final c = context.mu.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: divider ? Border(bottom: BorderSide(color: c.line)) : null,
      ),
      child: Row(
        children: [
          Expanded(
            child: MuFeedRow(
              leading: const MuFeedIcon(
                LucideIcons.link,
                tone: MuFeedTone.event,
              ),
              subject: link.title.isEmpty ? 'Untitled link' : link.title,
              time: link.label,
              divider: false,
              onTap: onOpen,
            ),
          ),
          const SizedBox(width: MuSpacing.space2),
          MuIconButton(
            icon: LucideIcons.copy,
            tooltip: 'Copy ${link.label}',
            variant: MuIconButtonVariant.sunk,
            onPressed: () => unawaited(copyShortLink(context, link.code)),
          ),
        ],
      ),
    );
  }
}
