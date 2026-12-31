import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/mu_plain_text.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_prefill.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheet_prefill_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheets_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/why_read_only.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_item_page.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/lead_remark_card.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/named_tasks.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/opens_forms.dart';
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
    with
        HidesOutdated<InternTimesheetScreen>,
        OpensForms<InternTimesheetScreen> {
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
    await openForm<void>(
      RoutePaths.internTimesheetEditPath(widget.id),
      changing: [provider],
    );
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final provider = internTimesheetProvider(widget.id);
    final today = ref.watch(indiaTodayProvider);
    // Those of the last days can be changed even after the internship.
    final readOnly = switch (ref.watch(timesheetPrefillProvider).value) {
      TimesheetPrefill(takesChanges: false) => ref.watch(whyReadOnlyProvider),
      _ => null,
    };
    return InternItemPage<InternTimesheet>(
      title: 'Timesheet',
      item: watchUpToDate(provider),
      reload: () => ref.refresh(provider.future),
      missingTitle: 'Timesheet not found',
      missingText: 'It may belong to another account.',
      orGoTo: RoutePaths.internTimesheets,
      bottom: (sheet) => readOnly == null && sheet.isEditable(today)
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
          child: Text(formatFullDay(sheet.day), style: mu.text.title2),
        ),
        const SizedBox(height: MuSpacing.space1),
        Text(hoursLabel(sheet.hours), style: mu.text.bodyStrong),
        const SizedBox(height: MuSpacing.space1),
        Text(
          !sheet.isEditable(today)
              ? 'It can’t be changed any more.'
              : readOnly == null
              ? 'You can change it until the end of '
                    '${formatDay(sheet.editableUntil)}.'
              : '$readOnly You can’t change it now.',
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
          NamedTasks(sheet.tasks),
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
