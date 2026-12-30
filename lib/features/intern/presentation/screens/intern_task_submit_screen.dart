import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/missing_item.dart';
import 'package:mulearn_app/core/router/closes_when_done.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/widgets/form_errors.dart';
import 'package:mulearn_app/core/widgets/mu_form_page.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_submission.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_tasks_providers.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_item_page.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/lead_remark_card.dart';

/// Hands a task in, or changes what was handed in: a link to the work and,
/// when it is late, the reason. Closes with true once it is saved.
class InternTaskSubmitScreen extends ConsumerWidget {
  const InternTaskSubmitScreen({required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loaded = ref.watch(internTaskFormProvider(id));
    if (loaded.value case final task?
        when !loaded.isMissing && !task.isVerified) {
      return _SubmitForm(task);
    }
    final provider = internTaskControllerProvider(id);
    return InternItemPage<InternTask>(
      title: 'Submit task',
      item: loaded,
      reload: () => ref.refresh(provider.future),
      missingTitle: 'Task not found',
      missingText:
          'Your Lead may have deleted it, or given it to someone else.',
      orGoTo: RoutePaths.internTasks,
      builder: (_) => [_Verified(id: id)],
    );
  }
}

/// The Lead verified the task while its form was open, or the form was
/// opened by a link.
class _Verified extends StatelessWidget {
  const _Verified({required this.id});

  final String id;

  @override
  Widget build(BuildContext context) => MuStateDisplay(
    variant: MuStateVariant.noResults,
    title: 'This task can’t be changed',
    description: 'Your Lead has verified it.',
    action: MuButton(
      label: 'See the task',
      onPressed: () => context.canPop()
          ? context.pop()
          : context.go(RoutePaths.internTaskPath(id)),
    ),
  );
}

class _SubmitForm extends ConsumerStatefulWidget {
  const _SubmitForm(this.task);

  final InternTask task;

  @override
  ConsumerState<_SubmitForm> createState() => _SubmitFormState();
}

class _SubmitFormState extends ConsumerState<_SubmitForm>
    with ClosesWhenDone<_SubmitForm>, FormErrors<_SubmitForm> {
  /// The task as the form shows it. It stands still while the form is sent,
  /// so the page doesn't change as it closes.
  late InternTask _task = widget.task;

  /// The fields as the form opened, to tell whether anything was changed.
  late final TaskSubmission _start = TaskSubmission.of(widget.task).trimmed;
  late final _link = TextEditingController(text: _start.link);
  late final _lateReason = TextEditingController(text: _start.lateReason);
  bool _sending = false;

  /// Whether an attempt failed. It can be saved all the same, with only its
  /// answer lost: then what the form started from isn't what is there.
  bool _failed = false;

  @override
  List<String> get fields => const [
    TaskSubmission.linkField,
    TaskSubmission.lateReasonField,
  ];

  @override
  void didUpdateWidget(_SubmitForm old) {
    super.didUpdateWidget(old);
    if (!_sending) _task = widget.task;
  }

  @override
  void dispose() {
    _link.dispose();
    _lateReason.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    // Two taps can land before the button is switched off.
    if (_sending) return;
    final task = _task;
    final submission = TaskSubmission(
      link: _link.text,
      lateReason: task.asksLateReason ? _lateReason.text : '',
    );
    final problems = submission.problemsFor(task);
    if (problems.isNotEmpty) return showErrors(problems);
    if (!task.isOpen && !_failed && submission.trimmed == _start) {
      return _leave();
    }
    setState(() => _sending = true);
    showErrors(const {});
    final controller = ref.read(internTaskControllerProvider(task.id).notifier);
    try {
      await (task.isOpen
          ? controller.submit(submission)
          : controller.editSubmission(submission));
    } on Object catch (error) {
      return _explain(error);
    }
    if (!mounted) return;
    MuToast.show(
      context,
      message: task.isOpen
          ? 'Submitted. Your Lead checks it next.'
          : 'Changes saved.',
      type: MuToastType.success,
    );
    _leave(saved: true);
  }

  /// Says why it wasn't saved. When the backend refused it, the task changed
  /// since the form opened: its deadline passed at midnight, for example.
  /// Then the form goes on with the task as it is now.
  Future<void> _explain(Object error) async {
    InternTask? now;
    if (error case ApiException(statusCode: 400)) {
      try {
        now = await ref.read(internTaskFormProvider(_task.id).future);
      } on Object {
        // What the backend said is shown below.
      }
    }
    if (!mounted) return;
    final before = _task;
    setState(() {
      _sending = false;
      _failed = true;
      _task = now ?? widget.task;
    });
    if (!before.needsLateReason && _task.needsLateReason) {
      return showErrors(const {
        TaskSubmission.lateReasonField:
            'The deadline has passed. Give a reason for the delay.',
      });
    }
    showFailure(error);
  }

  /// Whoever opened the form is told whether something was [saved].
  void _leave({bool saved = false}) =>
      closePage(orGoTo: RoutePaths.internTaskPath(_task.id), result: saved);

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final task = _task;
    return MuFormPage(
      title: task.isOpen ? 'Submit task' : 'Edit submission',
      submitLabel: task.isOpen ? 'Submit task' : 'Save changes',
      onSubmit: () => unawaited(_send()),
      sending: _sending,
      controllers: [_link, _lateReason],
      fields: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(task.title, style: mu.text.title3),
            const SizedBox(height: MuSpacing.space1),
            Text(
              task.isOpen
                  ? 'Your Lead checks it next. You can change the link until '
                        'they verify it.'
                  : 'You can change this until your Lead verifies the task.',
              style: mu.text.body.copyWith(color: mu.colors.ink2),
            ),
          ],
        ),
        if (task.remark case final remark? when task.isOpen)
          LeadRemarkCard(remark),
        MuTextField(
          key: fieldKey(TaskSubmission.linkField),
          enabled: !_sending,
          label: 'Link to your work',
          controller: _link,
          hint: 'https://github.com/…',
          keyboardType: TextInputType.url,
          textInputAction: task.asksLateReason
              ? TextInputAction.next
              : TextInputAction.done,
          error: errorOf(TaskSubmission.linkField),
          onChanged: (_) => clearError(TaskSubmission.linkField),
        ),
        if (task.asksLateReason)
          MuTextField(
            key: fieldKey(TaskSubmission.lateReasonField),
            enabled: !_sending,
            label: task.needsLateReason
                ? 'Reason for the delay'
                : 'Reason for the delay (optional)',
            controller: _lateReason,
            help:
                'The deadline has passed. Late tasks earn less karma unless '
                'your reason is accepted.',
            minLines: 3,
            maxLines: 6,
            maxLength: TaskSubmission.lateReasonMax,
            textCapitalization: TextCapitalization.sentences,
            error: errorOf(TaskSubmission.lateReasonField),
            onChanged: (_) => clearError(TaskSubmission.lateReasonField),
          ),
      ],
    );
  }
}
