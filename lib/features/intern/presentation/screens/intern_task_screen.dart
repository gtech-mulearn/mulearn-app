import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/utils/web_link.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/mu_plain_text.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_appraisal.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_tasks_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/why_read_only.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_item_page.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_task_labels.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/lead_remark_card.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/opens_forms.dart';

/// One task: where it is and what comes next, what it asks for, what was
/// handed in and what it brought. The intern marks it as in progress or on
/// hold, submits it, and changes the submission until the Lead verifies it.
class InternTaskScreen extends ConsumerStatefulWidget {
  const InternTaskScreen({required this.id, super.key});

  final String id;

  @override
  ConsumerState<InternTaskScreen> createState() => _InternTaskScreenState();
}

class _InternTaskScreenState extends ConsumerState<InternTaskScreen>
    with HidesOutdated<InternTaskScreen>, OpensForms<InternTaskScreen> {
  /// The status that is being saved. Its chip is selected already.
  InternTaskStatus? _saving;

  /// Completes when that is through, whether it worked or not.
  Future<void>? _saved;

  @override
  void initState() {
    super.initState();
    // A form that was opened by a link leads here once it has saved.
    hideIfReloaded(internTaskControllerProvider(widget.id));
  }

  /// Loads the task again. A status that is being saved goes first: the
  /// answer could still be without it.
  Future<void> _reload() async {
    await _saved;
    if (!mounted) return;
    final provider = internTaskControllerProvider(widget.id);
    ref.invalidate(provider);
    await ref.read(provider.future);
  }

  void _mark(InternTask task, InternTaskStatus status) {
    if (_saving != null || task.status == status) return;
    setState(() => _saving = status);
    _saved = _save(task, status);
  }

  Future<void> _save(InternTask task, InternTaskStatus status) async {
    try {
      await ref
          .read(internTaskControllerProvider(task.id).notifier)
          .setStatus(status);
    } on Object catch (e) {
      if (mounted) {
        MuToast.show(
          context,
          message: ApiException.messageFor(e),
          type: MuToastType.error,
        );
      }
    }
    if (mounted) setState(() => _saving = null);
  }

  /// Opens the form that hands the task in, or changes what was handed in.
  Future<void> _submit() async {
    final provider = internTaskControllerProvider(widget.id);
    // It may have changed since this page was loaded.
    ref.invalidate(provider);
    await openForm<void>(
      RoutePaths.internTaskSubmitPath(widget.id),
      changing: [provider],
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = internTaskControllerProvider(widget.id);
    final readOnly = ref.watch(whyReadOnlyProvider);
    return InternItemPage<InternTask>(
      title: 'Task',
      item: watchUpToDate(provider),
      reload: _reload,
      missingTitle: 'Task not found',
      missingText: 'It may have been deleted, or given to someone else.',
      orGoTo: RoutePaths.internTasks,
      bottom: (task) => switch (task) {
        _ when readOnly != null || task.isVerified => null,
        _ when task.isOpen => MuButton(
          label: 'Submit task',
          icon: LucideIcons.send,
          block: true,
          onPressed: _saving != null ? null : () => unawaited(_submit()),
        ),
        _ => MuButton(
          label: 'Edit submission',
          icon: LucideIcons.pencil,
          variant: MuButtonVariant.outline,
          block: true,
          onPressed: () => unawaited(_submit()),
        ),
      },
      builder: (task) => [
        _Heading(task),
        if (readOnly != null && !task.isVerified) ...[
          const SizedBox(height: MuSpacing.space3),
          Text(
            '$readOnly You can’t change this task now.',
            style: context.mu.text.body,
          ),
        ],
        // While it is the intern's move. Later it is one of the details.
        if (task.remark case final remark? when task.isOpen) ...[
          const SizedBox(height: MuSpacing.space4),
          LeadRemarkCard(remark),
        ],
        if (readOnly == null && task.isOpen) ...[
          const MuSectionEyebrow('Mark as'),
          Wrap(
            spacing: MuSpacing.space2,
            runSpacing: MuSpacing.space2,
            children: [
              for (final status in const [
                InternTaskStatus.inProgress,
                InternTaskStatus.onHold,
              ])
                MuFilterChip(
                  label: taskStatusLabel(status),
                  selected: (_saving ?? task.status) == status,
                  onTap: () => _mark(task, status),
                ),
            ],
          ),
        ],
        const MuSectionEyebrow('Description'),
        if (task.description case final description?)
          MuPlainText(description)
        else
          const MuEmptyLine('No description provided.'),
        if (task.acceptanceCriteria case final criteria?) ...[
          const MuSectionEyebrow('Done looks like'),
          MuPlainText(criteria),
        ],
        if (task.outputLink != null ||
            task.submittedAt != null ||
            (task.remark != null && !task.isOpen)) ...[
          const MuSectionEyebrow('Submission'),
          _Submission(task),
        ],
        if (task.appraisal case final appraisal?) ...[
          const MuSectionEyebrow('Appraisal'),
          _Appraisal(appraisal),
        ],
        const MuSectionEyebrow('Details'),
        _Details(task, today: ref.watch(indiaTodayProvider)),
      ],
    );
  }
}

/// The title, where the task is, its karma, and what comes next.
class _Heading extends StatelessWidget {
  const _Heading(this.task);

  final InternTask task;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final state = task.state;
    final look = taskStateLook(state);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (task.hashtag case final hashtag?) ...[
          Text(hashtag, style: mu.text.code.copyWith(color: mu.colors.ink2)),
          const SizedBox(height: MuSpacing.space1),
        ],
        Semantics(header: true, child: Text(task.title, style: mu.text.title2)),
        const SizedBox(height: MuSpacing.space3),
        Wrap(
          spacing: MuSpacing.space2,
          runSpacing: MuSpacing.space2,
          children: [
            if (state != null)
              MuPill(taskStateLabel(state), tone: look.pill, icon: look.icon),
            if (task.karmaAwarded > 0)
              MuPill(
                '+${countOf(task.karmaAwarded, 'karma', 'karma')}',
                tone: MuPillTone.volt,
              ),
          ],
        ),
        if (taskNextStep(task) case final next?) ...[
          const SizedBox(height: MuSpacing.space3),
          Text(next, style: mu.text.body.copyWith(color: mu.colors.ink2)),
        ],
      ],
    );
  }
}

