import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';

part 'intern_task_filter.freezed.dart';

/// What the list of an intern's tasks shows. The backend looks for one word,
/// in the title and in the status, so it is a status or a text, never both.
@freezed
sealed class InternTaskFilter with _$InternTaskFilter {
  const factory InternTaskFilter.all() = AllInternTasks;

  const factory InternTaskFilter.withStatus(InternTaskStatus status) =
      InternTasksWithStatus;

  const factory InternTaskFilter.matching(String text) = InternTasksMatching;

  /// Those handed in, wherever they are now.
  const factory InternTaskFilter.submitted() = SubmittedInternTasks;
}
