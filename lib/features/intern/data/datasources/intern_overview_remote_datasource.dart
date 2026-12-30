import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_paths.dart';

/// Raw calls for where an intern stands; the repository maps the payloads.
class InternOverviewRemoteDataSource {
  const InternOverviewRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> fetchStatus() async =>
      ApiEnvelope.unwrapObject(await _dio.get<dynamic>(InternPaths.status));
}
