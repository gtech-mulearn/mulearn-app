import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_filter.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_submission.dart';

/// The signed-in intern's tasks. Throws an `ApiException` on failure.
abstract interface class InternTasksRepository {
  /// One page of the tasks [filter] lets through, newest first, from every
  /// team the intern was in. The count can be too high: for a status it
  /// includes tasks whose title has the word in it, and for the submitted
  /// ones it is that of all.
  Future<InternPage<InternTask>> list({
    required int pageIndex,
    required InternTaskFilter filter,
  });

  /// One task. An `ApiException` of the kind `notFound` when it was deleted
  /// or belongs to someone else.
  Future<InternTask> get(String id);

  /// Marks an open task as [InternTaskStatus.inProgress] or
  /// [InternTaskStatus.onHold].
  Future<void> setStatus(String id, InternTaskStatus status);

  /// Hands the task in; the Lead checks it next.
  Future<void> submit(String id, TaskSubmission submission);

  /// Replaces what was handed in, as long as the Lead hasn't verified it.
  Future<void> editSubmission(String id, TaskSubmission submission);
}
