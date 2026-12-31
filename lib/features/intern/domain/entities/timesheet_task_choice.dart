import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/named_task.dart';

part 'timesheet_task_choice.freezed.dart';

/// A task the intern can put on today's timesheet, and what a timesheet can
/// make of its status.
@freezed
abstract class TimesheetTaskChoice with _$TimesheetTaskChoice {
  const factory TimesheetTaskChoice({
    required String id,
    required String title,

    /// Null for one the app doesn't know.
    InternTaskStatus? status,
    DateTime? deadline,

    /// The link to the work is stored already, from an earlier submission.
    @Default(false) bool hasLink,
  }) = _TimesheetTaskChoice;

  const TimesheetTaskChoice._();

  /// Handed in: a timesheet can name it, but not change its status.
  bool get isSubmitted => status?.isSubmitted ?? false;

  /// What its status can become, the usual one first. A timesheet has no
  /// field for the link to the work, so it can only hand in a task that has
  /// one.
  List<InternTaskStatus> get choices => isSubmitted
      ? const []
      : [
          InternTaskStatus.inProgress,
          InternTaskStatus.onHold,
          InternTaskStatus.notStarted,
          if (hasLink) InternTaskStatus.waitingForReview,
        ];

  /// How a timesheet that [named] it when it was [before] names it now. The
  /// status goes on if the intern chose it. That of a task that was handed in
  /// they didn't: once the Lead sent it back, it is the usual one.
  NamedTask renamed(NamedTask named, {required TimesheetTaskChoice before}) =>
      this.named(
        status: before.isSubmitted ? null : named.status,
        remark: named.remark,
      );

  /// How a timesheet names it, with [status] if that can be chosen. One that
  /// was handed in is named with the status it has: the backend stores what
  /// it is sent.
  NamedTask named({InternTaskStatus? status, String? remark}) => NamedTask(
    id: id,
    title: title,
    status: isSubmitted
        ? this.status
        : choices.contains(status)
        ? status
        : choices.first,
    remark: remark,
  );
}
