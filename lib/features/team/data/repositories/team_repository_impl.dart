import 'package:dio/dio.dart';
import 'package:mulearn_app/core/models/reference_option.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';
import 'package:mulearn_app/features/team/data/datasources/team_remote_datasource.dart';
import 'package:mulearn_app/features/team/data/dtos/activity_entry_dto.dart';
import 'package:mulearn_app/features/team/data/dtos/announcement_dto.dart';
import 'package:mulearn_app/features/team/data/dtos/push_campaign_dto.dart';
import 'package:mulearn_app/features/team/data/dtos/push_stats_dto.dart';
import 'package:mulearn_app/features/team/data/dtos/push_test_result_dto.dart';
import 'package:mulearn_app/features/team/domain/entities/activity_entry.dart';
import 'package:mulearn_app/features/team/domain/entities/announcement.dart';
import 'package:mulearn_app/features/team/domain/entities/announcement_filter.dart';
import 'package:mulearn_app/features/team/domain/entities/campaign_draft.dart';
import 'package:mulearn_app/features/team/domain/entities/push_campaign.dart';
import 'package:mulearn_app/features/team/domain/entities/push_stats.dart';
import 'package:mulearn_app/features/team/domain/entities/push_test_result.dart';
import 'package:mulearn_app/features/team/domain/repositories/team_repository.dart';

class TeamRepositoryImpl implements TeamRepository {
  const TeamRepositoryImpl(this._remote);

  final TeamRemoteDataSource _remote;

  @override
  Future<AnnouncementPage> announcements(
    int page, {
    AnnouncementFilter filter = noAnnouncementFilter,
  }) => _guard(() async {
    final state = filter.state;
    final source = filter.source;
    final body = await _remote.fetchBroadcasts(
      page,
      search: filter.search.isEmpty ? null : filter.search,
      status: state?.name,
      source: source == null ? null : AnnouncementDto.sourceValue(source),
    );
    final info = PagePaging.parse(body);
    final items = parseEachOrReport(
      body['results'] as List<dynamic>? ?? const [],
      (json) => AnnouncementDto.fromJson(json).toDomain(),
      what: 'AnnouncementDto',
    );
    return (items: items, hasNext: info.hasNext, total: info.count);
  });

  @override
  Future<void> sendToEveryone({
    required String title,
    required String description,
    String? redirectUrl,
    int? expiresInDays,
  }) => _guard(
    () => _remote.sendToEveryone({
      'title': title,
      'description': description,
      if (redirectUrl != null) 'redirect_url': redirectUrl,
      if (expiresInDays != null) 'expires_in_days': expiresInDays,
    }),
  );

  @override
  Future<Announcement> updateAnnouncement(
    String id, {
    String? title,
    String? description,
    String? url,
    DateTime? expiresAt,
  }) => _guard(() async {
    final row = await _remote.updateBroadcast(id, {
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (url != null) 'url': url,
      if (expiresAt != null) 'expires_at': expiresAt.toUtc().toIso8601String(),
    });
    return AnnouncementDto.fromJson(row).toDomain();
  });

  @override
  Future<void> deleteAnnouncement(String id) =>
      _guard(() => _remote.deleteBroadcast(id));

  @override
  Future<void> deleteAllAnnouncements() => _guard(_remote.deleteAllBroadcasts);

  @override
  Future<List<PushCampaign>> campaigns() => _guard(() async {
    final body = await _remote.fetchCampaigns();
    return parseEachOrReport(
      body['campaigns'] as List<dynamic>? ?? const [],
      (json) => PushCampaignDto.fromJson(json).toDomain(),
      what: 'PushCampaignDto',
    );
  });

  @override
  Future<PushCampaign?> campaign(String id) async {
    try {
      final body = await _remote.fetchCampaign(id);
      final row = body['campaign'];
      if (row is! Map<String, dynamic>) return null;
      return PushCampaignDto.fromJson(row).toDomain();
    } on DioException catch (e) {
      // The body says 400 on this backend's failures; the HTTP status is
      // the one that tells "no such campaign" apart.
      if (e.response?.statusCode == 404) return null;
      throw ApiException.fromDioException(e);
    }
  }

  @override
  Future<PushCampaign> createCampaign(CampaignDraft draft) => _guard(() async {
    final scheduledAt = draft.scheduledAt;
    final row = await _remote.createCampaign({
      'title': draft.title,
      'body': draft.body,
      'route': draft.route,
      'audience': {'type': draft.audienceType.name, 'ids': draft.audienceIds},
      if (scheduledAt != null)
        'scheduled_at': scheduledAt.toUtc().toIso8601String(),
      'respect_quiet_hours': draft.respectQuietHours,
    });
    return PushCampaignDto.fromJson(row).toDomain();
  });