/// The link that was handed in, when, and what came of the reason for a
/// delay.
class _Submission extends ConsumerWidget {
  const _Submission(this.task);

  final InternTask task;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final late = task.daysLate;
    // As the Lead's browser opens it, so a wrong link is noticed.
    final work = tryParseWholeWebLink(task.outputLink);
    final facts = [
      if (task.outputLink case final link? when work == null)
        MuFact('Link to your work', link),
      if (task.submittedAt case final submitted?)
        MuFact(
          'Submitted',
          [
            // Lateness goes by India's days.
            formatDate(indiaDay(submitted)),
            if (late > 0) '${countOf(late, 'day')} late',
          ].join(', '),
        ),
      if (task.lateReason case final reason?)
        MuFact('Reason for the delay', reason),
      // Whoever appraises the task can decide otherwise. What was taken off
      // stands with the appraisal then.
      if (task.lateReasonAccepted case final accepted?
          when late > 0 && task.appraisal == null)
        MuFact(
          'Decision',
          accepted
              ? 'Accepted, no karma taken off'
              : 'Not accepted, karma is reduced',
        ),
      if (task.remark case final remark? when !task.isOpen)
        MuFact('Note', remark),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (work != null)
          MuFeedGroup(
            children: [
              MuFeedRow(
                leading: const MuFeedIcon(
                  LucideIcons.link,
                  tone: MuFeedTone.event,
                ),
                subject: 'Link to your work',
                time: task.outputLink,
                trailing: Icon(
                  LucideIcons.arrowUpRight,
                  size: MuSizes.iconSm,
                  color: context.mu.colors.ink3,
                ),
                divider: false,
                onTap: () => unawaited(ref.read(openExternalProvider)(work)),
              ),
            ],
          ),
        if (work != null && facts.isNotEmpty)
          const SizedBox(height: MuSpacing.space3),
        if (facts.isNotEmpty)
          MuSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: facts,
            ),
          ),
      ],
    );
  }
}

/// How the karma came out.
class _Appraisal extends StatelessWidget {
  const _Appraisal(this.appraisal);

  final TaskAppraisal appraisal;

  @override
  Widget build(BuildContext context) {
    final (:daysLate, :lateCut) = (
      daysLate: appraisal.daysLate,
      lateCut: appraisal.lateCut,
    );
    return MuSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MuFact('Karma', formatCount(appraisal.karma)),
          if (appraisal.rating case final rating?)
            MuFact('Rating', taskRatingLabel(rating)),
          if (appraisal.complexity case final complexity?)
            MuFact('Complexity', taskComplexityLabel(complexity)),
          if (daysLate > 0)
            MuFact(
              'Late',
              '${countOf(daysLate, 'day')}, '
                  '${lateCut > 0 ? '$lateCut%' : 'nothing'} taken off',
            ),
          if (appraisal.adjustmentReason case final reason?)
            MuFact('Why it was changed', reason),
          if (appraisal.appraisedAt case final at?)
            MuFact('Appraised', formatDate(indiaDay(at))),
        ],
      ),
    );
  }
}

class _Details extends StatelessWidget {
  const _Details(this.task, {required this.today});

  final InternTask task;
  final DateTime today;

  @override
  Widget build(BuildContext context) => MuSurfaceCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (task.deadline case final deadline?)
          MuFact('Deadline', formatDayNear(deadline, today)),
        if (task.complexity case final complexity?)
          MuFact('Complexity', taskComplexityLabel(complexity)),
        if (task.category case final category?) MuFact('Category', category),
        if (task.team case final team?) MuFact('Team', team.name),
        if (task.createdByName case final name?) MuFact('Assigned by', name),
        if (task.createdAt case final created?)
          MuFact('Assigned', formatDate(indiaDay(created))),
      ],
    ),
  );
}
