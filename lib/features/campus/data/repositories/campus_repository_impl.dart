import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';
import 'package:mulearn_app/features/campus/data/datasources/campus_remote_datasource.dart';
import 'package:mulearn_app/features/campus/data/dtos/approval_dtos.dart';
import 'package:mulearn_app/features/campus/data/dtos/campus_dtos.dart';
import 'package:mulearn_app/features/campus/domain/entities/approvals.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_event.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_groups.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_summary.dart';
import 'package:mulearn_app/features/campus/domain/entities/execom.dart';
import 'package:mulearn_app/features/campus/domain/entities/student_activity.dart';
import 'package:mulearn_app/features/campus/domain/repositories/campus_repository.dart';

class CampusRepositoryImpl implements CampusRepository {
  const CampusRepositoryImpl(this._remote);

  final CampusRemoteDataSource _remote;

  @override
  Future<CampusSummary> getSummary() =>
      _guard(() async => parseCampusSummary(await _remote.fetchSummary()));

  @override
  Future<CampusDetails> getDetails() =>
      _guard(() async => parseCampusDetails(await _remote.fetchDetails()));

  @override
  Future<List<KarmaDay>> getWeeklyKarma() =>
      _guard(() async => parseWeeklyKarma(await _remote.fetchWeeklyKarma()));

  @override
  Future<StudentPage> getStudents({
    required int pageIndex,
    String search = '',
    String sortBy = '-karma',
    bool? alumni,
    int perPage = 20,
  }) => _guard(() async {
    final body = await _remote.fetchStudents({
      ...PageIndexPaging.query(pageIndex, perPage: perPage),
      'sortBy': sortBy,
      if (search.trim().isNotEmpty) 'search': search.trim(),
      if (alumni != null) 'is_alumni': alumni ? 'true' : 'false',
    });
    final page = PageIndexPaging.parse(
      body['pagination'] as Map<String, dynamic>?,
    );
    final items = parseEachOrReport(
      body['data'] as List<dynamic>? ?? const [],
      (json) => CampusStudentDto.fromJson(json).toDomain(),
      what: 'CampusStudentDto',
    );
    return (items: items, hasNext: page.hasNext, count: page.count);
  });

  @override
  Future<StudentPage> getLeaderboard({
    required String orgId,
    required int pageIndex,
    String search = '',
    String sortBy = '-karma',
    bool? alumni,
    int perPage = 20,
  }) => _guard(() async {
    final body = await _remote.fetchLeaderboard(orgId, {
      ...PageIndexPaging.query(pageIndex, perPage: perPage),
      'sortBy': sortBy,
      if (search.trim().isNotEmpty) 'search': search.trim(),
      if (alumni != null) 'is_alumni': alumni ? 'true' : 'false',
    });
    final page = PageIndexPaging.parse(
      body['pagination'] as Map<String, dynamic>?,
    );
    final items = parseEachOrReport(
      body['data'] as List<dynamic>? ?? const [],
      (json) => CampusStudentDto.fromJson(json).toDomain(),
      what: 'CampusStudentDto',
    );
    return (items: items, hasNext: page.hasNext, count: page.count);
  });

  @override
  Future<String> setAlumni(String userId, {required bool alumni}) => _guard(
    () async => _message(await _remote.setAlumni(userId, alumni: alumni)),
  );

  @override
  Future<String> nominateMentor(String muid) =>
      _guard(() async => _message(await _remote.assignMentor(muid)));

  @override
  Future<List<ExecomMember>> getExecom() => _guard(
    () async => _rows(
      (await _remote.fetchExecom())['data'],
      parseExecomMember,
      'ExecomMember',
    ),
  );

  @override
  Future<List<String>> getExecomRoles() => _guard(() async {
    final data = (await _remote.fetchExecomRoles())['data'];
    return [
      if (data is List)
        for (final t in data)
          if (t is String && t.trim().isNotEmpty) t.trim(),
    ];
  });

  @override
  Future<List<ExecomCandidate>> searchExecom(String query) => _guard(
    () async => _rows(
      (await _remote.searchExecom(query.trim()))['data'],
      parseExecomCandidate,
      'ExecomCandidate',
    ),
  );

  @override
  Future<String> createExecomRole(String title) =>
      _guard(() async => _message(await _remote.createExecomRole(title)));

  @override
  Future<String> addExecom(String muid, String roleTitle) =>
      _guard(() async => _message(await _remote.addExecom(muid, roleTitle)));

  @override
  Future<String> removeExecom(String id) =>
      _guard(() async => _message(await _remote.removeExecom(id)));

  Map<String, Object> _listQuery(int pageIndex, String search) => {
    ...PageIndexPaging.query(pageIndex),
    'sortBy': '-member_count',
    if (search.trim().isNotEmpty) 'search': search.trim(),
  };

