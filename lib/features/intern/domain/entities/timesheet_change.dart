import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_text.dart';

part 'timesheet_change.freezed.dart';

/// A change to a timesheet: from what its form showed at first, to what it
/// says now. Only the fields that differ are sent, so what was changed
/// elsewhere meanwhile stays.
@freezed
abstract class TimesheetChange with _$TimesheetChange {
  const factory TimesheetChange({
    required TimesheetText from,
    required TimesheetText to,

    /// Why it was changed; the Lead sees it.
    required String reason,

    /// The fields that attempts before this one sent. They failed, but can
    /// be saved all the same, with only the answer lost. So these are sent
    /// again, also when they say what they did at first.
    @Default(<String>{}) Set<String> sentBefore,
  }) = _TimesheetChange;

  const TimesheetChange._();

  /// The backend's limit.
  static const reasonMax = 300;

  /// The backend's name of the field, which [problems] uses.
  static const reasonField = 'edit_reason';

  /// The fields to send.
  Set<String> get fields => {...to.changedFrom(from), ...sentBefore};

  /// Whether [sheet] has this change: the backend made it, but its answer got
  /// lost on the way. What isn't among the [fields] wasn't sent, so it can
  /// say anything.
  bool isSavedIn(InternTimesheet sheet) =>
      to.changedFrom(TimesheetText.of(sheet)).intersection(fields).isEmpty;

  /// Whether [sheet] gives the [reason]. The backend takes none without a
  /// change: when an earlier attempt was saved, its reason stays.
  bool isReasonOf(InternTimesheet sheet) => sheet.editReason == reason.trim();

  /// What is wrong, by field. The backend checks the same.
  Map<String, String> get problems => {
    ...to.problems,
    if (reason.trim().isEmpty)
      reasonField: 'Say why you’re changing it.'
    else if (reason.trim().runes.length > reasonMax)
      reasonField: 'Use at most $reasonMax characters.',
  };
}
