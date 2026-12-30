import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/mu_plain_text.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheets_providers.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_item_page.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_task_labels.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/lead_remark_card.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/timesheet_labels.dart';

/// One day's timesheet, with what the Lead wrote about it. Until the end of
/// the second day after it, the intern can still change it.
class InternTimesheetScreen extends ConsumerStatefulWidget {
  const InternTimesheetScreen({required this.id, super.key});

  final String id;

  @override
  ConsumerState<InternTimesheetScreen> createState() =>
      _InternTimesheetScreenState();
}

class _InternTimesheetScreenState extends ConsumerState<InternTimesheetScreen>
    with HidesOutdated<InternTimesheetScreen> {
  @override
  void initState() {
    super.initState();
    // A form that was opened by a link leads here once it has saved.
    hideIfReloaded(internTimesheetProvider(widget.id));
  }

  Future<void> _edit() async {
    final provider = internTimesheetProvider(widget.id);
    // It may have changed since this page was loaded.
    ref.invalidate(provider);
    final changed =
        await context.push<bool>(
          RoutePaths.internTimesheetEditPath(widget.id),
        ) ??
        false;
    if (changed && mounted) hideOutdated(provider);
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final provider = internTimesheetProvider(widget.id);
    final today = ref.watch(indiaTodayProvider);
    return InternItemPage<InternTimesheet>(
      title: 'Timesheet',
      item: watchUpToDate(provider),
      reload: () => ref.refresh(provider.future),
      missingTitle: 'Timesheet not found',
      missingText: 'It may belong to another account.',
      orGoTo: RoutePaths.internTimesheets,
      bottom: (sheet) => sheet.isEditable(today)
          ? MuButton(
              label: 'Edit',
              icon: LucideIcons.pencil,
              variant: MuButtonVariant.outline,
              block: true,
              onPressed: () => unawaited(_edit()),
            )
          : null,
      builder: (sheet) => [
        Semantics(
          header: true,
          child: Text(
            '${formatDay(sheet.day)} ${sheet.day.year}',
            style: mu.text.title2,
          ),
        ),
        const SizedBox(height: MuSpacing.space1),
        Text(hoursLabel(sheet.hours), style: mu.text.bodyStrong),
        const SizedBox(height: MuSpacing.space1),
        Text(
          sheet.isEditable(today)
              ? 'You can change it until the end of '
                    '${formatDay(sheet.editableUntil)}.'
              : 'It can’t be changed any more.',
          style: mu.text.caption,
        ),
        if (sheet.reviewNote case final note?) ...[
          const SizedBox(height: MuSpacing.space4),
          LeadRemarkCard(note, by: sheet.reviewedByName),
        ],
        const MuSectionEyebrow('What you did'),
        MuPlainText(sheet.description),
        if (sheet.tasks.isNotEmpty) ...[
          const MuSectionEyebrow('Tasks'),
          _Tasks(sheet),
        ],
        if (sheet.blockers case final blockers?) ...[
          const MuSectionEyebrow('What held you up'),
          MuPlainText(blockers),
        ],
        if (sheet.endOfDayNote case final note?) ...[
          const MuSectionEyebrow('End of day note'),
          MuPlainText(note),
        ],
        if (_details(sheet) case final details when details.isNotEmpty) ...[
          const MuSectionEyebrow('Details'),
          MuSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: details,
            ),
          ),
        ],
      ],
    );
  }

  List<Widget> _details(InternTimesheet sheet) => [
    if (sheet.team case final team?)
      MuFact(sheet.isCurrentTeam ? 'Team' : 'Previous team', team.name),
    if (sheet.createdAt case final created?)
      MuFact('Logged', formatDate(indiaDay(created))),
    if (sheet.editReason case final reason?)
      MuFact('Why it was changed', reason),
  ];
}

/// The tasks as they were that day. Each opens the task as it is now.
class _Tasks extends StatelessWidget {
  const _Tasks(this.sheet);

  final InternTimesheet sheet;

  @override
  Widget build(BuildContext context) => MuFeedGroup(
    children: [
      for (final (i, task) in sheet.tasks.indexed)
        MuFeedRow(
          leading: MuFeedIcon(switch (task.status) {
            InternTaskStatus.inProgress => LucideIcons.playCircle,
            InternTaskStatus.onHold => LucideIcons.pauseCircle,
            InternTaskStatus.waitingForReview ||
            InternTaskStatus.completed => LucideIcons.checkCircle2,
            _ => LucideIcons.circle,
          }),
          subject: task.title,
          body: task.remark,
          time: task.status == null ? null : taskStatusLabel(task.status!),
          divider: i < sheet.tasks.length - 1,
          onTap: () =>
              unawaited(context.push(RoutePaths.internTaskPath(task.id))),
        ),
    ],
  );
}
