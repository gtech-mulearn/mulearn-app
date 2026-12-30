import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// One row of a [HubGroup]. `status` is a pill or short text at its end
/// ("3 waiting"); `statusLabel` says the same to screen readers.
typedef HubRow = ({
  IconData icon,
  MuFeedTone tone,
  String title,
  String? caption,
  Widget? status,
  String? statusLabel,
  VoidCallback onTap,
});

/// A part of the mentor hub: a heading over a card of [rows]. With no rows
/// it shows nothing, heading included, so a mentor never sees an empty part.
class HubGroup extends StatelessWidget {
  const HubGroup(this.title, {required this.rows, super.key});

  final String title;
  final List<HubRow> rows;

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MuSectionEyebrow(title),
        MuFeedGroup(
          children: [
            for (final (i, row) in rows.indexed)
              MuFeedRow(
                leading: MuFeedIcon(row.icon, tone: row.tone),
                subject: row.title,
                time: row.caption,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (row.status case final status?) ...[
                      status,
                      const SizedBox(width: MuSpacing.space1),
                    ],
                    Icon(
                      LucideIcons.chevronRight,
                      size: MuSizes.iconSm + 2,
                      color: context.mu.colors.ink3,
                    ),
                  ],
                ),
                trailingLabel: row.statusLabel,
                divider: i < rows.length - 1,
                onTap: row.onTap,
              ),
          ],
        ),
      ],
    );
  }
}
