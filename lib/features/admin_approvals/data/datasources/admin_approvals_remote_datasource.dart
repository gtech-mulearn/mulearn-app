import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';

/// The Approvals inbox's endpoints: the envelope's `response` for reads,
/// a checked envelope for writes (the inbox says its own "Request
/// approved", so their messages aren't used).
class AdminApprovalsRemoteDataSource {
  const AdminApprovalsRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> fetch(
    String path,
    Map<String, Object> query,
  ) async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(path, queryParameters: query),
  );

  Future<void> patch(String path, Map<String, Object?> body) async =>
      ApiEnvelope.unwrapMessage(await _dio.patch<dynamic>(path, data: body));

  Future<void> post(String path, Map<String, Object?> body) async =>
      ApiEnvelope.unwrapMessage(await _dio.post<dynamic>(path, data: body));

  Future<void> delete(String path) async =>
      ApiEnvelope.unwrapMessage(await _dio.delete<dynamic>(path));
}
