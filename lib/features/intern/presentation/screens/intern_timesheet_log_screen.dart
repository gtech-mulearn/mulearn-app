import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/closes_when_done.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/showing_retry.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/form_errors.dart';
import 'package:mulearn_app/core/widgets/mu_form_page.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/named_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_days.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_draft.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_task_choice.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_text.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheet_prefill_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheets_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/why_read_only.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/timesheet_labels.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/timesheet_tasks_field.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/timesheet_text_form.dart';

/// Logs today, or yesterday if that was missed: the hours, the tasks worked
/// on, and what was done. Closes with the day that was logged.
class InternTimesheetLogScreen extends ConsumerStatefulWidget {
  const InternTimesheetLogScreen({this.day, super.key});

  /// The day to start with; without one it is the latest that is open.
  final DateTime? day;

  @override
  ConsumerState<InternTimesheetLogScreen> createState() =>
      _InternTimesheetLogScreenState();
}

class _InternTimesheetLogScreenState
    extends ConsumerState<InternTimesheetLogScreen> {
  /// Once the form is on the page it stays, whatever is loaded later:
  /// nothing that was typed goes away.
  final _form = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final loaded = ref.watch(timesheetLogFormProvider);
    if (loaded.value case final days?
        when _form.currentState != null || days.open.isNotEmpty) {
      return _LogForm(
        days,
        day: widget.day,
        loading: loaded.isLoading,
        key: _form,
      );
    }
    return MuWorkspacePage(
      title: 'Log a day',
      body: loaded.showingRetry.when(
        skipError: true,
        skipLoadingOnReload: true,
        loading: () => const Center(child: MuDotsLoader()),
        error: (error, _) => ErrorRetryView(
          error: error,
          onRetry: () => ref.read(timesheetActionsProvider.notifier).reload(),
        ),
        data: (days) => SingleChildScrollView(
          padding: muListPadding,
          child: MuStateDisplay(
            variant: MuStateVariant.noResults,
            title: 'Nothing to log',
            description: timesheetStanding(
              days,
              readOnly: ref.watch(whyReadOnlyProvider),
            ),
            action: MuButton(
              label: 'See your timesheets',
              onPressed: () => context.canPop()
                  ? context.pop()
                  : context.go(RoutePaths.internTimesheets),
            ),
          ),
        ),
      ),
    );
  }
}

class _LogForm extends ConsumerStatefulWidget {
  const _LogForm(
    this.days, {
    required this.day,
    required this.loading,
    super.key,
  });

  final TimesheetDays days;
  final DateTime? day;

  /// [days] are being loaded again.
  final bool loading;

  @override
  ConsumerState<_LogForm> createState() => _LogFormState();
}

