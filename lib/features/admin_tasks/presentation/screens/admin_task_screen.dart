import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_markdown.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/task_choices.dart';
import 'package:mulearn_app/features/admin_tasks/presentation/providers/admin_tasks_providers.dart';
import 'package:mulearn_app/features/admin_tasks/presentation/widgets/task_edit_sheet.dart';

/// One task: its details, an edit sheet, and activate or deactivate.
class AdminTaskScreen extends ConsumerWidget {
  const AdminTaskScreen({required this.id, super.key});

  final String id;

  static const _title = 'Task';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taskAsync = ref.watch(adminTaskProvider(id));
    final choicesAsync = ref.watch(adminTaskChoicesProvider);
    final task = taskAsync.value;
    final choices = choicesAsync.value;
    if (task != null && choices != null) {
      return _TaskPage(task: task, choices: choices);
    }
    final error = taskAsync.error ?? choicesAsync.error;
    if (error == null) {
      return const MuWorkspacePage(
        title: _title,
        body: Center(child: MuDotsLoader(label: 'Loading…')),
      );
    }
    final notFound =
        error is ApiException && error.kind == ApiErrorKind.notFound;
    return MuWorkspacePage(
      title: _title,
      body: notFound
          ? const SingleChildScrollView(
              padding: muListPadding,
              child: MuStateDisplay(
                variant: MuStateVariant.notFound,
                title: 'Task not found',
                description: 'It may have been deleted.',
              ),
            )
          : ErrorRetryView(
              error: error,
              onRetry: () {
                if (taskAsync.hasError) ref.invalidate(adminTaskProvider(id));
                if (choicesAsync.hasError) {
                  ref.invalidate(adminTaskChoicesProvider);
                }
              },
            ),
    );
  }
}

class _TaskPage extends ConsumerStatefulWidget {
  const _TaskPage({required this.task, required this.choices});

  final AdminTask task;
  final TaskChoices choices;

  @override
  ConsumerState<_TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends ConsumerState<_TaskPage> {
  bool _busy = false;

  AdminTask get _task => widget.task;

  Future<void> _setActive({required bool active}) async {
    // Deactivating hides the task from members; activating can publish a
    // submitted task that is still waiting for review, which the backend's
    // task lists can't tell apart from a deactivated one.
    final sure = active
        ? await showMuConfirm(
            context,
            title: 'Activate this task?',
            body:
                'Members see it in their task list again. If a company or '
                'mentor sent it and it is waiting for review, approve it in '
                'Approvals instead.',
            confirmLabel: 'Activate',
          )
        : await showMuConfirm(
            context,
            title: 'Deactivate this task?',
            body:
                'Members stop seeing it in their task list. You can activate '
                'it again later.',
            confirmLabel: 'Deactivate',
            destructive: true,
          );
    if (!sure || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(adminTaskActionsProvider.notifier)
          .setActive(_task.id, active: active);
      if (!mounted) return;
      MuToast.show(
        context,
        message: active ? 'Task activated' : 'Task deactivated',
        type: MuToastType.success,
      );
    } on Object catch (e) {
      if (!mounted) return;
      MuToast.show(
        context,
        message: ApiException.messageFor(e),
        type: MuToastType.error,
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final task = _task;
    final choices = widget.choices;
    final karma = task.karma;
    String named(String? id, String? name) =>
        id == null ? 'None' : name ?? 'Unknown';

    return MuWorkspacePage(
      title: AdminTaskScreen._title,
      action: MuIconButton(
        icon: LucideIcons.pencil,
        tooltip: 'Edit task',
        onPressed: () => unawaited(
          TaskEditSheet.show(context, task: task, choices: choices),
        ),
      ),
      bottom: task.active
          ? MuButton(
              label: 'Deactivate',
              icon: LucideIcons.powerOff,
              variant: MuButtonVariant.outline,
              block: true,
              loading: _busy,
              onPressed: _busy
                  ? null
                  : () => unawaited(_setActive(active: false)),
            )
          : MuButton(
              label: 'Activate',
              icon: LucideIcons.power,
              block: true,
              loading: _busy,
              onPressed: _busy
                  ? null
                  : () => unawaited(_setActive(active: true)),
            ),
      body: MuRefresh(
        onRefresh: () => ref.refresh(adminTaskProvider(task.id).future),
        child: ListView(
          padding: muListPadding,
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            if (task.hashtag.isNotEmpty)
              Text(
                task.hashtag,
                style: mu.text.code.copyWith(color: mu.colors.ink2),
              ),
            const SizedBox(height: MuSpacing.space1),
            Semantics(
              header: true,
              child: Text(
                task.title.isEmpty ? 'Untitled task' : task.title,
                style: mu.text.title2,
              ),
            ),
            const SizedBox(height: MuSpacing.space3),
            Wrap(
              spacing: MuSpacing.space2,
              runSpacing: MuSpacing.space2,
              children: [
                if (task.active)
                  const MuPill(
                    'Active',
                    tone: MuPillTone.success,
                    icon: LucideIcons.checkCircle2,
                  )
                else
                  const MuPill(
                    'Inactive',
                    tone: MuPillTone.warning,
                    icon: LucideIcons.pauseCircle,
                  ),
                if (karma != null)
                  MuPill(
                    countOf(karma, 'karma', 'karma'),
                    tone: MuPillTone.volt,
                  ),
                if (task.variableKarma) const MuPill('Variable karma'),
              ],
            ),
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
                  _Fact(
                    'Interest group',
                    named(
                      task.interestGroupId,
                      choices.interestGroupName(task.interestGroupId),
                    ),
                  ),
                  _Fact(
                    'Type',
                    named(task.typeId, choices.typeName(task.typeId)),
                  ),
                  _Fact(
                    'Level',
                    named(task.levelId, choices.levelName(task.levelId)),
                  ),
                  _Fact('Usage count', formatCount(task.usageCount)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A label over its value.
class _Fact extends StatelessWidget {
  const _Fact(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: MuSpacing.space2),
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: mu.text.caption),
            const SizedBox(height: 2),
            Text(value, style: mu.text.body),
          ],
        ),
      ),
    );
  }
}
