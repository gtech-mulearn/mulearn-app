import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:mulearn_app/features/dashboard/domain/entities/home_happening.dart';
import 'package:mulearn_app/features/dashboard/domain/home_happenings.dart';

import '../../support/fixtures.dart';

const _college = 'ad3a3793-d780-4ec1-b03e-fac92e0faa0d';
const _uiUx = '22ac542c-c849-428e-a91c-77e6b4c2c1aa';

UpcomingEvent _event(
  String id,
  int day, {
  String scope = 'global',
  String? campus,
  String? igId,
  String? igName,
  String? cluster,
}) => UpcomingEvent(
  id: id,
  title: id,
  startsAt: DateTime(2026, 12, day, 10),
  scope: scope,
  organiserCampusId: campus,
  organiserIgId: igId,
  organiserIgName: igName,
  cluster: cluster,
);

UpcomingEpisode _episode(String id, int day, List<String> igs) =>
    UpcomingEpisode(
      id: id,
      title: id,
      startsAt: DateTime(2026, 12, day, 18, 30),
      interestGroups: igs,
    );

void main() {
  HomeHappenings pick({
    List<UpcomingEvent> events = const [],
    List<UpcomingEpisode> episodes = const [],
    Set<String> igIds = const {_uiUx},
    Set<String> igNames = const {'Ui Ux'},
    Set<String> clusters = const {'creative'},
  }) => pickHomeHappenings(
    events: events,
    episodes: episodes,
    collegeId: _college,
    myIgIds: igIds,
    myIgNames: igNames,
    myClusters: clusters,
  );

  test('own campus first, soonest first, at most three', () {
    final got = pick(
      events: [
        _event('later', 20, scope: 'campus', campus: _college),
        _event('global', 15),
        _event('soon', 16, campus: _college),
        _event('scoped', 18, scope: 'campus'),
        _event('last', 28, scope: 'campus_ig'),
      ],
    );
    expect(got.atCampus.map((h) => h.id), ['soon', 'scoped', 'later']);
    expect(
      got.comingUp.map((h) => h.id),
      isNot(contains('soon')),
      reason: 'a campus event is not listed twice',
    );
  });

  test("coming up: the learner's groups, then their clusters, by time", () {
    final got = pick(
      events: [
        _event('cluster', 17, cluster: 'creative'),
        _event('mine', 22, igId: _uiUx, igName: 'Ui Ux'),
        _event('other-cluster', 16, cluster: 'coder'),
        _event('ig-scoped', 25, scope: 'ig', igName: 'Comics'),
      ],
      episodes: [
        _episode('talk', 19, ['UI UX']),
        _episode('not-mine', 18, ['Devops']),
      ],
    );
    expect(got.comingUp.map((h) => h.id), [
      'cluster',
      'talk',
      'mine',
      'ig-scoped',
    ]);
    expect(got.comingUp.map((h) => h.because), [
      'Creative',
      'UI UX',
      'Ui Ux',
      'Comics',
    ]);
    expect(got.comingUp[1].kind, HomeHappeningKind.officeHours);
  });

  test('cluster matches only fill up after group matches', () {
    final got = pick(
      events: [
        for (var d = 1; d <= 5; d++) _event('c$d', d, cluster: 'creative'),
        for (var d = 10; d <= 13; d++)
          _event('g$d', d, igId: _uiUx, igName: 'Ui Ux'),
      ],
    );
    expect(got.comingUp.map((h) => h.id), ['g10', 'g11', 'g12', 'g13']);
  });

  test('nothing for their groups: the soonest of everything', () {
    final got = pick(
      igIds: const {},
      igNames: const {},
      clusters: const {},
      events: [_event('b', 12), _event('a', 11)],
      episodes: [_episode('talk', 10, const [])],
    );
    expect(got.comingUp.map((h) => h.id), ['talk', 'a', 'b']);
    expect(got.comingUp.map((h) => h.because), everyElement(isNull));
  });

  test('campus events past the first three can still be coming up', () {
    final got = pick(
      igIds: const {},
      igNames: const {},
      clusters: const {},
      events: [
        for (var d = 10; d < 14; d++) _event('c$d', d, campus: _college),
      ],
    );
    expect(got.atCampus.map((h) => h.id), ['c10', 'c11', 'c12']);
    expect(got.comingUp.map((h) => h.id), ['c13']);
  });

  test('a recorded events page parses with organiser, cluster and place', () {
    final rows =
        (loadFixtureResponse('dev/events_page1')!
                as Map<String, dynamic>)['data']
            as List<dynamic>;
    final events = [
      for (final r in rows)
        ?DashboardRepositoryImpl.parseEvent(r as Map<String, dynamic>),
    ];
    expect(events, hasLength(rows.length));
    final git = events.firstWhere((e) => e.title.startsWith('Git & GitHub'));
    expect(git.organiserCampusId, _college);
    expect(git.scope, 'campus');
    expect(git.cluster, 'coder');
    expect(git.place, 'Palai');
    final uiUx = events.firstWhere((e) => e.organiserIgName == 'Ui Ux');
    expect(uiUx.organiserIgId, _uiUx);
  });

  test('an Office Hours row reads either date format, and its groups', () {
    final iso = DashboardRepositoryImpl.parseEpisode({
      'id': 'e1',
      'title': 'Shipping daily',
      'date': '2026-12-20',
      'time': '18:30:00',
      'interest_groups': ['Ui Ux'],
    })!;
    expect(iso.startsAt, DateTime(2026, 12, 20, 18, 30));
    expect(iso.hasTime, isTrue);
    expect(iso.interestGroups, ['Ui Ux']);
    final dmy = DashboardRepositoryImpl.parseEpisode({
      'id': 'e2',
      'title': 'Talk',
      'date': '05/01/2027',
      'time': null,
    })!;
    expect(dmy.startsAt, DateTime(2027, 1, 5));
    expect(dmy.hasTime, isFalse, reason: 'no time announced, none shown');
    final bad = DashboardRepositoryImpl.parseEpisode({
      'id': 'e3',
      'title': 'Talk',
      'date': '2027-01-06',
      'time': '25:00',
    })!;
    expect(bad.hasTime, isFalse);
    expect(
      pick(
        episodes: [
          UpcomingEpisode(
            id: 'e2',
            title: 'Talk',
            startsAt: dmy.startsAt,
            interestGroups: const ['Ui Ux'],
            hasTime: false,
          ),
        ],
      ).comingUp.single.hasTime,
      isFalse,
    );
    expect(
      DashboardRepositoryImpl.parseEpisode({'id': 'x', 'title': 'No date'}),
      isNull,
    );
  });
}