class _LogFormState extends ConsumerState<_LogForm>
    with ClosesWhenDone<_LogForm>, FormErrors<_LogForm>, TimesheetTextForm {
  /// What can be logged, as the form shows it. It stands still while the
  /// form is sent, so the page doesn't change as it closes.
  late TimesheetDays _days = widget.days;

  /// The day the form opened with. Null when the one that was asked for
  /// can't be logged any more: the intern picks another.
  late final DateTime? _firstDay = widget.day == null
      ? _days.open.first
      : _days.open.where((day) => day == widget.day).firstOrNull;
  late DateTime? _day = _firstDay;
  Map<String, NamedTask> _picked = const {};
  bool _sending = false;

  @override
  List<String> get fields => const [
    TimesheetDraft.dayField,
    TimesheetText.hoursField,
    TimesheetDraft.tasksField,
    TimesheetText.descriptionField,
    TimesheetText.blockersField,
    TimesheetText.endOfDayNoteField,
  ];

  @override
  void didUpdateWidget(_LogForm old) {
    super.didUpdateWidget(old);
    if (!_sending) _take(widget.days);
  }

  List<TimesheetTaskChoice> get _tasks => _days.prefill?.tasks ?? const [];

  /// Goes on with [days]. What couldn't be loaded again stays as it was, and
  /// so do the tasks that are ticked. Their status can have changed since.
  void _take(TimesheetDays days) {
    final ticked = {
      for (final task in _tasks)
        if (_picked.containsKey(task.id)) task.id: task,
    };
    _days = days.copyWith(
      prefill: (days.prefill ?? _days.prefill)?.keeping([...ticked.values]),
      leave: days.leave ?? _days.leave,
    );
    _picked = {
      for (final task in _tasks)
        if ((_picked[task.id], ticked[task.id]) case (
          final named?,
          final before?,
        ))
          task.id: task.renamed(named, before: before),
    };
  }

  void _pick(String id, NamedTaskChange change) {
    setState(
      () => _picked = {
        for (final MapEntry(:key, :value) in _picked.entries)
          if (key != id) key: value,
        id: ?change(_picked[id]),
      },
    );
    clearError(TimesheetDraft.tasksField);
  }

  Future<void> _send() async {
    // Two taps can land before the button is switched off.
    if (_sending) return;
    final day = _day;
    final problems = {
      if (day == null) TimesheetDraft.dayField: 'Pick a day.',
      ...typed.problems,
    };
    if (day == null || problems.isNotEmpty) return showErrors(problems);
    final draft = TimesheetDraft(
      day: day,
      text: typed,
      tasks: [for (final task in _tasks) ?_picked[task.id]],
    );
    setState(() => _sending = true);
    showErrors(const {});
    try {
      await ref.read(timesheetActionsProvider.notifier).log(draft);
    } on Object catch (error) {
      return _explain(error);
    }
    if (!mounted) return;
    final until = formatDay(addDays(day, InternTimesheet.editDays));
    MuToast.show(
      context,
      message: 'Timesheet saved. You can change it until $until.',
      type: MuToastType.success,
    );
    closePage(orGoTo: RoutePaths.internTimesheets, result: day);
  }

  /// Says why it wasn't saved. When the backend refused all of it, something
  /// changed since the form opened: the day is logged by now, or it is one of
  /// leave. Then it waits for what can be logged now, which the page passes
  /// on.
  Future<void> _explain(Object error) async {
    final status = error is ApiException ? error.statusCode : null;
    if (error case ApiException(
      statusCode: 400 || 409,
      fieldErrors: Map(isEmpty: true),
    )) {
      try {
        await ref.read(timesheetLogFormProvider.future);
      } on Object {
        // What the backend said is shown below.
      }
    }
    if (!mounted) return;
    setState(() => _sending = false);
    if (status == 409) {
      return showErrors(const {
        TimesheetDraft.dayField: 'You already have a timesheet for this day.',
      });
    }
    showFailure(error);
  }

  @override
  Widget build(BuildContext context) {
    final days = _days;
    return MuFormPage(
      title: 'Log a day',
      submitLabel: 'Save timesheet',
      onSubmit: () => unawaited(_send()),
      sending: _sending,
      controllers: textControllers,
      dirty: _picked.isNotEmpty || _day != _firstDay,
      fields: [
        MuChipField<DateTime>(
          key: fieldKey(TimesheetDraft.dayField),
          label: 'Day',
          // The picked one stays, also when it can't be logged any more.
          values: {...days.open, ?_day}.toList()
            ..sort((a, b) => b.compareTo(a)),
          labelOf: (day) => timesheetDayLabel(day, days.today),
          selected: _day,
          onChanged: _sending
              ? null
              : (day) {
                  setState(() => _day = day);
                  clearError(TimesheetDraft.dayField);
                },
          error: errorOf(TimesheetDraft.dayField),
        ),
        ...textFields(
          enabled: !_sending,
          afterHours: TimesheetTasksField(
            key: fieldKey(TimesheetDraft.tasksField),
            choices: days.prefill?.tasks,
            loading: widget.loading,
            picked: _picked,
            today: days.today,
            onChanged: _sending ? null : _pick,
            onRetry: () => ref.invalidate(timesheetPrefillProvider),
            error: errorOf(TimesheetDraft.tasksField),
          ),
        ),
      ],
    );
  }
}
