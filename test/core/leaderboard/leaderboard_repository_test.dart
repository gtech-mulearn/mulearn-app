import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/leaderboard/data/datasources/leaderboard_remote_datasource.dart';
import 'package:mulearn_app/core/leaderboard/data/repositories/leaderboard_repository_impl.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/api_paths.dart';
import 'package:mulearn_app/core/network/cache_config.dart';
import 'package:mulearn_app/core/network/cache_scope_interceptor.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_leaderboard.dart';

void main() {
  late FakeHttpAdapter adapter;

  LeaderboardRepositoryImpl repoOver(FakeHttpAdapter adapter) =>
      LeaderboardRepositoryImpl(
        LeaderboardRemoteDataSource(
          fakeDio(adapter),
          CacheOptions(store: MemCacheStore(), policy: CachePolicy.noCache),
        ),
      );

  setUp(() {
    adapter = FakeHttpAdapter({
      'GET ${ApiPaths.studentLeaderboard}': fakeBoard(
        fakeStudents(45),
        searchFields: studentSearchFields,
      ),
      'GET ${ApiPaths.studentLeaderboardMonthly}': fakeBoard(
        fakeStudents(3),
        searchFields: studentSearchFields,
      ),
      'GET ${ApiPaths.collegeLeaderboard}': fakeBoard([
        {
          'id': 'c1',
          'code': 'CET',
          'title': 'College of Engineering Trivandrum',
          'total_karma': 900,
          'total_students': 40,
        },
      ], searchFields: collegeSearchFields),
      'GET ${ApiPaths.collegeLeaderboardMonthly}': fakeBoard([
        {
          'id': 'm1',
          'code': 'MEC',
          'title': 'Model Engineering College',
          'total_karma': 70,
          'students': 4,
        },
      ], searchFields: collegeSearchFields),
    });
  });

  test('asks for a page of the whole board, never the plain top 20', () async {
    final page = await repoOver(adapter).getStudentLeaderboard(monthly: false);

    expect(adapter.requests.single.queryParameters, {
      'pageIndex': 1,
      'perPage': 20,
    });
    expect(page.items, hasLength(20));
    expect(page.items.first.rank, 1);
    expect(page.hasNext, isTrue);
  });

  test('the last page says nothing follows', () async {
    final page = await repoOver(
      adapter,
    ).getStudentLeaderboard(monthly: false, pageIndex: 3);

    expect(page.items.map((e) => e.rank), [41, 42, 43, 44, 45]);
    expect(page.hasNext, isFalse);
  });

  test('a search is sent and its rows keep their real rank', () async {
    final page = await repoOver(
      adapter,
    ).getStudentLeaderboard(monthly: false, search: 'student-37');

    expect(adapter.requests.single.queryParameters['search'], 'student-37');
    expect(page.items.single.rank, 37);
    expect(page.items.single.muid, 'student-37@mulearn');
  });

  test('this month reads the monthly boards', () async {
    final repo = repoOver(adapter);
    final students = await repo.getStudentLeaderboard(monthly: true);
    final colleges = await repo.getCollegeLeaderboard(monthly: true);

    expect(adapter.requests.map((r) => r.path), [
      ApiPaths.studentLeaderboardMonthly,
      ApiPaths.collegeLeaderboardMonthly,
    ]);
    expect(students.items, hasLength(3));
    expect(colleges.items.single.totalStudents, 4, reason: '`students`');
  });

  test('a college search reads the college board, with rank and id', () async {
    final page = await repoOver(
      adapter,
    ).getCollegeLeaderboard(monthly: false, search: 'cet');

    expect(adapter.requests.single.path, ApiPaths.collegeLeaderboard);
    expect(adapter.requests.single.queryParameters['search'], 'cet');
    expect(page.items.single.id, 'c1');
    expect(page.items.single.rank, 1);
    expect(page.hasNext, isFalse);
  });

  test('a student without a college stays on the board', () async {
    adapter.routes['GET ${ApiPaths.studentLeaderboard}'] = fakeBoard([
      ...fakeStudents(2),
      {
        'muid': 'no-college@mulearn',
        'full_name': 'No College',
        'total_karma': 10,
        'institution': null,
        'profile_pic': null,
      },
    ], searchFields: studentSearchFields);

    final page = await repoOver(adapter).getStudentLeaderboard(monthly: false);

    expect(page.items, hasLength(3));
    expect(page.items.last.institution, isNull);
    expect(page.items.last.rank, 3);
  });

  test('a row that does not parse is skipped, the rest stay', () async {
    adapter.routes['GET ${ApiPaths.studentLeaderboard}'] = fakeBoard([
      ...fakeStudents(2),
      {'muid': 'broken@mulearn', 'total_karma': 5},
    ], searchFields: studentSearchFields);

    final page = await repoOver(adapter).getStudentLeaderboard(monthly: false);

    expect(page.items.map((e) => e.muid), [
      'student-1@mulearn',
      'student-2@mulearn',
    ]);
  });

  test('a failed request becomes an ApiException', () async {
    adapter.routes['GET ${ApiPaths.studentLeaderboard}'] = (_) =>
        const FakeResponse(503, {'hasError': true});

    await expectLater(
      repoOver(adapter).getStudentLeaderboard(monthly: false),
      throwsA(isA<ApiException>()),
    );
  });

  group('the copy kept on the device', () {
    late int served;

    LeaderboardRepositoryImpl cachedRepo() {
      served = 0;
      adapter.routes['GET ${ApiPaths.studentLeaderboard}'] = (options) {
        served++;
        return fakeBoard(
          fakeStudents(3, karmaOf: (place) => served * 1000 - place),
          searchFields: studentSearchFields,
        )(options);
      };
      final scope = CacheScope();
      final options = CacheConfig.leaderboard(MemCacheStore(), scope);
      final dio = fakeDio(adapter)
        ..interceptors.add(DioCacheInterceptor(options: options));
      return LeaderboardRepositoryImpl(
        LeaderboardRemoteDataSource(dio, options),
      );
    }

    test('serves a page again without asking', () async {
      final repo = cachedRepo();
      await repo.getStudentLeaderboard(monthly: false);
      final again = await repo.getStudentLeaderboard(monthly: false);

      expect(served, 1);
      expect(again.items.first.totalKarma, 999);
    });

    test('a fresh read asks the server and replaces the kept copy', () async {
      final repo = cachedRepo();
      await repo.getStudentLeaderboard(monthly: false);
      final fresh = await repo.getStudentLeaderboard(
        monthly: false,
        fresh: true,
      );
      final after = await repo.getStudentLeaderboard(monthly: false);

      expect(served, 2);
      expect(fresh.items.first.totalKarma, 1999);
      expect(after.items.first.totalKarma, 1999, reason: 'from the new copy');
    });

    for (final (label, status) in [
      ('offline', -1),
      ('with the server down', 503),
    ]) {
      test('a fresh read $label fails instead of serving it', () async {
        final repo = cachedRepo();
        await repo.getStudentLeaderboard(monthly: false);
        adapter.routes['GET ${ApiPaths.studentLeaderboard}'] = (_) =>
            FakeResponse(status, const {'message': 'down'});

        await expectLater(
          repo.getStudentLeaderboard(monthly: false, fresh: true),
          throwsA(isA<ApiException>()),
        );
      });
    }
  });
}
