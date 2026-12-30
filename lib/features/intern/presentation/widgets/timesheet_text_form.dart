import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/widgets/form_errors.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_text.dart';

/// For a form with the typed parts of a timesheet: the hours, what was done
/// and the notes. The form that logs a day and the one that changes it share
/// them.
mixin TimesheetTextForm<W extends StatefulWidget> on State<W>, FormErrors<W> {
  final _hours = TextEditingController();
  final _description = TextEditingController();
  final _blockers = TextEditingController();
  final _endOfDayNote = TextEditingController();

  List<TextEditingController> get textControllers => [
    _hours,
    _description,
    _blockers,
    _endOfDayNote,
  ];

  /// What the fields say now.
  TimesheetText get typed => TimesheetText(
    hours: _hours.text,
    description: _description.text,
    blockers: _blockers.text,
    endOfDayNote: _endOfDayNote.text,
  );

  /// Fills the fields in, before they are shown.
  void fillIn(TimesheetText text) {
    _hours.text = text.hours;
    _description.text = text.description;
    _blockers.text = text.blockers;
    _endOfDayNote.text = text.endOfDayNote;
  }

  @override
  void dispose() {
    for (final controller in textControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  /// The fields from top to bottom, [afterHours] between the first two.
  List<Widget> textFields({required bool enabled, Widget? afterHours}) => [
    MuTextField(
      key: fieldKey(TimesheetText.hoursField),
      enabled: enabled,
      label: 'Hours worked',
      controller: _hours,
      hint: '7.5',
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[0-9.,]'))],
      textInputAction: TextInputAction.next,
      error: errorOf(TimesheetText.hoursField),
      onChanged: (_) => clearError(TimesheetText.hoursField),
    ),
    ?afterHours,
    ValueListenableBuilder(
      valueListenable: _description,
      builder: (context, _, _) => MuTextField(
        key: fieldKey(TimesheetText.descriptionField),
        enabled: enabled,
        label: 'What you did',
        controller: _description,
        help: _descriptionLength,
        minLines: 4,
        maxLines: 10,
        maxLength: TimesheetText.descriptionMax,
        textCapitalization: TextCapitalization.sentences,
        error: errorOf(TimesheetText.descriptionField),
        onChanged: (_) => clearError(TimesheetText.descriptionField),
      ),
    ),
    _note(
      TimesheetText.blockersField,
      _blockers,
      label: 'What held you up (optional)',
      enabled: enabled,
    ),
    _note(
      TimesheetText.endOfDayNoteField,
      _endOfDayNote,
      label: 'End of day note (optional)',
      enabled: enabled,
    ),
  ];

  Widget _note(
    String field,
    TextEditingController controller, {
    required String label,
    required bool enabled,
  }) => MuTextField(
    key: fieldKey(field),
    enabled: enabled,
    label: label,
    controller: controller,
    minLines: 2,
    maxLines: 6,
    maxLength: TimesheetText.noteMax,
    textCapitalization: TextCapitalization.sentences,
    error: errorOf(field),
    onChanged: (_) => clearError(field),
  );

  /// How far the description is from its limits, as it is typed.
  String get _descriptionLength {
    final length = typed.descriptionLength;
    return length < TimesheetText.descriptionMin
        ? '$length of at least ${TimesheetText.descriptionMin} characters'
        : '${formatCount(length)} of '
              '${formatCount(TimesheetText.descriptionMax)} characters';
  }
}
