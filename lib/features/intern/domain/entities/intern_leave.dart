import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';

part 'intern_leave.freezed.dart';

/// Leave the signed-in intern asked for. Their Lead, or an admin, decides.
@freezed
abstract class InternLeave with _$InternLeave {
  const factory InternLeave({
    required String id,

    /// Both days, in India, are part of it.
    required DateTime firstDay,
    required DateTime lastDay,
    @Default('') String reason,

    /// Null for one the app doesn't know. The backend once had others:
    /// working from home was one.
    LeaveType? type,
    LeaveStatus? status,

    /// What whoever decided wrote about it.
    String? reviewNote,
    String? reviewedByName,
    DateTime? reviewedAt,

    /// The team whose Lead decides, or did: a request that still waits moves
    /// along to a new team. Null for leave from before there were teams.
    InternTeam? team,
    DateTime? createdAt,
  }) = _InternLeave;

  const InternLeave._();

  /// How many days it is; weekends count.
  int get days => daysBetween(firstDay, lastDay) + 1;

  /// Whether the intern can still take it back.
  bool get isPending => status == LeaveStatus.pending;

  /// Whether the intern doesn't work on [day] because of it. Like the
  /// backend, this leaves out the types there no longer are.
  bool givesOff(DateTime day) =>
      status == LeaveStatus.approved &&
      type != null &&
      !day.isBefore(firstDay) &&
      !day.isAfter(lastDay);
}
