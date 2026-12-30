import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/web_link.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';

part 'task_submission.freezed.dart';

/// What an intern hands in for a task, as typed.
@freezed
abstract class TaskSubmission with _$TaskSubmission {
  const factory TaskSubmission({
    required String link,

    /// Why it is late; only a late task has one.
    @Default('') String lateReason,
  }) = _TaskSubmission;

  const TaskSubmission._();

  /// What [task] was submitted with, or has stored so far.
  factory TaskSubmission.of(InternTask task) => TaskSubmission(
    link: task.outputLink ?? '',
    lateReason: task.asksLateReason ? task.lateReason ?? '' : '',
  );

  /// The backend's limits.
  static const linkMax = 500;
  static const lateReasonMax = 1000;

  /// The backend's names of the fields, which [problems] uses.
  static const linkField = 'output_link';
  static const lateReasonField = 'late_reason';

  /// Without the spaces around what was typed.
  TaskSubmission get trimmed =>
      TaskSubmission(link: link.trim(), lateReason: lateReason.trim());

  /// What [task] doesn't accept, by field. The backend checks the same.
  Map<String, String> problemsFor(InternTask task) {
    final TaskSubmission(:link, :lateReason) = trimmed;
    return {
      if (link.isEmpty)
        linkField: 'Enter the link to your work.'
      else if (tryParseWebLink(link) == null)
        linkField:
            'Enter a full link that starts with https://, like '
            'https://github.com/…'
      else if (link.length > linkMax)
        linkField: 'A link can have at most $linkMax characters.',
      if (task.needsLateReason && lateReason.isEmpty)
        lateReasonField: 'Give a reason for the delay.'
      else if (task.asksLateReason && lateReason.length > lateReasonMax)
        lateReasonField: 'A reason can have at most $lateReasonMax characters.',
    };
  }
}
