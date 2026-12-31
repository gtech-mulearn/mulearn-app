import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_tasks_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_tasks_repository_impl.dart';
import 'package:mulearn_app/features/intern/domain/entities/appraisal_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_filter.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_state.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_appraisal.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_complexity.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_rating.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_submission.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _list = 'GET $internBase/tasks/mine/';

void main() {
  late FakeHttpAdapter adapter;
  late InternTasksRepositoryImpl tasks;

  setUp(() {
    adapter = internAdapter();
    tasks = InternTasksRepositoryImpl(
      InternTasksRemoteDataSource(fakeDio(adapter)),
    );
  });

  /// The task the backend sends as [json].
  Future<InternTask> read(Map<String, dynamic> json) {
    adapter.routes['GET $internBase/tasks/${json['id']}/detail/'] = (_) =>
        FakeResponse(200, internEnvelope(json));
    return tasks.get('${json['id']}');
  }

  group('reading', () {
    test('a task that went all the way', () async {
      expect(
        await read(internTaskJson('task-otp')),
        InternTask(
          id: 'task-otp',
          title: 'Login page with OTP',
          description:
              'Build the login page.\n\n- Phone number, then the code\n- Works '
              'on a 360 px screen',
          acceptanceCriteria:
              'A wrong code shows an error.\nThe code can be sent again after '
              '30 seconds.',
          hashtag: '#intern-pix-otp',
          category: 'Development',
          complexity: TaskComplexity.high,
          status: InternTaskStatus.completed,
          deadline: DateTime(2026, 12, 8),
          team: const InternTeam(
            id: 'team-pix',
            name: 'Pixel Pioneers',
            code: 'PIX',
          ),
          createdByName: 'Meera Nair',
          createdAt: DateTime.utc(2026, 12, 2, 4, 30, 20),
          updatedAt: DateTime.utc(2026, 12, 11, 5, 30, 20),
          outputLink: 'https://github.com/pixel-pioneers/web/pull/12',
          submittedAt: DateTime.utc(2026, 12, 9, 14, 0, 20),
          daysLate: 1,
          lateReason: 'Power cut at home on the 8th.',
          lateReasonAccepted: false,
          isVerified: true,
          appraisalStatus: AppraisalStatus.approved,
          karmaAwarded: 108,
          appraisal: TaskAppraisal(
            karma: 108,
            rating: TaskRating.excellent,
            complexity: TaskComplexity.medium,
            daysLate: 1,
            lateCut: 10,
            adjustmentReason: 'Most of it was reused from the sign-up page.',
            appraisedAt: DateTime.utc(2026, 12, 11, 5, 30, 20),
          ),
        ),
      );
    });

    test('where each recorded task is', () async {
      final page = await tasks.list(
        pageIndex: 1,
        filter: const InternTaskFilter.all(),
      );
      expect(
        {for (final task in page.items) task.id: task.state},
        {
          'task-search': InternTaskState.sentBack,
          'task-notes': InternTaskState.overdue,
          'task-storybook': InternTaskState.onHold,
          'task-icons': InternTaskState.notStarted,
          'task-checklist': InternTaskState.inProgress,
          'task-footer': InternTaskState.waitingForLead,
          'task-dark': InternTaskState.waitingForLead,
          'task-empty': InternTaskState.returned,
          'task-card': InternTaskState.waitingForAppraisal,
          'task-otp': InternTaskState.appraised,
          'task-runbook': InternTaskState.inProgress,
          'task-staging': InternTaskState.appraised,
          'task-survey': InternTaskState.verified,
        },
      );
      expect(page.count, 13);
      expect(page.hasNext, isFalse);
    });

    test(
      'an overdue one, a remark, what may come, one from before teams',
      () async {
        final notes = await read(internTaskJson('task-notes'));
        expect(notes.lateReasonRequired, isTrue);
        expect(notes.submittedAt, isNull);

        final search = await read(internTaskJson('task-search'));
        expect(search.remark, 'Handle a search that finds nothing.');
        expect(search.lateReasonRequired, isFalse);

        expect((await read(internTaskJson('task-card'))).pendingKarma, 120);

        final survey = await read(internTaskJson('task-survey'));
        expect(survey.team, isNull);
        expect(survey.hashtag, isNull);
        expect(survey.appraisal, isNull);
        expect(survey.karmaAwarded, 20);
      },
    );

    test('an adjustment only when there was one', () async {
      final task = await read(
        internTaskJson('task-otp', {
          'appraisal': {
            ...internTaskJson('task-otp')['appraisal'] as Map<String, dynamic>,
            'is_adjusted': false,
            'adjustment_reason': 'As suggested.',
          },
        }),
      );
      expect(task.appraisal!.adjustmentReason, isNull);
    });

    for (final (wire, accepted) in [
      ('ACCEPTED', true),
      ('NOT_ACCEPTED', false),
      ('PENDING', null),
      (null, null),
    ]) {
      test('a reason that is $wire', () async {
        final task = await read(
          internTaskJson('task-otp', {'late_reason_status': wire}),
        );
        expect(task.lateReasonAccepted, accepted);
      });
    }

    test('null in the database and odd values cost a detail', () async {
      final task = await read({
        'id': 'odd',
        'title': ' ',
        'status': 'ARCHIVED',
        'complexity': 'EPIC',
        'deadline': 'soon',
        'team': null,
        'karma_awarded': null,
        'is_verified': null,
        'days_late': '2',
        'appraisal_status': 'ESCALATED',
        'appraisal': null,
      });
      expect(
        task,
        const InternTask(
          id: 'odd',
          title: 'Untitled task',
          daysLate: 2,
          // An appraisal the app doesn't know is one that isn't through yet.
          appraisalStatus: AppraisalStatus.pending,
        ),
      );
    });
  });

  group('the list', () {
    Future<List<Map<String, String>>> queries(InternTaskFilter filter) async {
      await tasks.list(pageIndex: 2, filter: filter);
      return [for (final uri in sentTo(adapter, _list)) uri.queryParameters];
    }

    const every = {
      'pageIndex': '2',
      'perPage': '20',
      'all': 'true',
      'sortBy': '-created_at',
    };

    test('asks for the tasks of every team, newest first', () async {
      expect(await queries(const InternTaskFilter.all()), [every]);
    });

    test('for one status', () async {
      expect(
        await queries(
          const InternTaskFilter.withStatus(InternTaskStatus.waitingForReview),
        ),
        [
          {...every, 'search': 'WAITING_FOR_REVIEW'},
        ],
      );
    });

    test('for a text', () async {
      expect(await queries(const InternTaskFilter.matching(' api & docs ')), [
        {...every, 'search': 'api & docs'},
      ]);
    });

    test('those handed in, wherever they are now', () async {
      const submitted = InternTaskFilter.submitted();
      // More at once: the backend sends the others, too.
      expect(await queries(submitted), [
        {...every, 'perPage': '50'},
      ]);

      adapter.routes[_list] = (_) => FakeResponse(
        200,
        internPageOf([
          for (final status in InternTaskStatus.values)
            internTaskJson('task-footer', {
              'id': status.name,
              'status': status.wire,
            }),
          internTaskJson('task-footer', {'id': 'odd', 'status': 'SHELVED'}),
        ], hasNext: true),
      );
      final page = await tasks.list(pageIndex: 1, filter: submitted);
      expect(
        [for (final task in page.items) task.id],
        [
          InternTaskStatus.waitingForReview.name,
          InternTaskStatus.completed.name,
        ],
      );
      expect(page.hasNext, isTrue);
    });

    test('a status leaves out a title that has the word in it', () async {
      adapter.routes[_list] = (_) => FakeResponse(
        200,
        internPageOf([
          internTaskJson('task-footer'),
          internTaskJson('task-icons', {'title': 'Export COMPLETED orders'}),
        ], hasNext: true),
      );
      final completed = await tasks.list(
        pageIndex: 1,
        filter: const InternTaskFilter.withStatus(InternTaskStatus.completed),
      );
      expect([for (final task in completed.items) task.id], ['task-footer']);
      expect(completed.hasNext, isTrue);

      final all = await tasks.list(
        pageIndex: 1,
        filter: const InternTaskFilter.matching('COMPLETED'),
      );
      expect(all.items, hasLength(2));
    });

    test('a recorded status search', () async {
      adapter.routes[_list] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_tasks_completed'));
      final page = await tasks.list(
        pageIndex: 1,
        filter: const InternTaskFilter.withStatus(InternTaskStatus.completed),
      );
      expect(page.items, hasLength(6));
    });

    test('a row that can’t be read is left out', () async {
      adapter.routes[_list] = (_) => FakeResponse(
        200,
        internPageOf([
          {'title': 'No id'},
          internTaskJson('task-footer'),
        ]),
      );
      final page = await tasks.list(
        pageIndex: 1,
        filter: const InternTaskFilter.all(),
      );
      expect(page.items.single.id, 'task-footer');
    });

    test('an answer without rows is an empty page', () async {
      adapter.routes[_list] = (_) =>
          FakeResponse(200, internEnvelope(<String, dynamic>{}));
      final page = await tasks.list(
        pageIndex: 1,
        filter: const InternTaskFilter.all(),
      );
      expect(page.items, isEmpty);
      expect(page.hasNext, isFalse);
      expect(page.count, 0);
    });
  });

  group('one task', () {
    Matcher fails({required ApiErrorKind kind, String? message}) => throwsA(
      isA<ApiException>()
          .having((e) => e.kind, 'kind', kind)
          .having((e) => e.message, 'message', message ?? anything),
    );

    test('that is gone is not found', () {
      adapter.routes['GET $internBase/tasks/nope/detail/'] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_task_missing'));
      expect(
        tasks.get('nope'),
        fails(kind: ApiErrorKind.notFound, message: 'Task not found.'),
      );
    });

    test('any other failure says nothing about the task', () async {
      const path = 'GET $internBase/tasks/t/detail/';
      adapter.routes[path] = (_) => internRefusal('No.', status: 403);
      await expectLater(tasks.get('t'), fails(kind: ApiErrorKind.forbidden));
      adapter.routes[path] = (_) => internRefusal('Oops.', status: 500);
      await expectLater(tasks.get('t'), fails(kind: ApiErrorKind.server));
      adapter.routes[path] = (_) => const FakeResponse(-1, null);
      await expectLater(tasks.get('t'), fails(kind: ApiErrorKind.network));
    });
  });

  group('changing', () {
    const path = 'PATCH $internBase/tasks/task-notes/';
    setUp(
      () =>
          adapter.routes[path] = (_) =>
              FakeResponse(200, loadFixture('serializer/intern_task_saved')),
    );

    test('the status sends nothing else', () async {
      await tasks.setStatus('task-notes', InternTaskStatus.onHold);
      expect(adapter.requests.single.data, {'status': 'ON_HOLD'});
    });

    test('handing in sends the link and the reason, without spaces', () async {
      await tasks.submit(
        'task-notes',
        const TaskSubmission(link: ' https://x.in/1 ', lateReason: ' Ill. '),
      );
      expect(adapter.requests.single.data, {
        'status': 'WAITING_FOR_REVIEW',
        'output_link': 'https://x.in/1',
        'late_reason': 'Ill.',
      });
    });

    test('changing what was handed in leaves the status alone', () async {
      await tasks.editSubmission(
        'task-notes',
        const TaskSubmission(link: 'https://x.in/2', lateReason: ' '),
      );
      expect(adapter.requests.single.data, {'output_link': 'https://x.in/2'});
    });

    test('a refusal is what the backend says', () {
      adapter.routes[path] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_task_late_refusal'));
      expect(
        tasks.submit('task-notes', const TaskSubmission(link: 'https://x.in')),
        throwsA(
          isA<ApiException>()
              .having((e) => e.statusCode, 'statusCode', 400)
              .having(
                (e) => e.message,
                'message',
                startsWith('This task is past its deadline.'),
              ),
        ),
      );
    });
  });
}
