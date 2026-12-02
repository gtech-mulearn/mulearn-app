import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_paths.dart';

/// Raw Dio calls for `/api/v1/push/admin/*`.
class PushAdminRemoteDataSource {
  const PushAdminRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<dynamic>> fetchCampaigns() async {
    final response = await _dio.get<dynamic>(PushPaths.adminCampaigns);
    final body = ApiEnvelope.unwrapObject(response);
    return body['campaigns'] as List<dynamic>? ?? const [];
  }

  Future<Map<String, dynamic>> createCampaign(Map<String, Object?> data) async {
    final response = await _dio.post<dynamic>(
      PushPaths.adminCampaigns,
      data: data,
    );
    return ApiEnvelope.unwrapObject(response);
  }

  Future<void> campaignAction(String id, String action) async {
    final response = await _dio.post<dynamic>(
      PushPaths.adminCampaignAction(id, action),
      data: const <String, Object?>{},
    );
    ApiEnvelope.unwrapMessage(response);
  }

  Future<Map<String, dynamic>> sendTestPush(Map<String, Object?> data) async {
    final response = await _dio.post<dynamic>(PushPaths.adminTest, data: data);
    return ApiEnvelope.unwrapObject(response);
  }

  Future<Map<String, dynamic>> fetchConfig() async {
    final response = await _dio.get<dynamic>(PushPaths.adminConfig);
    return ApiEnvelope.unwrapObject(response);
  }

  Future<Map<String, dynamic>> updateConfig(Map<String, Object?> patch) async {
    final response = await _dio.patch<dynamic>(
      PushPaths.adminConfig,
      data: patch,
    );
    return ApiEnvelope.unwrapObject(response);
  }

  Future<Map<String, dynamic>> fetchStats({int days = 14}) async {
    final response = await _dio.get<dynamic>(
      PushPaths.adminStats,
      queryParameters: {'days': days},
    );
    return ApiEnvelope.unwrapObject(response);
  }

  Future<Map<String, dynamic>> fetchAudienceOptions(
    String type, {
    String search = '',
    int pageIndex = 1,
    int perPage = 25,
    String? after,
  }) async {
    final trimmed = search.trim();
    final trimmedAfter = after?.trim();
    final response = await _dio.get<dynamic>(
      PushPaths.adminAudienceOptions,
      queryParameters: {
        'type': type,
        'pageIndex': pageIndex,
        'perPage': perPage,
        if (trimmed.isNotEmpty) 'search': trimmed,
        if (trimmedAfter != null && trimmedAfter.isNotEmpty)
          'after': trimmedAfter,
      },
    );
    return ApiEnvelope.unwrapObject(response);
  }
}
