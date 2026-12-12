import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/features/error_log/data/error_log_paths.dart';

/// Raw calls to `api/dashboard/error_log` ([ErrorLogPaths]). Reads only.
class ErrorLogRemoteDataSource {
  const ErrorLogRemoteDataSource(this._dio);

  final Dio _dio;

  /// The whole parsed log: the endpoint has no paging or limit
  /// (mulearnbackend#3516), so every entry in `error.log` comes back.
  Future<List<dynamic>> fetchEntries() async =>
      ApiEnvelope.unwrapList(await _dio.get<dynamic>(ErrorLogPaths.list));

  Future<Map<String, dynamic>> fetchGraph() async =>
      ApiEnvelope.unwrapObject(await _dio.get<dynamic>(ErrorLogPaths.graph));
}
