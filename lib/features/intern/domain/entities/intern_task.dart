import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/domain/entities/appraisal_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_state.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_appraisal.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_complexity.dart';

part 'intern_task.freezed.dart';

/// A task the Lead assigned to the signed-in intern.
@freezed
abstract class InternTask with _$InternTask {
  const factory InternTask({
    required String id,
    required String title,
    String? description,

    /// What the task has to do to count as done.
    String? acceptanceCriteria,
    String? hashtag,
    String? category,

    /// Null for one the app doesn't know, like [status] and
    /// [appraisalStatus].
    TaskComplexity? complexity,
    InternTaskStatus? status,

    /// The last day to submit it in time, in India.
    DateTime? deadline,

    /// The team it belongs to: also an earlier one. Null for a task from
    /// before there were teams.
    InternTeam? team,

    /// What the Lead wrote about it, when they sent it back for example.
    String? remark,
    String? createdByName,
    DateTime? createdAt,

    /// When anything about it changed last.
    DateTime? updatedAt,

    /// The link to the work.
    String? outputLink,

    /// When it was submitted first. It stays when the Lead sends it back.
    DateTime? submittedAt,

    /// How late [submittedAt] was, without days of approved leave.
    @Default(0) int daysLate,
    String? lateReason,

    /// The Lead's answer to [lateReason]; null while there is none.
    bool? lateReasonAccepted,

    /// Submitting it today needs a reason for the delay.
    @Default(false) bool lateReasonRequired,

    /// By the Lead. Nothing about it can be changed after that.
    @Default(false) bool isVerified,
    AppraisalStatus? appraisalStatus,

    /// What it brings if the Appraiser agrees with the Lead; null when
    /// nothing waits for that.
    int? pendingKarma,
    @Default(0) int karmaAwarded,
    TaskAppraisal? appraisal,
  }) = _InternTask;

  const InternTask._();

  /// Null when the app doesn't know its [status].
  InternTaskState? get state {
    if (isVerified) {
      return switch (appraisalStatus) {
        AppraisalStatus.approved => InternTaskState.appraised,
        null => InternTaskState.verified,
        _ => InternTaskState.waitingForAppraisal,
      };
    }
    return switch (status) {
      InternTaskStatus.waitingForReview || InternTaskStatus.completed =>
        appraisalStatus == AppraisalStatus.returned
            ? InternTaskState.returned
            : InternTaskState.waitingForLead,
      InternTaskStatus.inProgress =>
        submittedAt == null
            ? InternTaskState.inProgress
            : InternTaskState.sentBack,
      InternTaskStatus.notStarted => InternTaskState.notStarted,
      InternTaskStatus.onHold => InternTaskState.onHold,
      InternTaskStatus.overdue => InternTaskState.overdue,
      null => null,
    };
  }

  /// The intern's move: not handed in, or sent back.
  bool get isOpen => !isVerified && !(status?.isSubmitted ?? false);

  /// Whether it had to be submitted by [day] and wasn't. Only the first
  /// submission has to be in time.
  bool isDueBy(DateTime day) =>
      isOpen && submittedAt == null && !(deadline?.isAfter(day) ?? true);

  /// The form has a field for the reason for a delay. Also after the Lead
  /// sent a late task back.
  bool get asksLateReason => lateReasonRequired || daysLate > 0;

  /// That field can't stay empty. The backend ignores an empty reason, so
  /// one that was given can only be replaced.
  bool get needsLateReason =>
      lateReasonRequired || (asksLateReason && lateReason != null);
}
