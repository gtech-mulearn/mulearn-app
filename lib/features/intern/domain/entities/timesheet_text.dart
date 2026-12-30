import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';

part 'timesheet_text.freezed.dart';

/// The parts of a timesheet that are typed, as they were typed. They can be
/// changed later; its day and tasks can't.
@freezed
abstract class TimesheetText with _$TimesheetText {
  const factory TimesheetText({
    @Default('') String hours,
    @Default('') String description,
    @Default('') String blockers,
    @Default('') String endOfDayNote,
  }) = _TimesheetText;

  const TimesheetText._();

  /// What [sheet] says.
  factory TimesheetText.of(InternTimesheet sheet) => TimesheetText(
    hours: formatDecimal(sheet.hours),
    description: sheet.description,
    blockers: sheet.blockers ?? '',
    endOfDayNote: sheet.endOfDayNote ?? '',
  );

  /// The backend's limits.
  static const hoursMax = 24;
  static const descriptionMin = 30;
  static const descriptionMax = 2000;
  static const noteMax = 1000;

  /// The backend's names of the fields, which [problems] uses.
  static const hoursField = 'hours';
  static const descriptionField = 'description';
  static const blockersField = 'blockers';
  static const endOfDayNoteField = 'end_of_day_note';

  static final _number = RegExp(r'^(?=.*\d)(\d*)(?:[.,](\d*))?$');

  /// Without the spaces around what was typed.
  TimesheetText get trimmed => TimesheetText(
    hours: hours.trim(),
    description: description.trim(),
    blockers: blockers.trim(),
    endOfDayNote: endOfDayNote.trim(),
  );

  /// [hours] as a number: "7.5", and "7,5" from a keyboard with a comma. Null
  /// when it isn't one.
  double? get hoursValue {
    final parts = _number.firstMatch(hours.trim());
    if (parts == null) return null;
    return double.parse('0${parts[1]}.${parts[2] ?? ''}0');
  }

  /// How long [description] is, as the backend counts it.
  int get descriptionLength => trimmed.description.runes.length;

  /// The fields that say something else than those of [other].
  Set<String> changedFrom(TimesheetText other) {
    final (now, before) = (trimmed, other.trimmed);
    return {
      if (now.hoursValue != before.hoursValue) hoursField,
      if (now.description != before.description) descriptionField,
      if (now.blockers != before.blockers) blockersField,
      if (now.endOfDayNote != before.endOfDayNote) endOfDayNoteField,
    };
  }

  /// What is wrong, by field. The backend checks the same.
  Map<String, String> get problems {
    final note = 'Use at most ${formatCount(noteMax)} characters.';
    return {
      hoursField: ?_hoursProblem,
      descriptionField: ?_descriptionProblem,
      if (trimmed.blockers.runes.length > noteMax) blockersField: note,
      if (trimmed.endOfDayNote.runes.length > noteMax) endOfDayNoteField: note,
    };
  }

  String? get _hoursProblem {
    if (hours.trim().isEmpty) return 'Enter how many hours you worked.';
    final value = hoursValue;
    if (value == null) return 'Enter a number, like 7.5.';
    // Zeros at the end don't count.
    final decimals = _number.firstMatch(hours.trim())![2] ?? '';
    if (decimals.replaceFirst(RegExp(r'0+$'), '').length > 2) {
      return 'Use at most two decimals, like 7.25.';
    }
    if (value <= 0) return 'Enter more than 0 hours.';
    if (value > hoursMax) return 'A day has at most $hoursMax hours.';
    return null;
  }

  String? get _descriptionProblem {
    final length = descriptionLength;
    if (length == 0) {
      return 'Write what you did, in at least $descriptionMin characters.';
    }
    if (length < descriptionMin) {
      return 'Write at least $descriptionMin characters.';
    }
    if (length > descriptionMax) {
      return 'Use at most ${formatCount(descriptionMax)} characters.';
    }
    return null;
  }
}
