import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_paths.dart';

/// Raw calls for an intern's monthly reviews; the repository maps the
/// payloads.
class ReviewsRemoteDataSource {
  const ReviewsRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> fetchPrefill() async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(InternPaths.reviewPrefill),
  );

  Future<Map<String, dynamic>> fetchPage(Map<String, Object> query) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(InternPaths.reviews, queryParameters: query),
      );

  Future<Map<String, dynamic>> fetchOne(String id) async =>
      ApiEnvelope.unwrapObject(await _dio.get<dynamic>(InternPaths.review(id)));

  Future<void> create(Map<String, Object?> body) =>
      _dio.post<dynamic>(InternPaths.reviews, data: body);

  Future<void> change(String id, Map<String, Object?> body) =>
      _dio.patch<dynamic>(InternPaths.review(id), data: body);
}
