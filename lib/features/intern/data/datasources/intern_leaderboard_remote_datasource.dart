import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_paths.dart';

/// Raw calls for the board of all interns; the repository maps the payloads.
class InternLeaderboardRemoteDataSource {
  const InternLeaderboardRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> fetchBoard(Map<String, Object> query) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(
          InternPaths.leaderboard,
          queryParameters: query,
        ),
      );

  Future<Map<String, dynamic>> fetchOwnRank() async =>
      ApiEnvelope.unwrapObject(await _dio.get<dynamic>(InternPaths.ownRank));
}
