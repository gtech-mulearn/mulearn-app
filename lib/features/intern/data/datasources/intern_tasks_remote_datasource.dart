import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_paths.dart';

/// Raw calls for an intern's tasks; the repository maps the payloads.
class InternTasksRemoteDataSource {
  const InternTasksRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> fetchPage(Map<String, Object> query) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(InternPaths.tasks, queryParameters: query),
      );

  Future<Map<String, dynamic>> fetchOne(String id) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(InternPaths.taskDetail(id)),
      );

  Future<void> change(String id, Map<String, Object> body) =>
      _dio.patch<dynamic>(InternPaths.task(id), data: body);
}
