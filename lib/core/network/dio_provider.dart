import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';
import 'package:mulearn_app/core/network/auth_interceptor.dart';
import 'package:mulearn_app/core/network/cache_config.dart';
import 'package:mulearn_app/core/network/cache_scope_interceptor.dart';
import 'package:mulearn_app/core/network/client_max_age_interceptor.dart';
import 'package:mulearn_app/core/network/large_list_interceptor.dart';
import 'package:mulearn_app/core/network/session_event_bus.dart';
import 'package:mulearn_app/core/storage/cache_store_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';

BaseOptions _baseOptions() => BaseOptions(
  baseUrl: FlavorConfig.instance.apiBaseUrl,
  connectTimeout: const Duration(seconds: 20),
  receiveTimeout: const Duration(seconds: 20),
  contentType: Headers.jsonContentType,
  // Envelope handling / error mapping is done in ApiEnvelope + ApiException,
  // so let Dio surface non-2xx as DioException as usual.
);

Interceptor _logInterceptor() => LogInterceptor(
  requestHeader: false,
  responseHeader: false,
  logPrint: appLogger.d,
);

/// Bare Dio used only for the token-refresh call and for retrying a request
/// after refresh — deliberately WITHOUT the auth interceptor, so refreshing
/// can't recurse (architecture §6b).
@Riverpod(keepAlive: true)
Dio refreshDio(Ref ref) {
  final dio = Dio(_baseOptions());
  if (FlavorConfig.instance.isDev) dio.interceptors.add(_logInterceptor());
  return dio;
}

/// The user the HTTP cache is keyed for ([CacheScope]); one per app.
@Riverpod(keepAlive: true)
CacheScope cacheScope(Ref ref) => CacheScope();

/// The app's main Dio client.
///
/// Interceptor order matters (rules.md §3): the cache scope tags the request
/// with the user, then the cache, then auth — a cache hit short-circuits
/// before any token attach/refresh runs, and entries never cross users. The
/// app's own `max-age` goes just before the cache, so the cache stores the
/// response with it.
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(_baseOptions());
  final store = ref.watch(cacheStoreProvider);
  final scope = ref.watch(cacheScopeProvider);

  dio.interceptors
    ..add(CacheScopeInterceptor(ref.watch(tokenStorageProvider), scope))
    ..add(const ClientMaxAgeInterceptor(CacheConfig.clientMaxAge))
    ..add(DioCacheInterceptor(options: CacheConfig.base(store, scope)));
  dio.interceptors.add(
    AuthInterceptor(
      refreshDio: ref.watch(refreshDioProvider),
      tokenStorage: ref.watch(tokenStorageProvider),
      sessionEventBus: ref.watch(sessionEventBusProvider),
      cacheStore: store,
    ),
  );
  if (FlavorConfig.instance.isDev) {
    dio.interceptors
      ..add(_logInterceptor())
      // Flags a response that carries a long list (rules.md §3).
      ..add(LargeListInterceptor());
  }

  return dio;
}