  @override
  Future<void> campaignAction(String id, CampaignAction action) =>
      _guard(() => _remote.campaignAction(id, action.name));

  @override
  Future<PushTestResult> sendTestPush({
    required String title,
    required String body,
    String? route,
  }) async {
    try {
      return await _guard(() async {
        final result = await _remote.sendTestPush({
          'title': title,
          'body': body,
          'route': route,
        });
        return PushTestResultDto.fromJson(result).toDomain();
      });
    } on ApiException catch (e) {
      throw _plainTestFailure(e);
    }
  }

  @override
  Future<PushStats> pushStats(int days) => _guard(
    () async => parsePushStats(await _remote.fetchPushStats(days), days: days),
  );

  @override
  Future<ActivityPage> activity(
    int pageIndex, {
    String? action,
    String? actor,
    String? from,
    String? to,
  }) => _guard(() async {
    final body = await _remote.fetchActivity(
      pageIndex,
      action: action,
      actor: actor,
      from: from,
      to: to,
    );
    final items = parseEachOrReport(
      body['data'] as List<dynamic>? ?? const [],
      (json) => ActivityEntryDto.fromJson(json).toDomain(),
      what: 'ActivityEntryDto',
    );
    final info = PageIndexPaging.parse(
      body['pagination'] as Map<String, dynamic>?,
    );
    return (items: items, hasNext: info.hasNext);
  });

  @override
  Future<List<ReferenceOption>> roles() => _guard(
    () async =>
        _options((await _remote.fetchRoles())['roles'], titleKey: 'title'),
  );

  @override
  Future<List<ReferenceOption>> interestGroups() => _guard(
    () async => _options(
      (await _remote.fetchInterestGroups())['interestGroup'],
      titleKey: 'name',
    ),
  );

  @override
  Future<List<ReferenceOption>> searchColleges(String query) {
    final term = query.trim();
    if (term.length < 2) return Future.value(const []);
    return _guard(
      () async => _options(
        (await _remote.searchColleges(term))['data'],
        titleKey: 'title',
      ),
    );
  }

  @override
  Future<PeoplePage> searchPeople(
    String query, {
    int pageIndex = 1,
    String? after,
  }) => _guard(() async {
    final body = await _remote.searchPeople(
      query.trim(),
      pageIndex: pageIndex,
      after: after,
    );
    final pagination = body['pagination'];
    return (
      items: _options(body['options'], titleKey: 'label'),
      hasNext: pagination is Map && pagination['hasNext'] == true,
      nextCursor: pagination is Map
          ? pagination['nextCursor'] as String?
          : null,
    );
  });

  static List<ReferenceOption> _options(
    Object? rows, {
    required String titleKey,
  }) => [
    if (rows is List)
      for (final row in rows.whereType<Map<String, dynamic>>())
        if (row['id'] != null && row[titleKey] != null)
          ReferenceOption(id: '${row['id']}', title: '${row[titleKey]}'),
  ];

  /// Why a test push reached no phone, in the backend's own sentences.
  /// Current backends send one sentence per cause, which passes through.
  /// Older ones say "register this account on a phone first" whatever the
  /// cause and append the raw delivery result, a Python dict
  /// (`… first ({'sent': 0, …}).`); the cause is read from that dict.
  static ApiException _plainTestFailure(ApiException e) {
    final raw = e.message;
    final cut = raw.indexOf(' ({');
    if (cut < 0) return e;
    final result = raw.substring(cut);
    int count(String key) =>
        int.tryParse(
          RegExp("'$key': (\\d+)").firstMatch(result)?.group(1) ?? '',
        ) ??
        0;
    final retryAfter = count('retry_after');
    final message = count('skipped_disabled') > 0
        ? 'Pushes are paused for everyone. Turn them back on in Push '
              'settings, then send the test again.'
        : retryAfter > 0
        ? "This minute's sending limit is used up. Try again in "
              '$retryAfter seconds.'
        : count('no_device') == 0 && count('failed') > 0
        ? 'Firebase refused the push to your phone. Try again, or sign in '
              'to the app again on the phone to refresh it.'
        : '${raw.substring(0, cut)}.';
    return ApiException(
      message: message,
      statusCode: e.statusCode,
      fieldErrors: e.fieldErrors,
      isNetworkError: e.isNetworkError,
      kind: e.kind,
    );
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
