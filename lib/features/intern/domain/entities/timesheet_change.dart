import 'package:freezed_annotation/freezed_annotation.dart';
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
  }) = _TimesheetChange;

  const TimesheetChange._();

  /// The backend's limit.
  static const reasonMax = 300;

  /// The backend's name of the field, which [problems] uses.
  static const reasonField = 'edit_reason';

  /// The fields that differ.
  Set<String> get fields => to.changedFrom(from);

  /// What is wrong, by field. The backend checks the same.
  Map<String, String> get problems => {
    ...to.problems,
    if (reason.trim().isEmpty)
      reasonField: 'Say why you’re changing it.'
    else if (reason.trim().runes.length > reasonMax)
      reasonField: 'Use at most $reasonMax characters.',
  };
}
