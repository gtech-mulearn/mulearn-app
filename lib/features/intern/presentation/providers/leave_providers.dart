import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paged_rows.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/intern/data/intern_repositories.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_request.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';
import 'package:mulearn_app/features/intern/domain/repositories/leave_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'leave_providers.g.dart';

/// What the intern asked for, page by page, the latest request first.
@Riverpod(retry: noRetry)
class InternLeavesController extends _$InternLeavesController
    with PagedRowsNotifier<InternLeave> {
  @override
  Future<PagedRows<InternLeave>> build() {
    ref
      ..keepRecent()
      ..watch(leaveRepositoryProvider);
    return loadRows();
  }

  @override
  Future<InternPage<InternLeave>> fetchPage(int pageIndex) =>
      ref.read(leaveRepositoryProvider).list(pageIndex: pageIndex);

  @override
  Object idOf(InternLeave row) => row.id;
}

/// One request, fresh from the backend.
@Riverpod(retry: noRetry)
Future<InternLeave> internLeave(Ref ref, String id) =>
    ref.watch(leaveRepositoryProvider).get(id);

/// How many days of each type were approved so far.
@Riverpod(retry: noRetry)
Future<Map<LeaveType, int>> leaveDaysApproved(Ref ref) {
  ref.keepRecent();
  return ref.watch(leaveRepositoryProvider).daysApproved();
}

/// The approved leave: days without a timesheet.
@Riverpod(retry: noRetry)
Future<List<InternLeave>> approvedLeave(Ref ref) {
  ref
    ..keepRecent()
    ..watch(indiaTodayProvider);
  return ref.watch(leaveRepositoryProvider).approved();
}

/// Asks for leave and takes requests back. What shows them loads again
/// afterwards, even if the screen closed meanwhile (keep-alive), and also
/// after a failure: the backend can have done it before its answer got lost.
/// Errors are thrown to the caller, which shows them.
@riverpod
class LeaveActions extends _$LeaveActions {
  @override
  void build() {}

  /// Loads everything about leave again.
  void reload() => ref
    ..invalidate(internLeavesControllerProvider)
    ..invalidate(internLeaveProvider)
    ..invalidate(leaveDaysApprovedProvider)
    ..invalidate(approvedLeaveProvider);

  /// Asks for leave.
  Future<void> request(LeaveRequest request) => _run((leave) async {
    try {
      await leave.request(request);
    } on ApiException catch (e) {
      // Some of the days were asked for already. That can have been this very
      // request, with only its answer lost.
      final overlaps = e.fieldErrors.containsKey(LeaveRequest.daysField);
      if (!overlaps || !await _isSaved(leave, request)) rethrow;
    }
  });

  /// Whether [request] is among the latest ones the backend has. Not if that
  /// can't be found out.
  static Future<bool> _isSaved(
    LeaveRepository leave,
    LeaveRequest request,
  ) async {
    try {
      final latest = await leave.list(pageIndex: 1);
      return latest.items.any(request.isSavedAs);
    } on ApiException {
      return false;
    }
  }

  /// Takes a request back.
  Future<void> cancel(String id) => _run((leave) async {
    try {
      await leave.cancel(id);
    } on ApiException catch (e) {
      // It isn't pending. It can be cancelled already, with only the answer
      // lost.
      if (e.statusCode != 400) rethrow;
      final now = await leave.get(id);
      if (now.status != LeaveStatus.cancelled) rethrow;
    }
  });

  Future<void> _run(Future<void> Function(LeaveRepository leave) call) async {
    final link = ref.keepAlive();
    try {
      await call(ref.read(leaveRepositoryProvider));
    } finally {
      if (ref.mounted) reload();
      link.close();
    }
  }
}
