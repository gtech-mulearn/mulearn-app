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

    /// The attempt before this one. It failed, but can be saved all the same,
    /// with only its answer lost. So its fields are sent again, also when they
    /// say what they did at first.
    TimesheetChange? before,
  }) = _TimesheetChange;

  const TimesheetChange._();

  /// The backend's limit.
  static const reasonMax = 300;

  /// The backend's name of the field, which [problems] uses.
  static const reasonField = 'edit_reason';

  /// The fields to send.
  Set<String> get fields => {...to.changedFrom(from), ...?before?.fields};

  /// Whether [sheet] has this change: the backend made it, but its answer got
  /// lost on the way. What isn't among the [fields] wasn't sent, so it can
  /// say anything.
  bool isSavedIn(InternTimesheet sheet) =>
      to.changedFrom(TimesheetText.of(sheet)).intersection(fields).isEmpty;

  /// Whether [sheet] gives the reason of an attempt before this one instead of
  /// the [reason]. The backend takes none without a change: once an attempt
  /// was saved, its reason stays.
  bool hasEarlierReason(InternTimesheet sheet) =>
      sheet.editReason != reason.trim() &&
      (before?._gave(sheet.editReason) ?? false);

  /// Whether this attempt, or one before it, gave [reason].
  bool _gave(String? reason) =>
      reason == this.reason.trim() || (before?._gave(reason) ?? false);

  /// What is wrong, by field. The backend checks the same.
  Map<String, String> get problems => {
    ...to.problems,
    if (reason.trim().isEmpty)
      reasonField: 'Say why you’re changing it.'
    else if (reason.trim().runes.length > reasonMax)
      reasonField: 'Use at most $reasonMax characters.',
  };
}
