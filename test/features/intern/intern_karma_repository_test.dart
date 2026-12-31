import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_karma_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_karma_repository_impl.dart';
import 'package:mulearn_app/features/intern/domain/entities/karma_entry.dart';
import 'package:mulearn_app/features/intern/domain/entities/karma_source.dart';
import 'package:mulearn_app/features/intern/domain/entities/pending_karma.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _karma = 'GET $internBase/overview/activity/';

void main() {
  late FakeHttpAdapter adapter;
  late InternKarmaRepositoryImpl karma;

  setUp(() {
    adapter = internAdapter();
    karma = InternKarmaRepositoryImpl(
      InternKarmaRemoteDataSource(fakeDio(adapter)),
    );
  });

  void answer({
    List<Object?> rows = const [],
    Object? pending = const <Object>[],
  }) => adapter.routes[_karma] = (_) => FakeResponse(
    200,
    internEnvelope({
      'pending_appraisal': pending,
      'data': rows,
      'pagination': {'count': rows.length, 'isNext': false},
    }),
  );

  Map<String, dynamic> row([Map<String, dynamic> changes = const {}]) => {
    'id': 'k',
    'task_title': 'Login page',
    'hashtag': '#intern-pix-login',
    'source': 'TASK_APPRAISED',
    'karma': 50,
    'created_at': '2026-12-11T05:30:20Z',
    ...changes,
  };

  Future<List<KarmaEntry>> entries() async =>
      (await karma.history(pageIndex: 1)).entries.items;

  test('what counted, newest first, and what isn’t decided yet', () async {
    final page = await karma.history(pageIndex: 1);
    expect(page.entries.items.map((each) => (each.title, each.karma)), [
      ('Daily timesheet submitted', 0),
      ('Daily timesheet submitted', 0),
      ('Daily timesheet submitted', 0),
      ('Login page with OTP', 108),
      ('Monthly review approved', 10),
      ('Daily timesheet submitted', 0),
      ('Daily timesheet submitted', 0),
      ('Set up the staging server', 50),
    ]);
    expect((page.entries.count, page.entries.hasNext), (8, false));
    expect(
      page.entries.items[3],
      KarmaEntry(
        id: 'a8cd8389-d4de-4ce6-a413-d7e9421c0082',
        title: 'Login page with OTP',
        karma: 108,
        source: KarmaSource.task,
        hashtag: '#intern-pix-otp',
        at: DateTime.utc(2026, 12, 11, 5, 30, 20),
      ),
    );
    expect(
      [
        for (final i in [0, 4]) page.entries.items[i].source,
      ],
      [KarmaSource.timesheet, KarmaSource.monthlyReview],
    );
    expect(page.pending, [
      PendingKarma(
        taskId: 'task-card',
        title: 'Profile card component',
        karma: 120,
        submittedAt: DateTime.utc(2026, 12, 17, 10, 30, 20),
      ),
    ]);
  });

  test('nothing for someone who has just begun', () async {
    adapter.routes[_karma] = (_) =>
        FakeResponse(200, loadFixture('serializer/intern_karma_none'));
    final page = await karma.history(pageIndex: 1);
    expect(page.entries.items, isEmpty);
    expect(page.pending, isEmpty);
  });

  test('asks for one page after another, in a fixed order', () async {
    await karma.history(pageIndex: 1);
    await karma.history(pageIndex: 2);
    expect(
      [for (final uri in sentTo(adapter, _karma)) uri.queryParameters],
      [
        {'pageIndex': '1', 'perPage': '20', 'sortBy': '-created_at'},
        {'pageIndex': '2', 'perPage': '20', 'sortBy': '-created_at'},
      ],
    );
  });

  test('the karma of a task verified before there were Appraisers', () async {
    answer(
      rows: [
        row({'source': 'TASK_VERIFIED'}),
      ],
    );
    expect((await entries()).single.source, KarmaSource.task);
  });

  test('an odd detail costs only itself', () async {
    answer(
      rows: [
        row({'id': 'a', 'source': 'BONUS', 'hashtag': ''}),
        row({'id': 'b', 'karma': null, 'created_at': null, 'source': null}),
      ],
    );
    expect(await entries(), [
      KarmaEntry(
        id: 'a',
        title: 'Login page',
        karma: 50,
        at: DateTime.utc(2026, 12, 11, 5, 30, 20),
      ),
      const KarmaEntry(
        id: 'b',
        title: 'Login page',
        karma: 0,
        hashtag: '#intern-pix-login',
      ),
    ]);
  });

  test('a row that can’t be read is left out, in both lists', () async {
    answer(
      rows: [
        row({'id': null}),
        row({'id': 'b'}),
      ],
      pending: [
        {'task_id': null, 'task_title': 'A', 'pending_karma': 50},
        {'task_id': 't', 'task_title': 'B', 'pending_karma': null},
      ],
    );
    final page = await karma.history(pageIndex: 1);
    expect(page.entries.items.map((each) => each.id), ['b']);
    expect(page.pending, const [PendingKarma(taskId: 't', title: 'B')]);
  });

  test('without the tasks that wait, the rest is still there', () async {
    answer(rows: [row()], pending: null);
    final page = await karma.history(pageIndex: 1);
    expect(page.pending, isEmpty);
    expect(page.entries.items, hasLength(1));
  });

  test('a failure is an ApiException with what the backend says', () {
    adapter.routes[_karma] = (_) => internRefusal('Down.', status: 500);
    expect(
      karma.history(pageIndex: 1),
      throwsA(isA<ApiException>().having((e) => e.message, 'message', 'Down.')),
    );
  });
}
