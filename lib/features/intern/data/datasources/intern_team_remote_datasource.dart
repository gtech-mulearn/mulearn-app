import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_paths.dart';

/// Raw calls for the team an intern works in; the repository maps the
/// payloads.
class InternTeamRemoteDataSource {
  const InternTeamRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> fetchMembers(Map<String, Object> query) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(
          InternPaths.teamMembers,
          queryParameters: query,
        ),
      );
}