  @override
  Future<({List<CampusCircle> items, bool hasNext})> getCircles({
    required int pageIndex,
    String search = '',
  }) => _guard(() async {
    final body = await _remote.fetchCircles(_listQuery(pageIndex, search));
    final items = parseEachOrReport(
      body['data'] as List<dynamic>? ?? const [],
      (json) => CampusCircleDto.fromJson(json).toDomain(),
      what: 'CampusCircleDto',
    );
    return (
      items: items,
      hasNext: PageIndexPaging.parse(
        body['pagination'] as Map<String, dynamic>?,
      ).hasNext,
    );
  });

  @override
  Future<({List<StudentActivity> items, bool hasNext})> getStudentActivity(
    String muid, {
    required int pageIndex,
  }) => _guard(() async {
    final body = await _remote.fetchStudentActivity(
      muid,
      PageIndexPaging.query(pageIndex),
    );
    final items = parseEachOrReport(
      body['data'] as List<dynamic>? ?? const [],
      (json) => StudentActivityDto.fromJson(json).toDomain(),
      what: 'StudentActivityDto',
    );
    return (
      items: items,
      hasNext: PageIndexPaging.parse(
        body['pagination'] as Map<String, dynamic>?,
      ).hasNext,
    );
  });

  List<T> _rows<T>(
    Object? data,
    T Function(Map<String, dynamic>) parse,
    String what,
  ) => parseEachOrReport(data is List ? data : const [], parse, what: what);

  String _message(Response<dynamic> response) =>
      ApiEnvelope.unwrapMessage(response) ?? '';

  @override
  Future<OrgLinkPage> getOrgLinks({
    required int pageIndex,
    String search = '',
    int perPage = 20,
  }) => _guard(() async {
    final body = await _remote.fetchOrgLinks({
      ...PageIndexPaging.query(pageIndex, perPage: perPage),
      // Oldest first: whoever has waited longest is verified first.
      'sortBy': 'created_at',
      if (search.trim().isNotEmpty) 'search': search.trim(),
    });
    final page = PageIndexPaging.parse(
      body['pagination'] as Map<String, dynamic>?,
    );
    final items = _rows(
      body['data'],
      (j) => OrgLinkRequestDto.fromJson(j).toDomain(),
      'OrgLinkRequestDto',
    );
    return (items: items, hasNext: page.hasNext, count: page.count);
  });

  @override
  Future<String> verifyOrgLink(String id) =>
      _guard(() async => _message(await _remote.verifyOrgLink(id)));

  @override
  Future<List<EventTypeOption>> getEventTypes() => _guard(() async {
    final types = (await _remote.fetchEventTypes())['event_type'];
    return [
      if (types is List)
        for (final t in types)
          if (t is Map && t['value'] is String && t['label'] is String)
            (value: t['value'] as String, label: t['label'] as String),
    ];
  });

  @override
  Future<CampusEventPage> getEvents({
    required int pageIndex,
    required CampusEventFilter filter,
  }) => _guard(() async {
    String day(DateTime d) =>
        '${d.year}-${'${d.month}'.padLeft(2, '0')}-${'${d.day}'.padLeft(2, '0')}';
    final body = await _remote.fetchEvents({
      ...PageIndexPaging.query(pageIndex),
      // The backend has no default order, so pages could repeat or skip
      // events; latest start first, as an organiser looks back and ahead.
      'sortBy': '-start_datetime',
      if (filter.status.query != null) 'status': filter.status.query!,
      if (filter.type != null) 'event_type': filter.type!,
      if (filter.day != null) ...{
        'date_from': day(filter.day!),
        'date_to': day(filter.day!),
      },
    });
    final page = PageIndexPaging.parse(
      body['pagination'] as Map<String, dynamic>?,
    );
    final items = _rows(
      body['data'],
      (j) => CampusEventDto.fromJson(j).toDomain(),
      'CampusEventDto',
    );
    return (items: items, hasNext: page.hasNext, count: page.count);
  });

  @override
  Future<List<PendingCampusEvent>> getPendingEvents() => _guard(
    () async => _rows(
      (await _remote.fetchPendingEvents())['data'],
      (j) => PendingCampusEventDto.fromJson(j).toDomain(),
      'PendingCampusEventDto',
    ),
  );

  @override
  Future<String> approveEvent(String id) =>
      _guard(() async => _message(await _remote.approveEvent(id)));

  @override
  Future<String> rejectEvent(String id, String reason) =>
      _guard(() async => _message(await _remote.rejectEvent(id, reason)));

  @override
  Future<List<CollabInvite>> getInvites() => _guard(
    () async => _rows(
      await _remote.fetchInvites(),
      (j) => CollabInviteDto.fromJson(j).toDomain(),
      'CollabInviteDto',
    ),
  );

  @override
  Future<String> acceptInvite(String eventId, String id) =>
      _guard(() async => _message(await _remote.acceptInvite(eventId, id)));

  @override
  Future<String> rejectInvite(String eventId, String id, String reason) =>
      _guard(
        () async => _message(await _remote.rejectInvite(eventId, id, reason)),
      );

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
