import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_team_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_team_repository_impl.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';
import 'package:mulearn_app/features/intern/domain/entities/team_member.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _members = 'GET $internBase/team/members/';

void main() {
  late FakeHttpAdapter adapter;
  late InternTeamRepositoryImpl repository;

  setUp(() {
    adapter = internAdapter();
    repository = InternTeamRepositoryImpl(
      InternTeamRemoteDataSource(fakeDio(adapter)),
    );
  });

  void answer(List<Map<String, dynamic>> rows) =>
      adapter.routes[_members] = (_) => FakeResponse(200, internPageOf(rows));

  test('the team, who is in it, and who leads it', () async {
    final (:team, members: page) = await repository.members(pageIndex: 1);
    expect(
      team,
      const InternTeam(id: 'team-pix', name: 'Pixel Pioneers', code: 'PIX'),
    );
    expect(page.items, const [
      TeamMember(muid: 'arjun@mulearn', name: 'Arjun Menon'),
      TeamMember(muid: 'diya@mulearn', name: 'Diya Joseph'),
      TeamMember(muid: 'meera@mulearn', name: 'Meera Nair', isLead: true),
      TeamMember(muid: 'sana@mulearn', name: 'Sana Rahman'),
    ]);
    expect((page.count, page.hasNext), (4, false));
  });

  test('a team that can’t be read doesn’t cost its members', () async {
    for (final odd in [
      null,
      'PIX',
      {'name': 'No id'},
    ]) {
      adapter.routes[_members] = (_) =>
          FakeResponse(200, internFixture('intern_team', {'team': odd}));
      final page = await repository.members(pageIndex: 1);
      expect(page.team, isNull);
      expect(page.members.items, hasLength(4));
    }
  });

  test('a photo; the μID for someone without a name', () async {
    answer([
      {
        'full_name': 'Diya Joseph',
        'muid': 'diya@mulearn',
        'profile_pic': 'https://dev.mulearn.org/media/user/profile/diya.png',
        'is_lead': null,
      },
      {'full_name': '  ', 'muid': 'x@mulearn', 'profile_pic': ''},
    ]);
    expect((await repository.members(pageIndex: 1)).members.items, const [
      TeamMember(
        muid: 'diya@mulearn',
        name: 'Diya Joseph',
        photoUrl: 'https://dev.mulearn.org/media/user/profile/diya.png',
      ),
      TeamMember(muid: 'x@mulearn', name: 'x@mulearn'),
    ]);
  });

  test('someone who can’t be read is left out', () async {
    answer([
      {'full_name': 'Nobody', 'muid': null},
      {'full_name': 'Diya Joseph', 'muid': 'diya@mulearn'},
    ]);
    final page = await repository.members(pageIndex: 1);
    expect(
      [for (final member in page.members.items) member.name],
      ['Diya Joseph'],
    );
  });

  test('asks for a page by name, and for a search', () async {
    await repository.members(pageIndex: 1);
    await repository.members(pageIndex: 2, search: 'di jo');
    expect(
      [for (final uri in sentTo(adapter, _members)) uri.queryParameters],
      [
        {'pageIndex': '1', 'perPage': '20', 'sortBy': 'full_name'},
        {
          'pageIndex': '2',
          'perPage': '20',
          'sortBy': 'full_name',
          'search': 'di jo',
        },
      ],
    );
  });

  test('no team for someone whose internship is over, with the reason', () {
    adapter.routes[_members] = (_) =>
        FakeResponse(400, loadFixture('serializer/intern_team_ended'));
    expect(
      repository.members(pageIndex: 1),
      throwsA(
        isA<ApiException>()
            .having((e) => e.kind, 'kind', ApiErrorKind.notFound)
            .having(
              (e) => e.message,
              'message',
              'Your internship ended on 05 Jan 2027.',
            ),
      ),
    );
  });

  test('a failure isn’t taken for no team', () {
    adapter.routes[_members] = (_) => internRefusal('Down.', status: 500);
    expect(
      repository.members(pageIndex: 1),
      throwsA(
        isA<ApiException>().having(
          (e) => e.kind,
          'kind',
          isNot(ApiErrorKind.notFound),
        ),
      ),
    );
  });
}
