import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_application_form.dart';
import 'package:mulearn_app/features/mentor/domain/entities/task_request_status.dart';

part 'mentor_task.freezed.dart';

/// A task the mentor proposed. The backend lists all of theirs together, also
/// the ones they proposed as an IG Lead or for a company; a company's has no
/// group. It gives the group, type and level by name only.
@freezed
abstract class MentorTask with _$MentorTask {
  const factory MentorTask({
    required String id,
    required String title,
    required String hashtag,
    required TaskRequestStatus status,
    String? description,
    int? karma,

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

    /// Learners can do it. An approved task can be switched off later.
    @Default(false) bool active,
  }) = _MentorTask;
}

/// One page of the mentor's tasks, with the total the backend reports.
typedef MentorTaskPage = ({List<MentorTask> items, bool hasNext, int count});
