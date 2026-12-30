import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_request.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';

/// The signed-in intern's leave. Throws an `ApiException` on failure.
abstract interface class LeaveRepository {
  /// What the intern asked for, the latest request first, from every team
  /// they were in.
  Future<InternPage<InternLeave>> list({required int pageIndex});

  /// One request. An `ApiException` of the kind `notFound` when there is no
  /// such one, or it belongs to someone else.
  Future<InternLeave> get(String id);

  /// The approved leave, the latest request first.
  Future<List<InternLeave>> approved();

  /// How many days of each type were approved so far. There is no limit to
  /// them.
  Future<Map<LeaveType, int>> daysApproved();

  /// Asks the Lead for leave. An `ApiException` about
  /// [LeaveRequest.daysField] when some of the days were asked for already.
  Future<void> request(LeaveRequest request);

  /// Takes a request back, as long as nobody has decided on it.
  Future<void> cancel(String id);
}
