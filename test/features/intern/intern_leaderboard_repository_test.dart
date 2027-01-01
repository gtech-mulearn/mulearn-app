import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_leaderboard_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_leaderboard_repository_impl.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_rank.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';
import 'package:mulearn_app/features/intern/domain/entities/ranked_intern.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _board = 'GET $internBase/leaderboard/';
const _own = 'GET $internBase/leaderboard/me/';

void main() {
  late FakeHttpAdapter adapter;
  late InternLeaderboardRepositoryImpl leaderboard;

  setUp(() {
    adapter = internAdapter();
    leaderboard = InternLeaderboardRepositoryImpl(
      InternLeaderboardRemoteDataSource(fakeDio(adapter)),
    );
  });

  void answer(List<Map<String, dynamic>> rows) =>
      adapter.routes[_board] = (_) => FakeResponse(200, internPageOf(rows));

  test('everyone on the board, with their team and karma', () async {
    const pixel = InternTeam(
      id: 'team-pix',
      name: 'Pixel Pioneers',
      code: 'PIX',
    );
    final page = await leaderboard.board(pageIndex: 1);
    expect(page.items, const [
      RankedIntern(
        rank: 1,
        muid: 'meera@mulearn',
        name: 'Meera Nair',
        karma: 300,
        team: pixel,
      ),
      RankedIntern(
        rank: 2,
        muid: 'arjun@mulearn',
        name: 'Arjun Menon',
        karma: 168,
        team: pixel,
      ),
      RankedIntern(
        rank: 3,
        muid: 'diya@mulearn',
        name: 'Diya Joseph',
        karma: 120,
        team: pixel,
      ),
      RankedIntern(
        rank: 4,
        muid: 'ravi@mulearn',
        name: 'Ravi Kumar',
        karma: 60,
        team: InternTeam(id: 'team-be', name: 'Backend Builders', code: 'BE'),
      ),
      RankedIntern(
        rank: 5,
        muid: 'sana@mulearn',
        name: 'Sana Rahman',
        karma: 60,
        team: pixel,
      ),
    ]);
    expect((page.count, page.hasNext), (5, false));
  });

  test('a photo; the μID for someone without a name', () async {
    const photo = 'https://dev.mulearn.org/media/user/profile/diya.png';
    answer([
      {'rank': 1, 'muid': 'diya@mulearn', 'full_name': '', 'karma': null},
      {
        'rank': 2,
        'muid': 'x@mulearn',
        'full_name': 'X',
        'karma': 5,
        'profile_pic': photo,
      },
    ]);
    expect((await leaderboard.board(pageIndex: 1)).items, const [
      RankedIntern(
        rank: 1,
        muid: 'diya@mulearn',
        name: 'diya@mulearn',
        karma: 0,
      ),
      RankedIntern(
        rank: 2,
        muid: 'x@mulearn',
        name: 'X',
        karma: 5,
        photoUrl: photo,
      ),
    ]);
  });

  test('someone without a place or a μID is left out', () async {
    answer([
      {'rank': null, 'muid': 'a@mulearn', 'full_name': 'A', 'karma': 9},
      {'rank': 2, 'muid': null, 'full_name': 'B', 'karma': 8},
      {'rank': 3, 'muid': 'c@mulearn', 'full_name': 'C', 'karma': 7},
    ]);
    expect(
      (await leaderboard.board(pageIndex: 1)).items.map((each) => each.name),
      ['C'],
    );
  });

  test('asks for pages the way this endpoint wants it', () async {
    await leaderboard.board(pageIndex: 1);
    await leaderboard.board(pageIndex: 2);
    expect(
      [for (final uri in sentTo(adapter, _board)) uri.queryParameters],
      [
        {'page': '1', 'page_size': '20'},
        {'page': '2', 'page_size': '20'},
      ],
    );
  });

  test('where the intern stands', () async {
    expect(await leaderboard.ownRank(), const InternRank(rank: 2, karma: 168));
  });

  test('nowhere, for someone who isn’t on the board', () async {
    adapter.routes[_own] = (_) =>
        FakeResponse(400, loadFixture('serializer/intern_rank_none'));
    expect(await leaderboard.ownRank(), isNull);
  });

  test('a failure isn’t taken for not being on it', () {
    adapter.routes[_own] = (_) => internRefusal('Down.', status: 500);
    expect(leaderboard.ownRank(), throwsA(isA<ApiException>()));
  });
}
