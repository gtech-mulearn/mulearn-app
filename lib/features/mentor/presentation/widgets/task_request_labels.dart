import 'package:flutter/widgets.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';
import 'package:mulearn_app/features/mentor/domain/entities/task_request_status.dart';

/// How a proposed task's status reads; empty for one this app doesn't know.
String taskRequestStatusLabel(TaskRequestStatus status) => switch (status) {
  TaskRequestStatus.pending => 'Awaiting approval',
  TaskRequestStatus.changesRequested => 'Changes requested',
  TaskRequestStatus.rejected => 'Rejected',
  TaskRequestStatus.approved => 'Approved',
  TaskRequestStatus.unknown => '',
};

/// [task]'s status in words. It adds whether learners can earn the task when
/// the status suggests otherwise.
String taskRequestLabel(MentorTask task) {
  final status = taskRequestStatusLabel(task.status);
  if (task.isSwitchedOff) return '$status, inactive';
  return task.isSwitchedOn ? '$status, live' : status;
}

/// The icon of [task]'s status, and its colour in a row and in a pill.
({IconData icon, MuFeedTone tone, MuPillTone pill}) taskRequestLook(
  MentorTask task,
) => switch (task.status) {
  TaskRequestStatus.pending => (
    icon: LucideIcons.clock,
    tone: MuFeedTone.pending,
    pill: MuPillTone.warning,
  ),
  TaskRequestStatus.changesRequested => (
    icon: LucideIcons.pencil,
    tone: MuFeedTone.problem,
    pill: MuPillTone.danger,
  ),
  TaskRequestStatus.rejected => (
    icon: LucideIcons.x,
    tone: MuFeedTone.problem,
    pill: MuPillTone.danger,
  ),
  TaskRequestStatus.approved when !task.isSwitchedOff => (
    icon: LucideIcons.check,
    tone: MuFeedTone.done,
    pill: MuPillTone.success,
  ),
  TaskRequestStatus.approved => (
    icon: LucideIcons.pause,
    tone: MuFeedTone.neutral,
    pill: MuPillTone.neutral,
  ),
  TaskRequestStatus.unknown => (
    icon: LucideIcons.hash,
    tone: MuFeedTone.neutral,
    pill: MuPillTone.neutral,
  ),
};
