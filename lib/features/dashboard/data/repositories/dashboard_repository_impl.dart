import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'package:mulearn_app/features/dashboard/data/dtos/featured_event_dto.dart';
import 'package:mulearn_app/features/dashboard/data/dtos/learner_summary_dto.dart';
import 'package:mulearn_app/features/dashboard/data/dtos/my_progress_summary_dto.dart';
import 'package:mulearn_app/features/dashboard/domain/entities/featured_event.dart';
import 'package:mulearn_app/features/dashboard/domain/entities/home_happening.dart';
import 'package:mulearn_app/features/dashboard/domain/entities/learner_summary.dart';
import 'package:mulearn_app/features/dashboard/domain/entities/my_progress_summary.dart';
import 'package:mulearn_app/features/dashboard/domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  const DashboardRepositoryImpl(this._remote);

  final DashboardRemoteDataSource _remote;

  @override
  Future<List<FeaturedEvent>> getFeaturedEvents() => _guard(() async {
    final items = await _remote.fetchFeaturedEvents();
    return items
        .cast<Map<String, dynamic>>()
        .map((json) => FeaturedEventDto.fromJson(json).toDomain())
        .toList();
  });

  static String? _str(Object? v) {
    if (v == null) return null;
    final s = '$v'.trim();
    return s.isEmpty ? null : s;
  }

  static Map<String, dynamic>? _map(Object? v) =>
      v is Map<String, dynamic> ? v : null;

  /// An events-list row (`EventListItemSerializer`); null when it has no id,
  /// title or start.
  static UpcomingEvent? parseEvent(Map<String, dynamic> json) {
    final id = _str(json['id']);
    final title = _str(json['title']);
    final starts = DateTime.tryParse(_str(json['start_datetime']) ?? '');
    if (id == null || title == null || starts == null) return null;
    final organizer = _map(json['organizer']);
    final ig = _map(organizer?['organiser_ig']);
    final campus = _map(organizer?['organiser_campus']);
    final venue = _map(json['venue']);
    return UpcomingEvent(
      id: id,
      title: title,
      startsAt: starts.toLocal(),
      scope: _str(json['scope']) ?? 'global',
      cluster: _str(json['event_scope'])?.toLowerCase(),
      organiserCampusId: _str(campus?['id']),
      organiserIgId: _str(ig?['id']),
      organiserIgName: _str(ig?['name']),
      place: _str(venue?['venue_type']) == 'online'
          ? 'Online'
          : _str(venue?['venue_city']),
    );
  }

  /// An Office Hours row (`OfficeHoursReadSerializer`): its date is
  /// `YYYY-MM-DD` or `DD/MM/YYYY` and its time `HH:mm[:ss]`, both local.
  /// With no usable time, only the day is kept (`hasTime` false).
  static UpcomingEpisode? parseEpisode(Map<String, dynamic> json) {
    final id = _str(json['id']);
    final title = _str(json['title']);
    final day = _day(_str(json['date']));
    if (id == null || title == null || day == null) return null;
    final time = RegExp(
      r'^(\d{1,2}):(\d{2})',
    ).firstMatch(_str(json['time']) ?? '');
    final hour = int.tryParse(time?.group(1) ?? '') ?? 0;
    final minute = int.tryParse(time?.group(2) ?? '') ?? 0;
    final hasTime = time != null && hour < 24 && minute < 60;
    final igs = json['interest_groups'];
    return UpcomingEpisode(
      id: id,
      title: title,
      startsAt: hasTime
          ? DateTime(day.year, day.month, day.day, hour, minute)
          : day,
      hasTime: hasTime,
      interestGroups: [
        if (igs is List)
          for (final g in igs) ?_str(g is Map ? g['name'] : g),
      ],
    );
  }

  static DateTime? _day(String? s) {
    if (s == null) return null;
    final iso = DateTime.tryParse(s);
    if (iso != null) return DateTime(iso.year, iso.month, iso.day);
    final m = RegExp(r'^(\d{1,2})/(\d{1,2})/(\d{4})$').firstMatch(s);
    if (m == null) return null;
    return DateTime(
      int.parse(m.group(3)!),
      int.parse(m.group(2)!),
      int.parse(m.group(1)!),
    );
  }

  @override
  Future<List<UpcomingEvent>> getUpcomingEvents() => _guard(
    () async => [
      for (final row in await _remote.fetchUpcomingEvents())
        if (row is Map<String, dynamic>) ?parseEvent(row),
    ],
  );

  @override
  Future<List<UpcomingEpisode>> getUpcomingOfficeHours() => _guard(
    () async => [
      for (final row in await _remote.fetchUpcomingOfficeHours())
        if (row is Map<String, dynamic>) ?parseEpisode(row),
    ],
  );

  @override
  Future<Map<String, String>> getIgClusters() => _guard(
    () async => {
      for (final row in await _remote.fetchInterestGroups())
        if (row is Map<String, dynamic> &&
            _str(row['id']) != null &&
            _str(row['category']) != null)
          _str(row['id'])!: _str(row['category'])!.toLowerCase(),
    },
  );

  @override
  MyProgressSummary summaryFromPayload(Map<String, dynamic> payload) =>
      MyProgressSummaryDto.fromJson(payload).toDomain();

  @override
  Future<LearnerSummary> getLearnerSummary() => _guard(
    () async => LearnerSummaryDto.fromJson(
      await _remote.fetchLearnerSummary(),
    ).toDomain(),
  );

  @override
  Future<int> getMentorUpcomingCount() => _guard(() async {
    final body = await _remote.fetchMentorOverview();
    var total = 0;
    for (final scope in body['scopes'] as List<dynamic>? ?? const []) {
      final metrics =
          (scope as Map<String, dynamic>)['metrics'] as Map<String, dynamic>?;
      total += (metrics?['upcoming_sessions'] as num?)?.toInt() ?? 0;
    }
    return total;
  });

  @override
  Future<({String code, String college, String? statLabel, num? statValue})>
  getCampusHeadline() => _guard(() async {
    final body = await _remote.fetchCampusSummary();
    final campus = body['campus'] as Map<String, dynamic>? ?? const {};
    final stats = body['stat_cards'] as List<dynamic>? ?? const [];
    final first = stats.isEmpty ? null : stats.first as Map<String, dynamic>;
    return (
      code: '${campus['campus_code'] ?? ''}',
      college: '${campus['college_name'] ?? ''}',
      statLabel: first?['label'] as String?,
      statValue: first?['value'] as num?,
    );
  });

  @override
  Future<({String team, int karma})> getInternHeadline() => _guard(() async {
    final body = await _remote.fetchInternStatus();
    return (
      team: _str(_map(body['team'])?['name']) ?? '',
      karma: (body['total_intern_karma'] as num?)?.toInt() ?? 0,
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
