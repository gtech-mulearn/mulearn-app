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
import 'package:mulearn_app/features/intern/domain/entities/timesheet_days.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_draft.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_task_choice.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_text.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheets_providers.dart';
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
            variant: MuStateVariant.noTasks,
            title: 'Nothing to log',
            description: timesheetStanding(
              days,
              canWork: ref.watch(internCanWorkProvider),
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
  Map<String, TimesheetTask> _picked = const {};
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

  /// Goes on with [days]. What couldn't be loaded again stays as it was: some
  /// of the tasks may be ticked.
  void _take(TimesheetDays days) => _days = days.copyWith(
    prefill: days.prefill ?? _days.prefill,
    leave: days.leave ?? _days.leave,
  );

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
      tasks: [
        // One that is no longer due this week, or was verified, is left out.
        for (final choice in _days.prefill?.tasks ?? <TimesheetTaskChoice>[])
          if (_picked[choice.id] case final picked?)
            choice.named(status: picked.status, remark: picked.remark),
      ],
    );
    setState(() => _sending = true);
    showErrors(const {});
    try {
      await ref.read(timesheetActionsProvider.notifier).log(draft);
    } on Object catch (error) {
      return _explain(error, draft);
    }
    _done(day);
  }

  /// Says why it wasn't saved. When the backend refused it, something
  /// changed since the form opened: the day is logged by now, or over. Then
  /// the form goes on with what can be logged now.
  Future<void> _explain(Object error, TimesheetDraft draft) async {
    final status = error is ApiException ? error.statusCode : null;
    final isTaken = status == 409;
    TimesheetDays? now;
    if (isTaken || status == 400) {
      try {
        now = await ref.read(timesheetLogFormProvider.future);
        if (isTaken) {
          final month = monthTimesheetsProvider(firstOfMonth(draft.day));
          final sheets = await ref.read(month.future);
          // It was saved before, and only the answer got lost.
          if (sheets.any(draft.isSavedAs)) return _done(draft.day);
        }
      } on Object {
        // What the backend said is shown below.
      }
    }
    if (!mounted) return;
    setState(() {
      _sending = false;
      _take(now ?? widget.days);
    });
    if (isTaken) {
      return showErrors(const {
        TimesheetDraft.dayField: 'You already have a timesheet for this day.',
      });
    }
    showFailure(error);
  }

  void _done(DateTime day) {
    if (!mounted) return;
    final until = formatDay(addDays(day, InternTimesheet.editDays));
    MuToast.show(
      context,
      message: 'Timesheet saved. You can change it until $until.',
      type: MuToastType.success,
    );
    closePage(orGoTo: RoutePaths.internTimesheets, result: day);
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
            onChanged: _sending
                ? null
                : (picked) {
                    setState(() => _picked = picked);
                    clearError(TimesheetDraft.tasksField);
                  },
            onRetry: () => ref.invalidate(timesheetPrefillProvider),
            error: errorOf(TimesheetDraft.tasksField),
          ),
        ),
      ],
    );
  }
}
