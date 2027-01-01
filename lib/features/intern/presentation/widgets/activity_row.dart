import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/first_line.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_activity.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_task_labels.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/review_labels.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/timesheet_labels.dart';

/// Something the intern did: what it was, its day, and where it is now. The
/// icon says the kind, as in the workspace's menu.
class ActivityRow extends StatelessWidget {
  const ActivityRow(
    this.activity, {
    required this.today,
    required this.divider,
    required this.onTap,
    super.key,
  });

  final InternActivity activity;
  final DateTime today;
  final bool divider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    String time(String? standing) => [
      if (activity.day case final day?) formatDayNear(day, today),
      ?standing,
    ].join(' · ');

    switch (activity) {
      case LoggedTimesheet(:final sheet):
        return MuFeedRow(
          leading: const MuFeedIcon(
            LucideIcons.clipboardCheck,
            tone: MuFeedTone.event,
          ),
          subject: 'Timesheet',
          body: firstLine(sheet.description),
          time: time(hoursLabel(sheet.hours)),
          divider: divider,
          onTap: onTap,
        );
      case SentReview(:final review):
        final status = review.status;
        return MuFeedRow(
          leading: MuFeedIcon(
            LucideIcons.lineChart,
            tone: reviewStatusLook(status).tone,
          ),
          subject: 'Review of ${formatMonth(review.month)}',
          time: time(status == null ? null : reviewStatusLabel(status)),
          divider: divider,
          onTap: onTap,
        );
      case SubmittedTask(:final task):
        final state = task.state;
        final karma = task.karmaAwarded;
        return MuFeedRow(
          leading: MuFeedIcon(
            LucideIcons.listChecks,
            tone: taskStateLook(state).tone,
          ),
          // Its title doesn't say what it is.
          leadingLabel: 'Task',
          subject: task.title,
          time: time(state == null ? null : taskStateLabel(state)),
          trailing: karma > 0 ? MuFeedAmount('+${formatCount(karma)}') : null,
          trailingLabel: karma > 0 ? countOf(karma, 'karma', 'karma') : null,
          divider: divider,
          onTap: onTap,
        );
    }
  }
}
