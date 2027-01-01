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
import 'package:mulearn_app/features/intern/presentation/providers/reloading_actions.dart';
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

/// Asks for leave and takes requests back.
@riverpod
class LeaveActions extends _$LeaveActions with ReloadingActions {
  @override
  void build() {}

  /// Loads everything about leave again.
  @override
  void reload() => ref
    ..invalidate(internLeavesControllerProvider)
    ..invalidate(internLeaveProvider)
    ..invalidate(leaveDaysApprovedProvider)
    ..invalidate(approvedLeaveProvider);

  /// Asks for leave.
  Future<void> request(LeaveRequest request) {
    final leave = ref.read(leaveRepositoryProvider);
    return thenReload(
      () => leave.request(request),
      isDone: () async {
        final latest = await leave.list(pageIndex: 1);
        return latest.items.any(request.isSavedAs);
      },
    );
  }

  /// Takes a request back.
  Future<void> cancel(String id) {
    final leave = ref.read(leaveRepositoryProvider);
    return thenReload(
      () => leave.cancel(id),
      isDone: () async => (await leave.get(id)).status == LeaveStatus.cancelled,
    );
  }
}
