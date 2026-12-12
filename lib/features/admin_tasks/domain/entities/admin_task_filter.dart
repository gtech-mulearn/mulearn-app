import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_task_filter.freezed.dart';

/// Who made a task: the backend's `task_source` filter
/// (`_apply_task_source_filter` in `api/dashboard/task/dash_task_view.py`).
enum TaskSource {
  /// Made by the platform team (no requester).
  platform('platform'),

  /// Submitted by a verified company.
  company('company'),

  /// Submitted by an approved IG mentor.
  igMentor('ig_mentor'),

  /// Submitted by an approved campus mentor.
  campusMentor('campus_mentor');

  const TaskSource(this.query);

  /// The `task_source` value.
  final String query;
}

/// Which tasks the list shows. The backend has a list for each:
/// `task/`, `task/active/` and `task/inactive/`.
enum TaskStatusFilter { all, active, inactive }

/// What the task list asks for. There is no interest-group filter: the
/// backend's task lists take none (the search covers IG names).
@freezed
abstract class AdminTaskFilter with _$AdminTaskFilter {
  const factory AdminTaskFilter({
    @Default('') String search,
    @Default(TaskStatusFilter.all) TaskStatusFilter status,
    TaskSource? source,
  }) = _AdminTaskFilter;

  const AdminTaskFilter._();

  /// Nothing narrows the list.
  bool get isEmpty =>
      search.isEmpty && status == TaskStatusFilter.all && source == null;
}
