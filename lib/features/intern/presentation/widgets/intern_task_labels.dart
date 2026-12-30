import 'package:flutter/widgets.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_state.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_complexity.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_rating.dart';

/// Where a task is, in words.
String taskStateLabel(InternTaskState state) => switch (state) {
  InternTaskState.notStarted => 'Not started',
  InternTaskState.inProgress => 'In progress',
  InternTaskState.onHold => 'On hold',
  InternTaskState.overdue => 'Overdue',
  InternTaskState.sentBack => 'Sent back by your Lead',
  InternTaskState.waitingForLead => 'Waiting for your Lead',
  InternTaskState.returned => 'Returned by the Appraiser',
  InternTaskState.waitingForAppraisal => 'Waiting for appraisal',
  InternTaskState.appraised => 'Appraised',
  InternTaskState.verified => 'Verified',
};

/// The icon of a task's state, and its colour in a row and in a pill. Null
/// is a state the app doesn't know.
({IconData icon, MuFeedTone tone, MuPillTone pill}) taskStateLook(
  InternTaskState? state,
) => switch (state) {
  InternTaskState.notStarted || null => (
    icon: LucideIcons.circle,
    tone: MuFeedTone.neutral,
    pill: MuPillTone.neutral,
  ),
  InternTaskState.inProgress => (
    icon: LucideIcons.playCircle,
    tone: MuFeedTone.event,
    pill: MuPillTone.cobalt,
  ),
  InternTaskState.onHold => (
    icon: LucideIcons.pauseCircle,
    tone: MuFeedTone.neutral,
    pill: MuPillTone.neutral,
  ),
  InternTaskState.overdue => (
    icon: LucideIcons.alertCircle,
    tone: MuFeedTone.problem,
    pill: MuPillTone.danger,
  ),
  InternTaskState.sentBack => (
    icon: LucideIcons.undo2,
    tone: MuFeedTone.problem,
    pill: MuPillTone.danger,
  ),
  InternTaskState.waitingForLead || InternTaskState.waitingForAppraisal => (
    icon: LucideIcons.clock,
    tone: MuFeedTone.pending,
    pill: MuPillTone.warning,
  ),
  InternTaskState.returned => (
    icon: LucideIcons.undo2,
    tone: MuFeedTone.pending,
    pill: MuPillTone.warning,
  ),
  InternTaskState.appraised || InternTaskState.verified => (
    icon: LucideIcons.checkCircle2,
    tone: MuFeedTone.done,
    pill: MuPillTone.success,
  ),
};

/// What happens next with [task], or what it needs. Null when its state says
/// it all.
String? taskNextStep(InternTask task) => switch (task.state) {
  InternTaskState.sentBack =>
    'Change what your Lead asks for, then submit it again.',
  InternTaskState.waitingForLead =>
    'Your Lead checks it next. Until they verify it, you can change what you '
        'submitted.',
  InternTaskState.returned =>
    'The Appraiser sent it back to your Lead, who looks at it again. Until '
        'they verify it, you can change what you submitted.',
  InternTaskState.waitingForAppraisal => switch (task.pendingKarma) {
    final karma? when karma > 0 =>
      'Your Lead verified it. If the Appraiser agrees, it brings about '
          '${countOf(karma, 'karma', 'karma')}.',
    _ => 'Your Lead verified it. The Appraiser decides its karma next.',
  },
  _ when task.lateReasonRequired =>
    'The deadline has passed. You can still submit it, with a reason for the '
        'delay.',
  InternTaskState.overdue =>
    'The deadline has passed. You can still submit it.',
  _ => null,
};

/// A status as the list's filters name it.
String taskStatusLabel(InternTaskStatus status) => switch (status) {
  InternTaskStatus.notStarted => 'Not started',
  InternTaskStatus.inProgress => 'In progress',
  InternTaskStatus.onHold => 'On hold',
  InternTaskStatus.overdue => 'Overdue',
  InternTaskStatus.waitingForReview => 'In review',
  InternTaskStatus.completed => 'Completed',
};

String taskComplexityLabel(TaskComplexity complexity) => switch (complexity) {
  TaskComplexity.low => 'Low',
  TaskComplexity.medium => 'Medium',
  TaskComplexity.high => 'High',
  TaskComplexity.critical => 'Critical',
};

String taskRatingLabel(TaskRating rating) => switch (rating) {
  TaskRating.needsImprovement => 'Needs improvement',
  TaskRating.good => 'Good',
  TaskRating.excellent => 'Excellent',
};

/// "Due today", "Due Fri 2 Jan", "Was due yesterday".
String taskDueLabel(DateTime deadline, DateTime today) {
  final days = daysBetween(today, deadline);
  final day = switch (days) {
    0 => 'today',
    1 => 'tomorrow',
    -1 => 'yesterday',
    _ => formatDayNear(deadline, today),
  };
  return days < 0 ? 'Was due $day' : 'Due $day';
}
