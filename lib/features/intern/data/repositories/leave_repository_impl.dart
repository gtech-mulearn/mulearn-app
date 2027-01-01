import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/data/datasources/leave_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_leave_dto.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_calls.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_request.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';
import 'package:mulearn_app/features/intern/domain/repositories/leave_repository.dart';

class LeaveRepositoryImpl implements LeaveRepository {
  const LeaveRepositoryImpl(this._remote);

  final LeaveRemoteDataSource _remote;

  @override
  Future<InternPage<InternLeave>> list({required int pageIndex}) =>
      _page(PageIndexPaging.query(pageIndex));

  @override
  Future<InternLeave> get(String id) => internItem(
    () async => InternLeaveDto.fromJson(await _remote.fetchOne(id)).toDomain(),
  );

  @override
  Future<List<InternLeave>> approved() async {
    // More than an internship can have.
    final page = await _page({
      ...PageIndexPaging.query(1, perPage: 100),
      'search': LeaveStatus.approved.wire,
    });
    // The search also looks in the type.
    return [
      for (final leave in page.items)
        if (leave.status == LeaveStatus.approved) leave,
    ];
  }

  Future<InternPage<InternLeave>> _page(Map<String, Object> query) =>
      internCall(
        () async => internPage(
          await _remote.fetchPage({
            ...query,
            // Without one, rows can move between pages.
            'sortBy': '-created_at',
          }),
          (json) => InternLeaveDto.fromJson(json).toDomain(),
          what: 'leave request',
        ),
      );

  @override
  Future<Map<LeaveType, int>> daysApproved() async {
    final balance = await internCall(_remote.fetchBalance);
    return {
      for (final type in LeaveType.values)
        type: switch (balance[type.wire]) {
          {'used': final used} => intOrNull(used) ?? 0,
          _ => 0,
        },
    };
  }

  @override
  Future<void> request(LeaveRequest request) => internCall(
    // The backend counts the days itself.
    () => _remote.create({
      LeaveRequest.typeField: request.type.wire,
      LeaveRequest.firstDayField: isoDay(request.firstDay),
      LeaveRequest.lastDayField: isoDay(request.lastDay),
      LeaveRequest.reasonField: request.reason.trim(),
    }),
  );

  @override
  Future<void> cancel(String id) =>
      internCall(() => _remote.change(id, const {'action': 'cancel'}));
}
