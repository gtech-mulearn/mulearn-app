import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/features/admin_achievements/data/admin_achievement_paths.dart';

/// The achievement admin endpoints. Returns raw payloads; the repository
/// maps them.
class AdminAchievementsRemoteDataSource {
  const AdminAchievementsRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<dynamic>> fetchCatalogue() async => ApiEnvelope.unwrapList(
    await _dio.get<dynamic>(AdminAchievementPaths.list),
  );

  /// `{data, pagination}`, newest first. Never sends `search`: the backend
  /// searches a column that doesn't exist (`user_id__first_name`) and fails
  /// (mulearnbackend#3515).
  Future<Map<String, dynamic>> fetchIssuedLog({required int pageIndex}) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(
          AdminAchievementPaths.issuedLog,
          queryParameters: {
            ...PageIndexPaging.query(pageIndex),
            // Adds the backend's id tiebreak, so pages don't overlap.
            'sortBy': '-created_at',
          },
        ),
      );

  Future<void> award({
    required String muid,
    required String achievementId,
  }) async {
    ApiEnvelope.unwrapMessage(
      await _dio.post<dynamic>(
        AdminAchievementPaths.manualIssue,
        data: {'muid': muid, 'achievement_id': achievementId},
      ),
    );
  }

  Future<void> revoke({
    required String muid,
    required String achievementId,
    required String reason,
  }) async {
    ApiEnvelope.unwrapMessage(
      await _dio.post<dynamic>(
        AdminAchievementPaths.revoke,
        data: {'muid': muid, 'achievement_id': achievementId, 'reason': reason},
      ),
    );
  }
}
