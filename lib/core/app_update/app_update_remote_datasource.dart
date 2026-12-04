import 'package:dio/dio.dart';
import 'package:mulearn_app/core/app_update/app_version_policy.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_paths.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_update_remote_datasource.g.dart';

class AppUpdateRemoteDataSource {
  const AppUpdateRemoteDataSource(this._dio);

  final Dio _dio;

  /// The versions for [platform] (`android` or `ios`). Public: it works
  /// before sign-in, so no token is sent.
  Future<AppVersionPolicy> fetchPolicy(String platform) async {
    final response = await _dio.get<dynamic>(
      AppPaths.version,
      options: Options(headers: {RequestFlags.skipAuth: true}),
    );
    return AppVersionPolicy.fromJson(
      ApiEnvelope.unwrapObject(response),
      platform,
    );
  }
}

@Riverpod(keepAlive: true)
AppUpdateRemoteDataSource appUpdateRemoteDataSource(Ref ref) =>
    AppUpdateRemoteDataSource(ref.watch(dioProvider));
