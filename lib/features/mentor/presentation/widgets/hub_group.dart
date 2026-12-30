import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// One row of a [HubGroup]. `status` is a few words at its end
/// ("3 waiting"). An `urgent` row stands out: it has something for the
/// mentor to do.
typedef HubRow = ({
  IconData icon,
  MuFeedTone tone,
  String title,
  String? caption,
  String? status,
  bool urgent,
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
    // Large text leaves a status no room beside the title, so it joins the
    // line below. The icon's colour still marks an urgent row.
    final beside = MediaQuery.textScalerOf(context).scale(1) <= 1.3;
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
                time: beside || row.status == null
                    ? row.caption
                    : [row.caption, row.status].nonNulls.join(' · '),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (row.status case final status? when beside) ...[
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
                trailingLabel: beside ? row.status : null,
                divider: i < rows.length - 1,
                onTap: row.onTap,
              ),
          ],
        ),
      ],
    );
  }
}
