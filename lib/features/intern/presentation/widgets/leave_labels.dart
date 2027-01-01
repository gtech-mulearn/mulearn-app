import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/status_look.dart';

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

/// What became of a request, in words. It names nobody: the Lead decides, or
/// an admin, or for a Lead's own request another Lead.
String leaveStatusLabel(LeaveStatus status) => switch (status) {
  LeaveStatus.pending => 'Waiting for approval',
  LeaveStatus.approved => 'Approved',
  LeaveStatus.rejected => 'Not approved',
  LeaveStatus.cancelled => 'Cancelled',
};

/// Null is a status the app doesn't know.
StatusLook leaveStatusLook(LeaveStatus? status) => switch (status) {
  LeaveStatus.pending => waitingLook,
  LeaveStatus.approved => approvedLook,
  LeaveStatus.rejected => refusedLook,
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
        'Your Lead or an admin decides on it. You can cancel it until then.',
      LeaveStatus.approved when !leave.lastDay.isBefore(today) =>
        'Approved leave can’t be cancelled. Tell your Lead or an admin if '
            'your plans change.',
      _ => null,
    };

/// "Approved so far: 2 days casual, 1 day sick." The list can also have
/// approved requests of a type that doesn't count, like working from home.
String leaveApprovedLabel(Map<LeaveType, int> days) {
  final parts = [
    for (final type in LeaveType.values)
      if (days[type] ?? 0 case final days when days > 0)
        '${countOf(days, 'day')} ${leaveTypeLabel(type).toLowerCase()}',
  ];
  return parts.isEmpty
      ? 'No days off approved so far.'
      : 'Approved so far: ${parts.join(', ')}.';
}
