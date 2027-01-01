import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_state.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_complexity.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_rating.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/status_look.dart';

/// Where a task is, in words. Those for the Lead's part name nobody: an admin
/// can do it, too, and for a Lead's own task someone else has to.
String taskStateLabel(InternTaskState state) => switch (state) {
  InternTaskState.notStarted => 'Not started',
  InternTaskState.inProgress => 'In progress',
  InternTaskState.onHold => 'On hold',
  InternTaskState.overdue => 'Overdue',
  InternTaskState.sentBack => 'Sent back',
  InternTaskState.waitingForLead => 'Waiting for review',
  InternTaskState.returned => 'Returned by the Appraiser',
  InternTaskState.waitingForAppraisal => 'Waiting for appraisal',
  InternTaskState.appraised => 'Appraised',
  InternTaskState.verified => 'Verified',
};

/// Null is a state the app doesn't know.
StatusLook taskStateLook(InternTaskState? state) => switch (state) {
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
  InternTaskState.waitingForLead ||
  InternTaskState.waitingForAppraisal => waitingLook,
  InternTaskState.returned => (
    icon: LucideIcons.undo2,
    tone: MuFeedTone.pending,
    pill: MuPillTone.warning,
  ),
  InternTaskState.appraised || InternTaskState.verified => approvedLook,
};

/// What happens next with [task], or what it needs. Null when its state says
/// it all.
String? taskNextStep(InternTask task) => switch (task.state) {
  InternTaskState.sentBack =>
    'Change what was asked for, then submit it again.',
  InternTaskState.waitingForLead =>
    'Your Lead or an admin checks it next. Until it’s verified, you can '
        'change what you submitted.',
  InternTaskState.returned =>
    'The Appraiser sent it back, so it’s checked again. Until it’s '
        'verified, you can change what you submitted.',
  InternTaskState.waitingForAppraisal => switch (task.pendingKarma) {
    final karma? when karma > 0 =>
      'It’s verified. If the Appraiser agrees, you earn about '
          '${countOf(karma, 'karma', 'karma')}.',
    _ => 'It’s verified. The Appraiser decides its karma next.',
  },
  _ when task.lateReasonRequired =>
    'The deadline has passed. You can still submit it, with a reason for the '
        'delay.',
  InternTaskState.overdue =>
    'The deadline has passed. You can still submit it.',
  _ => null,
};

/// What the workspace's home says about [tasks]: the most pressing of what is
/// up to the intern, in the words of the list. Null when nothing is.
String? tasksDueLabel(Iterable<InternTask> tasks, DateTime today) {
  final states = {for (final task in tasks) task.state};
  for (final pressing in [
    // The first to say, since nobody tells the intern that it happened.
    InternTaskState.sentBack,
    InternTaskState.overdue,
  ]) {
    if (states.contains(pressing)) return taskStateLabel(pressing);
  }
  // Also what is late, but not overdue: the backend calls it that from the
  // next night on, and no longer once the intern goes on with it.
  final due = [
    for (final task in tasks)
      if (task.isDueBy(today)) ?task.deadline,
  ]..sort();
  return due.isEmpty ? null : formatDue(due.first, today);
}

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
