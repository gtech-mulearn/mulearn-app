import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/missing_item.dart';
import 'package:mulearn_app/core/router/closes_when_done.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/widgets/form_errors.dart';
import 'package:mulearn_app/core/widgets/mu_form_page.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_change.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_text.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheets_providers.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_item_page.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/timesheet_text_form.dart';

/// Changes a timesheet: its hours, what was done and the notes, with the
/// reason for it. Closes with true once it is saved.
class InternTimesheetEditScreen extends ConsumerWidget {
  const InternTimesheetEditScreen({required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loaded = ref.watch(timesheetEditFormProvider(id));
    final today = ref.watch(indiaTodayProvider);
    if (loaded.value case final sheet?
        when !loaded.isMissing && sheet.isEditable(today)) {
      return _EditForm(sheet);
    }
    final provider = internTimesheetProvider(id);
    return InternItemPage<InternTimesheet>(
      title: 'Edit timesheet',
      item: loaded,
      reload: () => ref.refresh(provider.future),
      missingTitle: 'Timesheet not found',
      missingText: 'It may belong to another account.',
      orGoTo: RoutePaths.internTimesheets,
      builder: (sheet) => [_Closed(sheet)],
    );
  }
}

/// It became too late while the form was open, or the form was opened by a
/// link.
class _Closed extends StatelessWidget {
  const _Closed(this.sheet);

  final InternTimesheet sheet;

  @override
  Widget build(BuildContext context) => MuStateDisplay(
    variant: MuStateVariant.noResults,
    title: 'This timesheet can’t be changed any more',
    description:
        'You could change it until the end of '
        '${formatDay(sheet.editableUntil)}.',
    action: MuButton(
      label: 'See the timesheet',
      onPressed: () => context.canPop()
          ? context.pop()
          : context.go(RoutePaths.internTimesheetPath(sheet.id)),
    ),
  );
}

class _EditForm extends ConsumerStatefulWidget {
  const _EditForm(this.sheet);

  final InternTimesheet sheet;

  @override
  ConsumerState<_EditForm> createState() => _EditFormState();
}

class _EditFormState extends ConsumerState<_EditForm>
    with ClosesWhenDone<_EditForm>, FormErrors<_EditForm>, TimesheetTextForm {
  /// The fields as the form opened: only what differs from them is sent.
  late final TimesheetText _start = TimesheetText.of(widget.sheet);
  final _reason = TextEditingController();

  /// What attempts that failed have sent; see [TimesheetChange.sentBefore].
  var _sentBefore = const <String>{};
  bool _sending = false;

  @override
  List<String> get fields => const [
    TimesheetText.hoursField,
    TimesheetText.descriptionField,
    TimesheetText.blockersField,
    TimesheetText.endOfDayNoteField,
    TimesheetChange.reasonField,
  ];

  @override
  void initState() {
    super.initState();
    fillIn(_start);
  }

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    // Two taps can land before the button is switched off.
    if (_sending) return;
    final change = TimesheetChange(
      from: _start,
      to: typed,
      reason: _reason.text,
      sentBefore: _sentBefore,
    );
    if (change.fields.isEmpty) {
      if (change.reason.trim().isEmpty) return _leave();
      return MuToast.show(
        context,
        message: 'You haven’t changed anything yet.',
      );
    }
    final problems = change.problems;
    if (problems.isNotEmpty) return showErrors(problems);
    setState(() => _sending = true);
    showErrors(const {});
    try {
      await ref
          .read(timesheetActionsProvider.notifier)
          .edit(widget.sheet.id, change);
    } on Object catch (error) {
      return _explain(error, change);
    }
    _done();
  }

  /// Says why it wasn't saved.
  Future<void> _explain(Object error, TimesheetChange change) async {
    if (error case ApiException(statusCode: 400)) {
      try {
        final now = await ref.read(
          timesheetEditFormProvider(widget.sheet.id).future,
        );
        // It was saved before, and only the answer got lost.
        if (change.to.changedFrom(TimesheetText.of(now)).isEmpty) {
          return _done();
        }
      } on Object {
        // What the backend said is shown below.
      }
    }
    if (!mounted) return;
    setState(() {
      _sending = false;
      _sentBefore = change.fields;
    });
    showFailure(error);
  }

  void _done() {
    if (!mounted) return;
    MuToast.show(context, message: 'Changes saved.', type: MuToastType.success);
    _leave(saved: true);
  }

  /// Whoever opened the form is told whether something was [saved].
  void _leave({bool saved = false}) => closePage(
    orGoTo: RoutePaths.internTimesheetPath(widget.sheet.id),
    result: saved,
  );

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final sheet = widget.sheet;
    return MuFormPage(
      title: 'Edit timesheet',
      submitLabel: 'Save changes',
      onSubmit: () => unawaited(_send()),
      sending: _sending,
      controllers: [...textControllers, _reason],
      fields: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '${formatDay(sheet.day)} ${sheet.day.year}',
              style: mu.text.title3,
            ),
            const SizedBox(height: MuSpacing.space1),
            Text(
              'You can change it until the end of '
              '${formatDay(sheet.editableUntil)}. The day and the tasks stay '
              'as they are.',
              style: mu.text.body.copyWith(color: mu.colors.ink2),
            ),
          ],
        ),
        ...textFields(enabled: !_sending),
        MuTextField(
          key: fieldKey(TimesheetChange.reasonField),
          enabled: !_sending,
          label: 'Why you’re changing it',
          controller: _reason,
          help: 'Your Lead can see this.',
          maxLength: TimesheetChange.reasonMax,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          error: errorOf(TimesheetChange.reasonField),
          onChanged: (_) => clearError(TimesheetChange.reasonField),
        ),
      ],
    );
  }
}
