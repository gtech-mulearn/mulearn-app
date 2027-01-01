import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';

/// Thrown instead of saving an edit: the task is no longer as the form shows
/// it.
class MentorTaskChanged implements Exception {
  const MentorTaskChanged(this.now);

  /// The task as it is now.
  final MentorTask now;
}
