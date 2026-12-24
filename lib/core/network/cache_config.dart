import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:mulearn_app/core/network/api_paths.dart';
import 'package:mulearn_app/core/network/cache_scope_interceptor.dart';

/// HTTP-response cache policy (architecture §12).
///
/// The interceptor built from these options is placed *before* the auth
/// interceptor in the Dio chain, so a cache hit skips token attach/refresh
/// entirely. TTL is per-endpoint, not global — honor server `Cache-Control` by
/// default and override [CacheOptions] per-request where a resource needs a
/// tighter/looser policy. This build only needs the base policy in place; the
/// leaderboard/profile-specific tuning comes with those features.
abstract final class CacheConfig {
  const CacheConfig._();

  /// Cache key = the user scope ([CacheScope]) + the library's default key
  /// (a UUID of the URL), so entries are per user.
  static CacheKeyBuilder keyBuilder(CacheScope scope) =>
      ({required Uri url, Map<String, String>? headers, Object? body}) =>
          '${scope.current}|${CacheOptions.defaultCacheKeyBuilder(url: url, headers: headers, body: body)}';

  /// Serve a stale entry when the network is down or the server fails (5xx),
  /// never for auth errors or a 404.
  static const _staleOnErrorCodes = [500, 502, 503, 504];

  static CacheOptions base(CacheStore store, CacheScope scope) => CacheOptions(
    store: store,
    keyBuilder: keyBuilder(scope),
    // Honor server Cache-Control headers by default (CachePolicy.request).
    hitCacheOnNetworkFailure: true,
    hitCacheOnErrorCodes: _staleOnErrorCodes,
    maxStale: const Duration(days: 3),
  );

  /// Client-side cache for the leaderboard endpoints — confirmed live
  /// (rules.md §3) that `/leaderboard/students/` and `/leaderboard/college/`
  /// send no `Cache-Control` header at all, so [base]'s server-driven
  /// `CachePolicy.request` never caches these: every visit re-runs the
  /// backend's multi-query aggregation (~100ms+, 4 SQL queries per the
  /// `Server-Timing` header), including on the Students/Colleges and
  /// This-month/All-time toggles on `LeaderboardScreen`, each of which
  /// disposes and recreates the relevant `autoDispose` provider. `forceCache`
  /// ignores the missing header and caches anyway for [maxStale]; a genuine
  /// error (not just a stale cache entry) still falls through to the network
  /// as usual.
  static CacheOptions leaderboard(CacheStore store, CacheScope scope) =>
      CacheOptions(
        store: store,
        keyBuilder: keyBuilder(scope),
        policy: CachePolicy.forceCache,
        hitCacheOnNetworkFailure: true,
        hitCacheOnErrorCodes: _staleOnErrorCodes,
        maxStale: const Duration(minutes: 3),
      );

  /// Responses the server sends without `Cache-Control` that the app keeps
  /// anyway, each for a fixed time from when it was fetched
  /// (`ClientMaxAgeInterceptor`).
  ///
  /// The list of all interest groups: the backend sent `max-age=600` for it
  /// until it moved that cache to Redis (backend dd1fad92, production
  /// 2026-12-18). The backend clears its copy on every membership change;
  /// the app fetches past its own after a join or leave and on
  /// pull-to-refresh.
  static const Map<String, Duration> clientMaxAge = {
    ApiPaths.interestGroupsList: Duration(minutes: 10),
  };
}
