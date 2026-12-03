import 'package:dio/dio.dart';
import 'package:mulearn_app/core/models/reference_option.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';
import 'package:mulearn_app/features/push_admin/data/datasources/push_admin_remote_datasource.dart';
import 'package:mulearn_app/features/push_admin/data/dtos/push_admin_dtos.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';
import 'package:mulearn_app/features/push_admin/domain/repositories/push_admin_repository.dart';

class PushAdminRepositoryImpl implements PushAdminRepository {
  const PushAdminRepositoryImpl(this._remote);

  final PushAdminRemoteDataSource _remote;

  @override
  Future<List<PushCampaign>> listCampaigns() => _guard(() async {
    final raw = await _remote.fetchCampaigns();
    return parseEachOrReport(
      raw,
      (json) => PushCampaignDto.fromJson(json).toDomain(),
      what: 'PushCampaignDto',
    );
  });

  @override
  Future<PushCampaign> createCampaign(PushCampaignInput input) =>
      _guard(() async {
        final route = input.route?.trim();
        final data = <String, Object?>{
          'title': input.title.trim(),
          'body': input.body.trim(),
          if (route != null && route.isNotEmpty) 'route': route,
          'audience': {
            'type': input.audience.type.name,
            'ids': input.audience.type == PushAudienceType.all
                ? const <String>[]
                : input.audience.ids,
          },
          if (input.scheduledAt != null)
            'scheduled_at': input.scheduledAt!.toUtc().toIso8601String(),
          'respect_quiet_hours': input.respectQuietHours,
        };
        final json = await _remote.createCampaign(data);
        return PushCampaignDto.fromJson(json).toDomain();
      });

  @override
  Future<void> sendCampaign(String id) =>
      _guard(() => _remote.campaignAction(id, 'send'));

  @override
  Future<void> cancelCampaign(String id) =>
      _guard(() => _remote.campaignAction(id, 'cancel'));

  @override
  Future<PushTestResult> sendTestPush(PushTestInput input) => _guard(() async {
    final route = input.route?.trim();
    final json = await _remote.sendTestPush({
      'title': input.title.trim(),
      'body': input.body.trim(),
      if (route != null && route.isNotEmpty) 'route': route,
    });
    return PushTestResultDto.fromJson(json).toDomain();
  });

  @override
  Future<PushAdminConfig> getConfig() =>
      _guard(() async => parsePushAdminConfig(await _remote.fetchConfig()));

  @override
  Future<PushAdminConfig> updateConfig(Map<String, Object?> patch) => _guard(
    () async => parsePushAdminConfig(await _remote.updateConfig(patch)),
  );

  @override
  Future<PushStats> getStats({int days = 14}) =>
      _guard(() async => parsePushStats(await _remote.fetchStats(days: days)));

  @override
  Future<PushAudiencePage> listAudienceOptions(
    PushAudienceType type, {
    String search = '',
    int pageIndex = 1,
    int perPage = 25,
    String? after,
  }) => _guard(() async {
    if (type == PushAudienceType.all) {
      return (
        items: const <ReferenceOption>[],
        hasNext: false,
        nextCursor: null,
      );
    }
    final body = await _remote.fetchAudienceOptions(
      type.name,
      search: search,
      pageIndex: pageIndex,
      perPage: perPage,
      after: after,
    );
    final raw = body['options'] as List<dynamic>? ?? const [];
    final pagination = body['pagination'] as Map<String, dynamic>?;
    return (
      items: [
        for (final row in raw.whereType<Map<String, dynamic>>())
          if (row['id'] != null && row['label'] != null)
            ReferenceOption(id: '${row['id']}', title: '${row['label']}'),
      ],
      hasNext: pagination?['hasNext'] as bool? ?? false,
      nextCursor: pagination?['nextCursor'] as String?,
    );
  });

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
