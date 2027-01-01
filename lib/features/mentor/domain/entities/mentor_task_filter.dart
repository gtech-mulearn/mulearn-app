import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/mentor/domain/entities/task_request_status.dart';

part 'mentor_task_filter.freezed.dart';

/// What the list of a mentor's tasks shows: all of them, or one [status].
@freezed
abstract class MentorTaskFilter with _$MentorTaskFilter {
  const factory MentorTaskFilter({
    @Default('') String search,
    TaskRequestStatus? status,
  }) = _MentorTaskFilter;

  const MentorTaskFilter._();

  /// Nothing narrows the list.
  bool get isEmpty => search.trim().isEmpty && status == null;
}
