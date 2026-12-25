import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';
import 'package:mulearn_app/core/network/api_paths.dart';
import 'package:mulearn_app/core/network/cache_config.dart';
import 'package:mulearn_app/core/network/cache_scope_interceptor.dart';
import 'package:mulearn_app/core/network/client_max_age_interceptor.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/cache_store_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';

void main() {
  group('ClientMaxAgeInterceptor', () {
    Future<Response<dynamic>> send(
      String method,
      String path, {
      Map<String, List<String>> headers = const {},
    }) {
      final dio =
          fakeDio(
              FakeHttpAdapter({
                '$method $path': (_) =>
                    FakeResponse(200, <String, dynamic>{}, headers: headers),
              }),
            )
            ..interceptors.add(
              const ClientMaxAgeInterceptor({'/a/': Duration(minutes: 10)}),
            );
      return dio.request<dynamic>(path, options: Options(method: method));
    }

    test('gives a listed GET without Cache-Control its max-age', () async {
      final response = await send('GET', '/a/');
      expect(response.headers.value('cache-control'), 'max-age=600');
    });

    test("keeps the server's own Cache-Control", () async {
      final response = await send(
        'GET',
        '/a/',
        headers: {
          'cache-control': ['no-store'],
        },
      );
      expect(response.headers.value('cache-control'), 'no-store');
    });

    test('leaves other paths and other methods alone', () async {
      expect((await send('GET', '/b/')).headers['cache-control'], isNull);
      expect((await send('POST', '/a/')).headers['cache-control'], isNull);
    });
  });

  group('the list of all groups', () {
    const path = ApiPaths.interestGroupsList;
    late int members;
    late FakeHttpAdapter adapter;

    setUp(() {
      members = 10;
      // Like the server since backend dd1fad92: no Cache-Control.
      adapter = FakeHttpAdapter({
        'GET $path': (_) => FakeResponse(200, {
          'hasError': false,
          'statusCode': 200,
          'message': {'general': <String>[]},
          'response': {
            'interestGroup': [
              {'id': 'g1', 'name': 'Web', 'members': members},
            ],
          },
        }),
      });
    });

    int count(Response<dynamic> response) {
      final body = response.data as Map<String, dynamic>;
      final list = (body['response'] as Map)['interestGroup'] as List;
      return (list.single as Map)['members'] as int;
    }

    test('is kept from when it was fetched, however often it is read '
        'meanwhile', () async {
      final dio = fakeDio(adapter)
        ..interceptors.addAll([
          const ClientMaxAgeInterceptor({path: Duration(seconds: 2)}),
          DioCacheInterceptor(
            options: CacheConfig.base(MemCacheStore(), CacheScope()),
          ),
        ]);

      expect(count(await dio.get<dynamic>(path)), 10);
      members = 11;
      // Reads inside the two seconds don't push their end back. (Wide
      // margins: a busy test run only makes the waits longer.)
      for (var i = 0; i < 2; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 400));
        expect(count(await dio.get<dynamic>(path)), 10, reason: 'kept');
      }
      expect(adapter.requests, hasLength(1));

      await Future<void>.delayed(const Duration(milliseconds: 1500));
      expect(count(await dio.get<dynamic>(path)), 11, reason: 'expired');
      expect(adapter.requests, hasLength(2));
    });

    test("the app's Dio keeps it ten minutes, and no-cache fetches it again "
        'and replaces the copy', () async {
      FlavorConfig.initialize(Flavor.dev);
      final tokens = TokenStorage(FakeSecureStorage());
      await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
      final container = ProviderContainer(
        overrides: [
          tokenStorageProvider.overrideWithValue(tokens),
          cacheStoreProvider.overrideWithValue(MemCacheStore()),
        ],
      );
      addTearDown(container.dispose);
      final dio = container.read(dioProvider)..httpClientAdapter = adapter;
      expect(CacheConfig.clientMaxAge[path], const Duration(minutes: 10));

      expect(count(await dio.get<dynamic>(path)), 10);
      members = 11;
      expect(count(await dio.get<dynamic>(path)), 10, reason: 'kept');
      expect(adapter.requests, hasLength(1));

      final fresh = Options(headers: {'cache-control': 'no-cache'});
      expect(count(await dio.get<dynamic>(path, options: fresh)), 11);
      expect(adapter.requests, hasLength(2));
      expect(
        count(await dio.get<dynamic>(path)),
        11,
        reason: 'the fresh answer replaced the kept copy',
      );
      expect(adapter.requests, hasLength(2));
    });
  });
}
