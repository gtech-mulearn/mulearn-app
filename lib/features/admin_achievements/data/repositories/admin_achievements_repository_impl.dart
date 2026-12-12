import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';
import 'package:mulearn_app/features/admin_achievements/data/datasources/admin_achievements_remote_datasource.dart';
import 'package:mulearn_app/features/admin_achievements/data/dtos/admin_achievement_dto.dart';
import 'package:mulearn_app/features/admin_achievements/data/dtos/issued_achievement_dto.dart';
import 'package:mulearn_app/features/admin_achievements/domain/entities/admin_achievement.dart';
import 'package:mulearn_app/features/admin_achievements/domain/entities/issued_achievement.dart';
import 'package:mulearn_app/features/admin_achievements/domain/repositories/admin_achievements_repository.dart';

class AdminAchievementsRepositoryImpl implements AdminAchievementsRepository {
  const AdminAchievementsRepositoryImpl(this._remote);

  final AdminAchievementsRemoteDataSource _remote;

  @override
  Future<List<AdminAchievement>> catalogue() => _guard(
    () async => parseEachOrReport(
      await _remote.fetchCatalogue(),
      (json) => AdminAchievementDto.fromJson(json).toDomain(),
      what: 'AdminAchievementDto',
    ),
  );

  @override
  Future<IssuedAchievementPage> issued({required int pageIndex}) =>
      _guard(() async {
        final body = await _remote.fetchIssuedLog(pageIndex: pageIndex);
        final items = parseEachOrReport(
          body['data'] as List<dynamic>? ?? const [],
          (json) => IssuedAchievementDto.fromJson(json).toDomain(),
          what: 'IssuedAchievementDto',
        );
        final info = PageIndexPaging.parse(
          body['pagination'] as Map<String, dynamic>?,
        );
        return (items: items, hasNext: info.hasNext, count: info.count);
      });

  @override
  Future<void> award({required String muid, required String achievementId}) =>
      _guard(() => _remote.award(muid: muid, achievementId: achievementId));

  /// The log has the achievement's name but revoke needs its id, so this
  /// looks the name up in the catalogue first (names are unique).
  @override
  Future<void> revoke(IssuedAchievement entry, {required String reason}) =>
      _guard(() async {
        final achievements = await catalogue();
        final achievement = achievements
            .where((a) => a.name == entry.achievementName)
            .firstOrNull;
        if (achievement == null) {
          throw const ApiException(
            message:
                "Couldn't find this achievement. Pull to refresh and try "
                'again.',
          );
        }
        await _remote.revoke(
          muid: entry.muid,
          achievementId: achievement.id,
          reason: reason,
        );
      });

  /// Runs [body], turning Dio failures into [ApiException]s.
  static Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
