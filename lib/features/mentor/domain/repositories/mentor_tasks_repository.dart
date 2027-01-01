import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_choices.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_draft.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_filter.dart';
import 'package:mulearn_app/features/mentor/domain/entities/task_request_status.dart';

/// The tasks a mentor proposed. A reviewer, usually an Admin, decides on
/// each.
abstract class MentorTasksRepository {
  /// Their own tasks matching [filter], newest first.
  Future<MentorTaskPage> list({
    required int pageIndex,
    required MentorTaskFilter filter,
  });

  /// How many tasks they proposed, or how many of those have [status].
  Future<int> count([TaskRequestStatus? status]);

  Future<MentorTask> get(String id);

  /// What a task's group, type, level and skills are picked from.
  Future<MentorTaskChoices> choices();

  /// Sends a new task for approval and returns the backend's message. The
  /// backend doesn't say the new task's id.
  Future<String> propose(MentorTaskDraft draft);

  /// Sends what differs from [before], the task as it was. That puts the
  /// task back in review.
  Future<String> update(
    String id,
    MentorTaskDraft draft, {
    required MentorTaskDraft before,
  });

  /// Only a task that still waits for approval can be deleted.
  Future<String> delete(String id);
}
