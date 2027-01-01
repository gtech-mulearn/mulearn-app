import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';
import 'package:mulearn_app/features/mentor/domain/entities/task_request_status.dart';

/// What the reviewer wrote when they sent a task back. Nothing when there is
/// no such note.
class ReviewerNoteCard extends StatelessWidget {
  const ReviewerNoteCard({required this.task, super.key});

  final MentorTask task;

  /// What the note is about; null when [task] has none to act on.
  static String? headingFor(MentorTask task) => switch (task.status) {
    _ when task.reviewerNote == null => null,
    TaskRequestStatus.changesRequested => 'What to change',
    TaskRequestStatus.rejected => 'Why it was rejected',
    _ => null,
  };

  @override
  Widget build(BuildContext context) {
    final heading = headingFor(task);
    if (heading == null) return const SizedBox.shrink();
    final mu = context.mu;
    return MuSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(heading, style: mu.text.label),
          const SizedBox(height: 2),
          Text(task.reviewerNote ?? '', style: mu.text.body),
          if (task.reviewedAt case final reviewed?) ...[
            const SizedBox(height: MuSpacing.space2),
            Text(
              'Reviewed ${formatDate(reviewed.toLocal())}',
              style: mu.text.caption,
            ),
          ],
        ],
      ),
    );
  }
}
