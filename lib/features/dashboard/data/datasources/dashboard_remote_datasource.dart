import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_paths.dart';
import 'package:mulearn_app/core/network/paging.dart';

/// Raw Dio calls for the home dashboard's endpoints, returning the
/// unwrapped `response` payload. DTO parsing happens in the repository.
class DashboardRemoteDataSource {
  const DashboardRemoteDataSource(this._dio);

  final Dio _dio;

  /// Weekly Twitches' Office Hours (`api/dashboard/media_content/urls.py`).
  static const _officeHours = '/api/v1/dashboard/media-content/office-hours/';

  /// `GET /api/v1/dashboard/events/featured/` — items live under
  /// `response.data`, a `pagination` sibling key sits alongside it.
  /// `GET mentor/overview/` — Home reads only the upcoming-session counts.
  Future<Map<String, dynamic>> fetchMentorOverview() async =>
      ApiEnvelope.unwrapObject(await _dio.get<dynamic>(MentorPaths.overview));

  /// `GET campus/home-summary/` — Home reads the campus and its first stat.
  Future<Map<String, dynamic>> fetchCampusSummary() async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(CampusPaths.homeSummary),
      );

  /// `GET intern/overview/status/`: Home reads the team and the karma.
  Future<Map<String, dynamic>> fetchInternStatus() async =>
      ApiEnvelope.unwrapObject(await _dio.get<dynamic>(InternPaths.status));

  Future<Map<String, dynamic>> fetchLearnerSummary() async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(ApiPaths.learnerSummary),
      );

  Future<List<dynamic>> fetchFeaturedEvents() async {
    final response = await _dio.get<dynamic>(ApiPaths.featuredEvents);
    final payload = ApiEnvelope.unwrapObject(response);
    return payload['data'] as List<dynamic>;
  }

  /// `GET events/`: events the viewer may see that haven't ended. The
  /// server already puts their own college's first.
  Future<List<dynamic>> fetchUpcomingEvents({int perPage = 20}) async => _rows(
    await _dio.get<dynamic>(
      ApiPaths.events,
      queryParameters: PageIndexPaging.query(1, perPage: perPage),
    ),
  );

  /// `GET media-content/office-hours/`: today's and upcoming episodes,
  /// soonest first, each tagged with its interest groups.
  Future<List<dynamic>> fetchUpcomingOfficeHours({int perPage = 20}) async =>
      _rows(
        await _dio.get<dynamic>(
          _officeHours,
          queryParameters: {
            ...PageIndexPaging.query(1, perPage: perPage),
            'status': 'upcoming,ongoing',
            'sortBy': 'date',
          },
        ),
      );

  /// `GET ig/list/`: every group with its cluster (`category`). The server
  /// lets it be cached for ten minutes.
  Future<List<dynamic>> fetchInterestGroups() async {
    final payload = ApiEnvelope.unwrapObject(
      await _dio.get<dynamic>(ApiPaths.interestGroupsList),
    );
    return payload['interestGroup'] as List<dynamic>? ?? const [];
  }

  static List<dynamic> _rows(Response<dynamic> response) =>
      ApiEnvelope.unwrapObject(response)['data'] as List<dynamic>? ?? const [];
}
