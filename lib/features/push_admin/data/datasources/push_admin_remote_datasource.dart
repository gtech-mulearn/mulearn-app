import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/features/push_admin/data/push_admin_paths.dart';

/// Raw Dio calls for the push engine's settings: reading needs the Push
/// Notifications capability, saving a verified Admin.
class PushAdminRemoteDataSource {
  const PushAdminRemoteDataSource(this._dio);

  final Dio _dio;

  /// `{configured, global, rules, types}`.
  Future<Map<String, dynamic>> fetchConfig() async {
    final response = await _dio.get<dynamic>(PushAdminPaths.config);
    return ApiEnvelope.unwrapObject(response);
  }

  /// Saves the sections in [patch] (`global`, `rules`, `types`) all or
  /// nothing, and returns the settings as [fetchConfig] does.
  Future<Map<String, dynamic>> updateConfig(Map<String, Object?> patch) async {
    final response = await _dio.patch<dynamic>(
      PushAdminPaths.config,
      data: patch,
    );
    return ApiEnvelope.unwrapObject(response);
  }
}
