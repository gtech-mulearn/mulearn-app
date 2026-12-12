import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task_filter.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/task_changes.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/task_choices.dart';

/// Tasks for the Admin tool. Admins, Fellows and Associates have the same
/// rights on every call here (the backend's checks on `dev`).
abstract class AdminTasksRepository {
  /// Tasks matching [filter], newest first.
  Future<AdminTaskPage> list({
    required int pageIndex,
    required AdminTaskFilter filter,
  });

  Future<AdminTask> get(String id);

  /// The interest groups, types and levels a task can be given.
  Future<TaskChoices> choices();

  /// Saves only what [changes] holds.
  Future<void> update(String id, TaskChanges changes);

  /// Lists the task for members again, or takes it off their list.
  Future<void> setActive(String id, {required bool active});
}
