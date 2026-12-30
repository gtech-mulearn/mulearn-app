import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/closes_when_done.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/level_label.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_markdown.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';
import 'package:mulearn_app/features/mentor/presentation/providers/mentor_tasks_providers.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/reviewer_note_card.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/task_request_labels.dart';

/// One task a mentor proposed: where its review is, what the reviewer said,
/// and its details. It can be edited until it is approved, and deleted while
/// it waits.
class MentorTaskScreen extends ConsumerStatefulWidget {
  const MentorTaskScreen({required this.id, super.key});

  final String id;

  @override
  ConsumerState<MentorTaskScreen> createState() => _MentorTaskScreenState();
}

class _MentorTaskScreenState extends ConsumerState<MentorTaskScreen>
    with ClosesWhenDone<MentorTaskScreen> {
  bool _deleting = false;

  /// The task as it was before it was sent again. It is not shown any more,
  /// not even while the task loads again or when that fails.
  MentorTask? _outdated;

  Future<void> _edit() async {
    final provider = mentorTaskProvider(widget.id);
    // It may have been reviewed since this page was loaded.
    ref.invalidate(provider);
    final sent =
        await context.push<bool>(RoutePaths.mentorTaskEditPath(widget.id)) ??
        false;
    if (!sent || !mounted) return;
    final now = ref.read(provider);
    // It has just begun to load again. Only if the form had to wait for a
    // page on top of it to close can the new task be here already.
    if (!now.isLoading && !now.hasError) return;
    setState(() => _outdated = now.value);
  }

  Future<void> _delete(MentorTask task) async {
    final sure = await showMuConfirm(
      context,
      title: 'Delete this task?',
      body:
          '“${task.title}” is removed for good. You may not be able to use '
          'its hashtag again.',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!sure || !mounted) return;
    setState(() => _deleting = true);
    try {
      final message = await ref
          .read(mentorTaskActionsProvider.notifier)
          .delete(task.id);
      if (!mounted) return;
      MuToast.show(context, message: message, type: MuToastType.success);
      _leave(deleted: true);
    } on Object catch (e) {
      if (!mounted) return;
      setState(() => _deleting = false);
      MuToast.show(
        context,
        message: ApiException.messageFor(e),
        type: MuToastType.error,
      );
    }
  }

  /// The list this was opened from is told whether the task was [deleted].
  void _leave({bool deleted = false}) =>
      closePage(orGoTo: RoutePaths.mentorTasks, result: deleted);

  @override
  Widget build(BuildContext context) {
    final provider = mentorTaskProvider(widget.id);
    final latest = ref.watch(provider);
    // Without what came before: the outdated task, or the error on a retry.
    final loaded = identical(latest.value, _outdated)
        ? latest.unwrapPrevious()
        : latest;
    // Also when it goes missing under a task that is already on screen.
    final gone = switch (loaded.error) {
      ApiException(kind: ApiErrorKind.notFound) => true,
      _ => false,
    };
    final task = gone ? null : loaded.value;
    final canEdit = task != null && task.status.canEdit;
    // A task that was sent back is the mentor's move: its edit button says
    // so. While it waits, editing and deleting are small actions on top.
    final canDelete = task != null && task.status.canDelete;
    return MuWorkspacePage(
      title: 'Task request',
      action: canDelete
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MuIconButton(
                  icon: LucideIcons.pencil,
                  tooltip: 'Edit task',
                  onPressed: _deleting ? null : () => unawaited(_edit()),
                ),
                const SizedBox(width: MuSpacing.space2),
                MuIconButton(
                  icon: LucideIcons.trash2,
                  tooltip: 'Delete task',
                  onPressed: _deleting ? null : () => unawaited(_delete(task)),
                ),
              ],
            )
          : null,
      bottom: canEdit && !canDelete
          ? MuButton(
              label: 'Edit and send again',
              icon: LucideIcons.pencil,
              block: true,
              onPressed: () => unawaited(_edit()),
            )
          : null,
      body: gone
          ? SingleChildScrollView(
              padding: muListPadding,
              child: MuStateDisplay(
                variant: MuStateVariant.notFound,
                title: 'Task not found',
                description: 'It may have been deleted.',
                action: MuButton(
                  label: 'Go back',
                  variant: MuButtonVariant.ghost,
                  onPressed: _leave,
                ),
              ),
            )
          : loaded.when(
              skipError: true,
              skipLoadingOnReload: true,
              loading: () =>
                  const Center(child: MuDotsLoader(label: 'Loading the task…')),
              error: (error, _) => ErrorRetryView(
                error: error,
                onRetry: () => ref.invalidate(provider),
              ),
              data: (task) => MuRefresh(
                onRefresh: () => ref.refresh(provider.future),
                child: _TaskDetails(task: task),
              ),
            ),
    );
  }
}

