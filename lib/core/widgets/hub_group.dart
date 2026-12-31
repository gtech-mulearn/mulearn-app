import 'dart:math';

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// One row of a [HubGroup]. `status` is a few words at its end
/// ("3 waiting"). An `urgent` row stands out: there is something to do.
typedef HubRow = ({
  IconData icon,
  MuFeedTone tone,
  String title,
  String? caption,
  String? status,
  bool urgent,
  VoidCallback onTap,
});

/// A part of a workspace's home: a heading over a card of [rows]. With no
/// rows it shows nothing, heading included, so nobody sees an empty part.
class HubGroup extends StatelessWidget {
  const HubGroup(this.title, {required this.rows, super.key});

  final String title;
  final List<HubRow> rows;

  /// The narrowest screen, in dp at normal text size, with room for a status
  /// beside the title. On a narrower one, or with larger text, the title
  /// would break inside a word. A long status needs more.
  static int _besideFrom(String? status) =>
      max(330, 226 + 8 * (status?.length ?? 0));

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty) return const SizedBox.shrink();
    final width =
        MediaQuery.sizeOf(context).width /
        MediaQuery.textScalerOf(context).scale(1);
    // Without room beside the title, a status joins the line below. The
    // icon's colour still marks an urgent row.
    bool beside(HubRow row) => width >= _besideFrom(row.status);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MuSectionEyebrow(title),
        MuFeedGroup(
          children: [
            for (final (i, row) in rows.indexed)
              MuFeedRow(
                leading: MuFeedIcon(
                  row.icon,
                  tone: row.urgent ? MuFeedTone.pending : row.tone,
                ),
                subject: row.title,
                time: beside(row) || row.status == null
                    ? row.caption
                    : [row.caption, row.status].nonNulls.join(' · '),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (row.status case final status? when beside(row)) ...[
                      if (row.urgent)
                        MuPill(
                          status,
                          tone: MuPillTone.warning,
                          icon: LucideIcons.bell,
                        )
                      else
                        Text(status, style: context.mu.text.caption),
                      const SizedBox(width: MuSpacing.space1),
                    ],
                    Icon(
                      LucideIcons.chevronRight,
                      size: MuSizes.iconSm + 2,
                      color: context.mu.colors.ink3,
                    ),
                  ],
                ),
                trailingLabel: beside(row) ? row.status : null,
                divider: i < rows.length - 1,
                onTap: row.onTap,
              ),
          ],
        ),
      ],
    );
  }
}
