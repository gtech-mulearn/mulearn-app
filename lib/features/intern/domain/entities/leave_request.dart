import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';

part 'leave_request.freezed.dart';

/// Leave to ask for.
@freezed
abstract class LeaveRequest with _$LeaveRequest {
  const factory LeaveRequest({
    required LeaveType type,
    required DateTime firstDay,
    required DateTime lastDay,
    required String reason,
  }) = _LeaveRequest;

  const LeaveRequest._();

  /// The backend's names of the fields.
  static const typeField = 'leave_type';
  static const firstDayField = 'start_date';
  static const lastDayField = 'end_date';
  static const reasonField = 'reason';

  /// The backend's name for the days as a whole.
  static const daysField = 'date_range';

  /// The backend's limits: how many days at most, and how far back and
  /// ahead of today they can be.
  static const maxDays = 30;
  static const maxDaysBack = 30;
  static const maxDaysAhead = 90;

  /// The days leave can be asked for.
  static ({DateTime first, DateTime last}) window(DateTime today) =>
      (first: addDays(today, -maxDaysBack), last: addDays(today, maxDaysAhead));

  /// The latest day on which leave from [firstDay] can end.
  static DateTime latestEnd(DateTime firstDay, DateTime today) {
    final longest = addDays(firstDay, maxDays - 1);
    final (first: _, :last) = window(today);
    return longest.isBefore(last) ? longest : last;
  }

  /// Whether [leave] is this request, saved: the backend took it, but its
  /// answer got lost on the way.
  bool isSavedAs(InternLeave leave) =>
      leave.type == type &&
      leave.firstDay == firstDay &&
      leave.lastDay == lastDay &&
      leave.reason.trim() == reason.trim() &&
      (leave.isPending || leave.status == LeaveStatus.approved);
}
