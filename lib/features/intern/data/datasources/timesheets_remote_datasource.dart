import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_paths.dart';

/// Raw calls for an intern's timesheets; the repository maps the payloads.
class TimesheetsRemoteDataSource {
  const TimesheetsRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> fetchPage(Map<String, Object> query) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(InternPaths.timesheets, queryParameters: query),
      );

  Future<Map<String, dynamic>> fetchOne(String id) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(InternPaths.timesheet(id)),
      );

  Future<Map<String, dynamic>> fetchPrefill() async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(InternPaths.timesheetPrefill),
  );

  Future<void> create(Map<String, Object> body) =>
      _dio.post<dynamic>(InternPaths.timesheets, data: body);

  Future<void> change(String id, Map<String, Object?> body) =>
      _dio.patch<dynamic>(InternPaths.timesheet(id), data: body);
}
