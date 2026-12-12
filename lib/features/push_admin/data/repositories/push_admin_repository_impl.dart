import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/push_admin/data/datasources/push_admin_remote_datasource.dart';
import 'package:mulearn_app/features/push_admin/data/dtos/push_admin_dtos.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';
import 'package:mulearn_app/features/push_admin/domain/repositories/push_admin_repository.dart';

class PushAdminRepositoryImpl implements PushAdminRepository {
  const PushAdminRepositoryImpl(this._remote);

  final PushAdminRemoteDataSource _remote;

  @override
  Future<PushAdminConfig> getConfig() =>
      _guard(() async => parsePushAdminConfig(await _remote.fetchConfig()));

  @override
  Future<PushAdminConfig> updateConfig(Map<String, Object?> patch) => _guard(
    () async => parsePushAdminConfig(await _remote.updateConfig(patch)),
  );

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