class _TaskDetails extends StatelessWidget {
  const _TaskDetails({required this.task});

  final MentorTask task;

  /// How often one learner can earn the task. The bot reads -1 as no limit.
  /// A mentor can't set another value below 1 here or on the dashboard, so
  /// those are left out.
  String? get _usage => switch (task.usageCount) {
    1 => 'Once per learner',
    -1 => 'No limit',
    final count when count > 1 =>
      'Up to ${formatCount(count)} times per learner',
    _ => null,
  };

  /// What the bot adds, and until when. It adds nothing without an end, or
  /// when the appraiser decides the karma.
  String? get _bonus {
    final (karma, until) = (task.bonusKarma ?? 0, task.bonusUntil);
    if (karma <= 0 || until == null || task.variableKarma) return null;
    return '+${formatCount(karma)} until ${formatDateTime(until.toLocal())}';
  }

  /// Whether learners can earn it, when its status suggests otherwise.
  String? get _availability {
    if (task.isSwitchedOff) {
      return 'It was switched off after it was approved. Learners can’t earn '
          'it now.';
    }
    return task.isSwitchedOn
        ? 'It was switched on without an approval. Learners can earn it now.'
        : null;
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final status = taskRequestLabel(task);
    final look = taskRequestLook(task);
    final karma = task.karma;
    return ListView(
      padding: muListPadding,
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        Text(task.hashtag, style: mu.text.code.copyWith(color: mu.colors.ink2)),
        const SizedBox(height: MuSpacing.space1),
        Semantics(header: true, child: Text(task.title, style: mu.text.title2)),
        const SizedBox(height: MuSpacing.space3),
        Wrap(
          spacing: MuSpacing.space2,
          runSpacing: MuSpacing.space2,
          children: [
            if (status.isNotEmpty)
              MuPill(status, tone: look.pill, icon: look.icon),
            if (karma != null)
              MuPill(countOf(karma, 'karma', 'karma'), tone: MuPillTone.volt),
            if (task.variableKarma) const MuPill('Variable karma'),
          ],
        ),
        if (_availability case final availability?) ...[
          const SizedBox(height: MuSpacing.space3),
          Text(
            availability,
            style: mu.text.body.copyWith(color: mu.colors.ink2),
          ),
        ],
        if (ReviewerNoteCard.headingFor(task) != null) ...[
          const SizedBox(height: MuSpacing.space4),
          ReviewerNoteCard(task: task),
        ],
        const MuSectionEyebrow('Description'),
        if (task.description case final description?)
          MuMarkdown(description)
        else
          const MuEmptyLine('No description yet.'),
        const MuSectionEyebrow('Details'),
        MuSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MuFact('Interest group', task.interestGroup ?? 'None'),
              MuFact('Type', task.type ?? 'None'),
              MuFact(
                'Level',
                task.level == null ? 'None' : levelLabel(task.level),
              ),
              MuFact(
                'Skills',
                task.skills.isEmpty
                    ? 'None'
                    : task.skills.map((skill) => skill.name).join(', '),
              ),
              if (_bonus case final bonus?) MuFact('Bonus karma', bonus),
              if (_usage case final usage?) MuFact('Can be earned', usage),
              if (task.createdAt case final created?)
                MuFact('Proposed', formatDate(created.toLocal())),
            ],
          ),
        ),
      ],
    );
  }
}
