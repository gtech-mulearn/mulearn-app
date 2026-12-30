import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_application_form.dart';
import 'package:mulearn_app/features/mentor/domain/entities/task_request_status.dart';

part 'mentor_task.freezed.dart';

/// A task the mentor proposed. The backend lists all of theirs together, also
/// the ones they proposed as an IG Lead or for a company; a company's may
/// have no group. It gives the group, type and level by name only.
@freezed
abstract class MentorTask with _$MentorTask {
  const factory MentorTask({
    required String id,
    required String title,
    required String hashtag,
    required TaskRequestStatus status,
    String? description,
    int? karma,

    /// Added to [karma] for work posted on Discord before [bonusUntil].
    int? bonusKarma,
    DateTime? bonusUntil,

    /// The appraiser decides how much karma the work gets; [karma] and the
    /// bonus don't count.
    @Default(false) bool variableKarma,

    /// How many times one learner can earn it. The Discord bot reads -1 as
    /// no limit.
    @Default(1) int usageCount,
    String? interestGroup,
    String? type,
    String? level,
    @Default(<MentorChoice>[]) List<MentorChoice> skills,

    /// What the reviewer wrote when they rejected it or asked for changes.
    String? reviewerNote,
    DateTime? createdAt,
    DateTime? reviewedAt,

    /// Learners can earn it. Staff can switch an approved task off, and one
    /// that isn't approved on.
    @Default(false) bool active,
  }) = _MentorTask;

  const MentorTask._();

  /// Approved, but learners can't earn it now.
  bool get isSwitchedOff => status == TaskRequestStatus.approved && !active;

  /// Learners can earn it, though it isn't approved.
  bool get isSwitchedOn =>
      active &&
      status != TaskRequestStatus.approved &&
      status != TaskRequestStatus.unknown;

  /// Its review, or whether learners can earn it, changed since [earlier]
  /// was loaded.
  bool hasMovedOnSince(MentorTask earlier) =>
      status != earlier.status ||
      reviewerNote != earlier.reviewerNote ||
      active != earlier.active;
}

/// One page of the mentor's tasks, with the total the backend reports.
typedef MentorTaskPage = ({List<MentorTask> items, bool hasNext, int count});
