import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_exception.dart';

/// Runs a repository's [call], turning Dio's failures into [ApiException]s.
Future<T> internCall<T>(Future<T> Function() call) async {
  try {
    return await call();
  } on DioException catch (e) {
    throw ApiException.fromDioException(e);
  }
}
