import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_paths.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/features/team/data/outreach_paths.dart';

/// Outreach's endpoints: announcements, push campaigns with their test push
/// and delivery stats, and the sent history. Returns raw payloads; the
/// repository maps them. Every call needs the Push Notifications capability
/// (a verified Admin, or a grant) except the three public pickers.
class TeamRemoteDataSource {
  const TeamRemoteDataSource(this._dio);

  final Dio _dio;

  /// `{count, page, page_size, results}`.
  /// Narrowed by [search] (title or message), [status] (`live` or
  /// `expired`) and [source] (`team`, `learning_circle`, `event`, `project`
  /// or `system`) when given.
  Future<Map<String, dynamic>> fetchBroadcasts(
    int page, {
    String? search,
    String? status,
    String? source,
  }) async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(
      TeamPaths.broadcasts,
      queryParameters: {
        ...PagePaging.query(page),
        'search': ?search,
        'status': ?status,
        'source': ?source,
      },
    ),
  );

  Future<void> sendToEveryone(Map<String, Object?> body) async =>
      ApiEnvelope.unwrapMessage(
        await _dio.post<dynamic>(TeamPaths.sendToEveryone, data: body),
      );

  /// The updated row.
  Future<Map<String, dynamic>> updateBroadcast(
    String id,
    Map<String, Object?> body,
  ) async => ApiEnvelope.unwrapObject(
    await _dio.patch<dynamic>(TeamPaths.broadcastUpdate(id), data: body),
  );

  Future<void> deleteBroadcast(String id) async => ApiEnvelope.unwrapMessage(
    await _dio.delete<dynamic>(TeamPaths.broadcastDelete(id)),
  );

  Future<void> deleteAllBroadcasts() async => ApiEnvelope.unwrapMessage(
    await _dio.delete<dynamic>(TeamPaths.broadcastDeleteAll),
  );

  /// `{campaigns: [...]}`.
  Future<Map<String, dynamic>> fetchCampaigns() async =>
      ApiEnvelope.unwrapObject(await _dio.get<dynamic>(TeamPaths.campaigns));

  /// `{campaign}`. Throws the raw `DioException` (HTTP 404 when there is
  /// no such campaign).
  Future<Map<String, dynamic>> fetchCampaign(String id) async =>
      ApiEnvelope.unwrapObject(await _dio.get<dynamic>(TeamPaths.campaign(id)));

  /// The saved campaign.
  Future<Map<String, dynamic>> createCampaign(
    Map<String, Object?> body,
  ) async => ApiEnvelope.unwrapObject(
    await _dio.post<dynamic>(TeamPaths.campaigns, data: body),
  );

  Future<void> campaignAction(String id, String action) async =>
      ApiEnvelope.unwrapMessage(
        await _dio.post<dynamic>(
          TeamPaths.campaignAction(id, action),
          data: <String, dynamic>{},
        ),
      );

  /// `{sent, failed, skipped, deferred, retry_after}`. A push that reached
  /// no phone comes back as an error.
  Future<Map<String, dynamic>> sendTestPush(Map<String, Object?> body) async =>
      ApiEnvelope.unwrapObject(
        await _dio.post<dynamic>(TeamPaths.testPush, data: body),
      );

  /// `{days, devices: {devices, users}, rows, variants}` for the last
  /// [days] (the backend keeps it within 1–90).
  Future<Map<String, dynamic>> fetchPushStats(int days) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(
          OutreachPaths.pushStats,
          queryParameters: {'days': days},
        ),
      );

  /// `{data, pagination}`.
  /// Narrowed by [action] (an action code), [actor] (who did it, by exact
  /// μID) and [from] and [to] (`YYYY-MM-DD`, UTC days, both included) when
  /// given.
  Future<Map<String, dynamic>> fetchActivity(
    int pageIndex, {
    String? action,
    String? actor,
    String? from,
    String? to,
  }) async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(
      TeamPaths.activityLog,
      queryParameters: {
        ...PageIndexPaging.query(pageIndex),
        if (action != null && action.isNotEmpty) 'action': action,
        if (actor != null && actor.isNotEmpty) 'actor': actor,
        'from': ?from,
        'to': ?to,
      },
    ),
  );

  Future<Map<String, dynamic>> fetchRoles() async =>
      ApiEnvelope.unwrapObject(await _dio.get<dynamic>(TeamPaths.roles));

  Future<Map<String, dynamic>> fetchInterestGroups() async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(TeamPaths.interestGroups),
      );

  Future<Map<String, dynamic>> searchColleges(String query) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(
          TeamPaths.colleges,
          queryParameters: {'search': query, 'perPage': 20},
        ),
      );

  /// One page of people by name or muid. [after] is the previous page's
  /// `nextCursor` (keyset paging).
  Future<Map<String, dynamic>> searchPeople(
    String query, {
    required int pageIndex,
    String? after,
  }) async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(
      TeamPaths.audienceOptions,
      queryParameters: {
        'type': 'muids',
        'pageIndex': pageIndex,
        'perPage': 25,
        if (query.isNotEmpty) 'search': query,
        if (after != null && after.isNotEmpty) 'after': after,
      },
    ),
  );
}
