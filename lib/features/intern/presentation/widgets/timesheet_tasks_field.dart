import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/named_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_task_choice.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_task_labels.dart';

/// What a change makes of a task as the timesheet names it by now. Null is
/// one that isn't ticked.
typedef NamedTaskChange = NamedTask? Function(NamedTask? now);

/// The tasks a day's timesheet names. A ticked one says how far it is, and
/// has room for a remark.
class TimesheetTasksField extends StatelessWidget {
  const TimesheetTasksField({
    required this.choices,
    required this.picked,
    required this.today,
    required this.onChanged,
    required this.onRetry,
    this.loading = false,
    this.error,
    super.key,
  });

  /// This week's tasks; null when they couldn't be loaded.
  final List<TimesheetTaskChoice>? choices;

  /// They are being loaded again.
  final bool loading;

  /// The ticked ones, by their id.
  final Map<String, NamedTask> picked;
  final DateTime today;

  /// Changes the task with an id. It gets the task as it is by then, which
  /// can be newer than [picked]: a remark can be typed and another task ticked
  /// in one frame. Null switches the field off.
  final void Function(String id, NamedTaskChange change)? onChanged;

  /// Loads [choices] again.
  final VoidCallback onRetry;

  /// What is wrong with the ticked ones.
  final String? error;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final choices = this.choices;
    final onChanged = this.onChanged;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Tasks you worked on (optional)',
          style: mu.text.label.copyWith(color: mu.colors.ink2),
        ),
        if (choices == null && loading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: MuSpacing.space4),
            child: Center(child: MuDotsLoader()),
          )
        else if (choices == null)
          MuRetryLine('Your tasks couldn’t be loaded.', onRetry: onRetry)
        else if (choices.isEmpty)
          const MuEmptyLine('None of your tasks is due this week.')
        else
          for (final choice in choices)
            _Task(
              choice,
              // A remark stays with its task when the list changes.
              key: ValueKey(choice.id),
              picked: picked[choice.id],
              today: today,
              onChanged: onChanged == null
                  ? null
                  : (change) => onChanged(choice.id, change),
            ),
        MuFieldNote(
          help: choices == null || choices.isEmpty
              ? null
              : 'To submit a task, open it under Tasks.',
          error: error,
        ),
      ],
    );
  }
}

/// A task to tick; once it is, its status and a remark below it.
class _Task extends StatelessWidget {
  const _Task(
    this.choice, {
    required this.picked,
    required this.today,
    required this.onChanged,
    super.key,
  });

  final TimesheetTaskChoice choice;

  /// As it is on the timesheet; null when it isn't.
  final NamedTask? picked;
  final DateTime today;

  final ValueChanged<NamedTaskChange>? onChanged;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final picked = this.picked;
    final onChanged = this.onChanged;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MuCheckboxTile(
          label: choice.title,
          subtitle: [
            if (choice.status case final status?) taskStatusLabel(status),
            if (choice.deadline case final deadline? when !choice.isSubmitted)
              formatDue(deadline, today),
          ].join(' · '),
          value: picked != null,
          onChanged: onChanged == null
              ? null
              : (on) => onChanged((_) => on ? choice.named() : null),
        ),
        if (picked != null)
          Padding(
            // Under the title, beside the box.
            padding: const EdgeInsets.only(
              left: 22 + MuSpacing.space3,
              bottom: MuSpacing.space3,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (choice.isSubmitted)
                  Text(
                    'It’s submitted already, so its status stays the same.',
                    style: mu.text.caption,
                  )
                else
                  MuChipField<InternTaskStatus>(
                    label: 'Where it is now',
                    values: choice.choices,
                    labelOf: taskStatusLabel,
                    selected: picked.status,
                    onChanged: onChanged == null
                        ? null
                        : (status) => onChanged(
                            (now) => now == null
                                ? null
                                : choice.named(
                                    status: status,
                                    remark: now.remark,
                                  ),
                          ),
                    help: picked.status == InternTaskStatus.waitingForReview
                        ? 'Submits it with the link it has.'
                        : null,
                  ),
                const SizedBox(height: MuSpacing.space3),
                MuTextField(
                  label: 'Remark (optional)',
                  initialValue: picked.remark,
                  enabled: onChanged != null,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.done,
                  onChanged: (remark) => onChanged?.call(
                    (now) => now == null
                        ? null
                        : choice.named(status: now.status, remark: remark),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
