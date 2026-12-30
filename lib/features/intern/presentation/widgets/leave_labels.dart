import 'package:flutter/widgets.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';

String leaveTypeLabel(LeaveType type) => switch (type) {
  LeaveType.casual => 'Casual',
  LeaveType.sick => 'Sick',
  LeaveType.emergency => 'Emergency',
};

/// When to choose [type].
String leaveTypeMeaning(LeaveType type) => switch (type) {
  LeaveType.casual => 'For personal reasons.',
  LeaveType.sick => 'For when you’re ill or recovering.',
  LeaveType.emergency => 'For something urgent you couldn’t plan.',
};

/// "Casual leave"; just "Leave" for a type the app doesn't know.
String leaveTitle(LeaveType? type) =>
    type == null ? 'Leave' : '${leaveTypeLabel(type)} leave';

/// "11–12 Jan 2027 · 2 days".
String leaveDaysLabel(InternLeave leave) =>
    '${formatDays(leave.firstDay, leave.lastDay)} · '
    '${countOf(leave.days, 'day')}';

/// What became of a request, in words.
String leaveStatusLabel(LeaveStatus status) => switch (status) {
  LeaveStatus.pending => 'Waiting for your Lead',
  LeaveStatus.approved => 'Approved',
  LeaveStatus.rejected => 'Not approved',
  LeaveStatus.cancelled => 'Cancelled',
};

/// The icon of a status, and its colour in a row and in a pill. Null is a
/// status the app doesn't know.
({IconData icon, MuFeedTone tone, MuPillTone pill}) leaveStatusLook(
  LeaveStatus? status,
) => switch (status) {
  LeaveStatus.pending => (
    icon: LucideIcons.clock,
    tone: MuFeedTone.pending,
    pill: MuPillTone.warning,
  ),
  LeaveStatus.approved => (
    icon: LucideIcons.checkCircle2,
    tone: MuFeedTone.done,
    pill: MuPillTone.success,
  ),
  LeaveStatus.rejected => (
    icon: LucideIcons.xCircle,
    tone: MuFeedTone.problem,
    pill: MuPillTone.danger,
  ),
  LeaveStatus.cancelled || null => (
    icon: LucideIcons.ban,
    tone: MuFeedTone.neutral,
    pill: MuPillTone.neutral,
  ),
};

/// What the intern can still expect or do. Null when the status says it all.
String? leaveNextStep(InternLeave leave, DateTime today) =>
    switch (leave.status) {
      LeaveStatus.pending =>
        'Your Lead decides on it. You can cancel it until then.',
      LeaveStatus.approved when !leave.lastDay.isBefore(today) =>
        'Approved leave can’t be cancelled. Tell your Lead if your plans '
            'change.',
      _ => null,
    };

/// "Approved so far: 2 days casual, 1 day sick."
String leaveApprovedLabel(Map<LeaveType, int> days) {
  final parts = [
    for (final type in LeaveType.values)
      if (days[type] ?? 0 case final days when days > 0)
        '${countOf(days, 'day')} ${leaveTypeLabel(type).toLowerCase()}',
  ];
  return parts.isEmpty
      ? 'No approved leave so far.'
      : 'Approved so far: ${parts.join(', ')}.';
}
