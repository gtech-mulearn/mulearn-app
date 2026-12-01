import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_paths.dart';

/// The campus workspace endpoints (`api/dashboard/campus/urls.py`).
class CampusRemoteDataSource {
  const CampusRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> fetchSummary() async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(CampusPaths.homeSummary),
  );

  Future<Map<String, dynamic>> fetchDetails() async =>
      ApiEnvelope.unwrapObject(await _dio.get<dynamic>(CampusPaths.details));

  Future<Map<String, dynamic>> fetchWeeklyKarma() async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(CampusPaths.weeklyKarma),
      );

  Future<Map<String, dynamic>> fetchCircles(Map<String, Object> query) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(CampusPaths.circles, queryParameters: query),
      );

  Future<Map<String, dynamic>> fetchLeaderboard(
    String orgId,
    Map<String, Object> query,
  ) async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(
      CampusPaths.leaderboard(orgId),
      queryParameters: query,
    ),
  );

  Future<Response<dynamic>> setAlumni(String userId, {required bool alumni}) =>
      _dio.patch<dynamic>(
        CampusPaths.studentType(userId),
        data: {'is_alumni': alumni},
      );

  Future<Response<dynamic>> assignMentor(String muid) =>
      _dio.post<dynamic>(CampusPaths.assignMentor, data: {'muid': muid});

  Future<Map<String, dynamic>> fetchExecom() async =>
      ApiEnvelope.unwrapObject(await _dio.get<dynamic>(CampusPaths.execom));

  Future<Map<String, dynamic>> fetchExecomRoles() async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(CampusPaths.execomRoles),
      );

  Future<Map<String, dynamic>> searchExecom(String q) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(
          CampusPaths.execomSearch,
          queryParameters: {'q': q},
        ),
      );

  Future<Response<dynamic>> createExecomRole(String title) =>
      _dio.post<dynamic>(CampusPaths.execomRoles, data: {'role_title': title});

  Future<Response<dynamic>> addExecom(String muid, String roleTitle) =>
      _dio.post<dynamic>(
        CampusPaths.execom,
        data: {'muid': muid, 'role_title': roleTitle},
      );

  Future<Response<dynamic>> removeExecom(String id) =>
      _dio.delete<dynamic>(CampusPaths.execomMember(id));

  Future<Map<String, dynamic>> fetchOrgLinks(Map<String, Object> query) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(CampusPaths.orgLinks, queryParameters: query),
      );

  Future<Response<dynamic>> verifyOrgLink(String id) =>
      _dio.patch<dynamic>(CampusPaths.orgLink(id), data: {'verified': true});

  Future<Map<String, dynamic>> fetchPendingEvents() async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(
          CampusPaths.events,
          queryParameters: {
            'status': 'pending_campus_approval',
            'pageIndex': 1,
            'perPage': 50,
          },
        ),
      );

  Future<Map<String, dynamic>> fetchEventTypes() async =>
      ApiEnvelope.unwrapObject(await _dio.get<dynamic>(CampusPaths.eventTypes));

  Future<Map<String, dynamic>> fetchEvents(Map<String, Object> query) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(CampusPaths.events, queryParameters: query),
      );

  Future<Response<dynamic>> approveEvent(String id) => _dio.post<dynamic>(
    CampusPaths.eventApprove(id),
    data: <String, dynamic>{},
  );

  Future<Response<dynamic>> rejectEvent(String id, String reason) =>
      _dio.post<dynamic>(CampusPaths.eventReject(id), data: {'reason': reason});

  Future<List<dynamic>> fetchInvites() async =>
      ApiEnvelope.unwrapList(await _dio.get<dynamic>(CampusPaths.myInvites));

  Future<Response<dynamic>> acceptInvite(String eventId, String id) =>
      _dio.post<dynamic>(
        CampusPaths.inviteAccept(eventId, id),
        data: <String, dynamic>{},
      );

  Future<Response<dynamic>> rejectInvite(
    String eventId,
    String id,
    String reason,
  ) => _dio.post<dynamic>(
    CampusPaths.inviteReject(eventId, id),
    data: {'reason': reason},
  );

  /// `{data, pagination}`.
  Future<Map<String, dynamic>> fetchStudentActivity(
    String muid,
    Map<String, Object> query,
  ) async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(
      CampusPaths.studentActivity(muid),
      queryParameters: query,
    ),
  );

  /// `{data, pagination}`.
  Future<Map<String, dynamic>> fetchStudents(Map<String, Object> query) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(CampusPaths.students, queryParameters: query),
      );
}
