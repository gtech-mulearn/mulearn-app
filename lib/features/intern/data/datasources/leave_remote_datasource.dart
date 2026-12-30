import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_paths.dart';

/// Raw calls for an intern's leave; the repository maps the payloads.
class LeaveRemoteDataSource {
  const LeaveRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> fetchPage(Map<String, Object> query) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(InternPaths.leave, queryParameters: query),
      );

  Future<Map<String, dynamic>> fetchOne(String id) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(InternPaths.leaveRequest(id)),
      );

  Future<Map<String, dynamic>> fetchBalance() async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(InternPaths.leaveBalance),
  );

  Future<void> create(Map<String, Object> body) =>
      _dio.post<dynamic>(InternPaths.leave, data: body);

  Future<void> change(String id, Map<String, Object> body) =>
      _dio.patch<dynamic>(InternPaths.leaveRequest(id), data: body);
}
