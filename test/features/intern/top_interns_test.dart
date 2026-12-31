import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/intern/domain/entities/ranked_intern.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_leaderboard_providers.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fake_token.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _board = 'GET $internBase/leaderboard/';
const _own = 'GET $internBase/leaderboard/me/';
const _status = 'GET $internBase/overview/status/';
const _account = 'GET /api/v1/dashboard/user/info/';

/// The board's first places for the workspace's home. The signed-in intern is
/// Arjun Menon, second of five.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeHttpAdapter adapter;
  late ProviderContainer container;

  setUp(() async {
    adapter = internAdapter();
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(
      accessToken: fakeAccessToken({'id': 'arjun', 'muid': 'arjun@mulearn'}),
      refreshToken: 'r',
    );
    container = ProviderContainer.test(
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        clockProvider.overrideWithValue(() => internTestNow),
      ],
    );
  });

  FakeResponse down(Object? _) => internRefusal('Down.', status: 500);

  /// The recorded board without the signed-in intern, who is at [rank] now.
  void moveDownTo(int rank) {
    final all = internFixture('intern_leaderboard')['response'];
    final rows = (all as Map<String, dynamic>)['data'] as List<dynamic>;
    adapter
      ..routes[_board] = ((_) => FakeResponse(
        200,
        internPageOf([
          for (final row in rows.cast<Map<String, dynamic>>())
            if (row['muid'] != 'arjun@mulearn') row,
        ]),
      ))
      ..routes[_own] = (_) => FakeResponse(
        200,
        internFixture('intern_rank', {'rank': rank, 'karma': 20}),
      );
  }

  Future<List<RankedIntern>> load() {
    container.listen(topInternsProvider, (_, _) {}, onError: (_, _) {});
    return container.read(topInternsProvider.future);
  }

  List<String> names(List<RankedIntern> interns) => [
    for (final intern in interns) '${intern.rank} ${intern.name}',
  ];

  test('are the first three when the intern is one of them', () async {
    expect(names(await load()), [
      '1 Meera Nair',
      '2 Arjun Menon',
      '3 Diya Joseph',
    ]);
  });

  test('and the intern’s own place when that is further down', () async {
    adapter.routes[_account] = (_) => FakeResponse(
      200,
      internFixture('user_info_intern', {'profile_pic': 'https://x.org/a.png'}),
    );
    moveDownTo(14);
    final interns = await load();
    expect(names(interns), [
      '1 Meera Nair',
      '3 Diya Joseph',
      '4 Ravi Kumar',
      '14 Arjun Menon',
    ]);
    final RankedIntern(:muid, :karma, :photoUrl, :team) = interns.last;
    expect(
      (muid, karma, photoUrl),
      ('arjun@mulearn', 20, 'https://x.org/a.png'),
    );
    expect(team?.name, 'Pixel Pioneers');
  });

  for (final (what, route, reply) in [
    ('the intern’s place', _own, down),
    (
      'one, for someone who has none',
      _own,
      (_) => FakeResponse(400, loadFixture('serializer/intern_rank_none')),
    ),
    ('their name', _account, down),
  ]) {
    test('the first three are there without $what', () async {
      moveDownTo(14);
      adapter.routes[route] = reply;
      expect(names(await load()), [
        '1 Meera Nair',
        '3 Diya Joseph',
        '4 Ravi Kumar',
      ]);
    });
  }

  test('and the intern’s place without their team', () async {
    moveDownTo(14);
    adapter.routes[_status] = down;
    final interns = await load();
    expect(names(interns).last, '14 Arjun Menon');
    expect(interns.last.team, isNull);
  });

  test('without the board there are none', () async {
    adapter.routes[_board] = down;
    await expectLater(load(), throwsException);
  });

  test('on a short board, whoever there is', () async {
    adapter.routes[_board] = (_) => FakeResponse(200, internPageOf(const []));
    adapter.routes[_own] = (_) =>
        FakeResponse(400, loadFixture('serializer/intern_rank_none'));
    expect(await load(), isEmpty);
  });

  test('follow when the intern’s place is loaded again', () async {
    moveDownTo(14);
    expect(names(await load()).last, '14 Arjun Menon');
    moveDownTo(9);
    container.invalidate(internRankProvider);
    await container.read(internRankProvider.future);
    await pumpEventQueue();
    expect(names(await load()).last, '9 Arjun Menon');
  });
}
