import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_overview_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_overview_repository_impl.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_overview.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

void main() {
  Future<InternOverview?> overview(FakeResponse reply) =>
      InternOverviewRepositoryImpl(
        InternOverviewRemoteDataSource(
          fakeDio(
            FakeHttpAdapter({'GET $internBase/overview/status/': (_) => reply}),
          ),
        ),
      ).overview();

  test('reads what the backend answers', () async {
    expect(
      await overview(
        FakeResponse(200, loadFixture('serializer/intern_status')),
      ),
      InternOverview(
        karma: 168,
        completedTasks: 6,
        team: const InternTeam(
          id: 'team-pix',
          name: 'Pixel Pioneers',
          code: 'PIX',
        ),
        status: InternStatus.active,
        addedOn: DateTime(2026, 11, 2),
      ),
    );
  });

  for (final (wire, status) in [
    ('ACTIVE', InternStatus.active),
    ('AT_RISK', InternStatus.atRisk),
    ('ON_LEAVE', InternStatus.onLeave),
    ('INACTIVE', InternStatus.inactive),
    ('SABBATICAL', null),
    (null, null),
  ]) {
    test('status $wire is ${status?.name}', () async {
      final read = await overview(
        FakeResponse(200, internFixture('intern_status', {'status': wire})),
      );
      expect(read!.status, status);
    });
  }

  test('odd or missing values cost a detail, not the page', () async {
    final read = await overview(
      FakeResponse(
        200,
        internEnvelope({
          'team': null,
          'status': 7,
          'join_date': 'soon',
          'total_intern_karma': null,
          'completed_tasks': '3',
        }),
      ),
    );
    expect(read, const InternOverview(karma: 0, completedTasks: 3));
  });

  test('a team without a name goes by its code', () async {
    Future<String> nameOf(Map<String, dynamic> team) async => (await overview(
      FakeResponse(200, internFixture('intern_status', {'team': team})),
    ))!.team!.name;

    expect(await nameOf({'id': 't', 'name': ' ', 'code': 'PIX'}), 'PIX');
    expect(await nameOf({'id': 't'}), 'Unnamed team');
  });

  test('someone with the role but no team is no error', () async {
    expect(
      await overview(
        FakeResponse(400, loadFixture('serializer/intern_status_no_team')),
      ),
      isNull,
    );
  });

  for (final status in [401, 403, 404, 500, -1]) {
    test('a $status is an error, not "no team"', () async {
      await expectLater(
        overview(
          status == -1
              ? const FakeResponse(-1, null)
              : internRefusal('No.', status: status),
        ),
        throwsA(isA<ApiException>()),
      );
    });
  }
}
