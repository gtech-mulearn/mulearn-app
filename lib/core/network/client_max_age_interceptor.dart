import 'package:dio/dio.dart';

/// Gives a GET response the server sends without `Cache-Control` a
/// `max-age` of the app's own, so the HTTP cache keeps it that long from
/// when it was fetched, exactly as if the server had sent the header.
///
/// For an endpoint that used to send `max-age` and stopped. Unlike a
/// `forceCache` policy, whose `maxStale` moves forward on every read, the
/// copy expires on time however often it is read, every caller of the URL
/// shares it, and a request with `cache-control: no-cache` still goes to
/// the server and replaces it.
///
/// Must come before `DioCacheInterceptor` in the chain: Dio runs response
/// interceptors in the order they were added, and the cache stores the
/// response as it is when its own turn comes.
class ClientMaxAgeInterceptor extends Interceptor {
  const ClientMaxAgeInterceptor(this.maxAges);

  /// How long to keep each response, by request path (`ApiPaths`).
  final Map<String, Duration> maxAges;

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final request = response.requestOptions;
    final maxAge = maxAges[request.path];
    if (maxAge != null &&
        request.method.toUpperCase() == 'GET' &&
        response.headers['cache-control'] == null) {
      response.headers.set('cache-control', 'max-age=${maxAge.inSeconds}');
    }
    handler.next(response);
  }
}
