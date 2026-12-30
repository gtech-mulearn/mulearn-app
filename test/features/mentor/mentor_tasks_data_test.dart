import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/mentor/data/mentor_tasks_data.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_draft.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_filter.dart';
import 'package:mulearn_app/features/mentor/domain/entities/task_request_status.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';

const _tasks = '/api/v1/dashboard/mentor/tasks';

/// The tasks a mentor proposed: reading the backend's rows, and what each
/// call sends.
void main() {
  late FakeHttpAdapter adapter;
  late MentorTasksRepositoryImpl repository;

  FakeResponse fixture(String name, [int status = 200]) =>
      FakeResponse(status, loadFixture('serializer/$name'));

  setUpAll(() => FlavorConfig.initialize(Flavor.dev));

  setUp(() {
    adapter = FakeHttpAdapter({
      'GET $_tasks/': (_) => fixture('mentor_tasks'),
      'GET $_tasks/task-1/': (_) => fixture('mentor_task_detail'),
      'GET $_tasks/ig-dropdown/': (_) =>
          FakeResponse(200, loadFixture('dev/mentor_ig_dropdown')),
      'GET /api/v1/dashboard/task/task-types/': (_) =>
          fixture('mentor_task_types'),
      'GET /api/v1/dashboard/task/level/': (_) => fixture('mentor_task_levels'),
      'GET /api/v1/dashboard/skill/dropdown/': (_) =>
          fixture('mentor_task_skills'),
    });
    repository = MentorTasksRepositoryImpl(
      MentorTasksRemoteDataSource(fakeDio(adapter)),
    );
  });

  group('the list', () {
    test('reads every status, and a task without karma or level', () async {
      final page = await repository.list(
        pageIndex: 1,
        filter: const MentorTaskFilter(),
      );

      expect(page.count, 4);
      expect(page.hasNext, isFalse);
      expect(page.items.map((t) => (t.id, t.status, t.karma, t.level)), [
        ('task-4', TaskRequestStatus.changesRequested, null, null),
        ('task-3', TaskRequestStatus.rejected, 30, 'lvl2'),
        ('task-2', TaskRequestStatus.approved, 20, 'lvl2'),
        ('task-1', TaskRequestStatus.pending, 10, 'lvl2'),
      ]);
      expect(page.items.map((t) => t.reviewerNote), [
        'Add clear steps.',
        'Too close to an existing task.',
        null,
        null,
      ]);
      expect(page.items.map((t) => t.active), [false, false, true, false]);
      expect(page.items.map((t) => t.reviewedAt), [
        DateTime.utc(2026, 12, 6, 9, 30),
        DateTime.utc(2026, 12, 6, 9, 30),
        DateTime.utc(2026, 12, 6, 9, 30),
        null,
      ]);
    });

    test('says when there are more, and how many in all', () async {
      adapter.routes['GET $_tasks/'] = (_) =>
          fixture('mentor_tasks_first_page');

      final page = await repository.list(
        pageIndex: 1,
        filter: const MentorTaskFilter(),
      );
      expect((page.items.length, page.hasNext, page.count), (1, true, 4));
    });

    // Without a sort the backend orders by a random id.
    test('asks for the newest first, 20 a page', () async {
      await repository.list(pageIndex: 2, filter: const MentorTaskFilter());

      expect(adapter.requests.single.uri.queryParameters, {
        'pageIndex': '2',
        'perPage': '20',
        'sortBy': '-created_at',
      });
    });

    test('searches trimmed, and filters by the backend status', () async {
      for (final (status, value) in [
        (TaskRequestStatus.pending, 'pending'),
        (TaskRequestStatus.changesRequested, 'changes_requested'),
        (TaskRequestStatus.rejected, 'rejected'),
        (TaskRequestStatus.approved, 'approved'),
      ]) {
        adapter.requests.clear();
        await repository.list(
          pageIndex: 1,
          filter: MentorTaskFilter(search: ' git ', status: status),
        );
        expect(
          adapter.requests.single.uri.queryParameters,
          allOf(
            containsPair('search', 'git'),
            containsPair('approval_status', value),
          ),
        );
      }

      adapter.requests.clear();
      await repository.list(
        pageIndex: 1,
        filter: const MentorTaskFilter(search: '  '),
      );
      expect(
        adapter.requests.single.uri.queryParameters.keys,
        isNot(contains('search')),
      );
    });

    test('a status it does not know is kept, a broken row skipped', () async {
      final body = loadFixture('serializer/mentor_tasks');
      final response = body['response'] as Map<String, dynamic>;
      final rows = (response['data'] as List).cast<Map<String, dynamic>>();
      adapter.routes['GET $_tasks/'] = (_) => FakeResponse(200, {
        ...body,
        'response': {
          ...response,
          'data': [
            {...rows[0], 'approval_status': 'on_hold'},
            {...rows[1], 'approval_status': ' Pending '},
            {...rows[2], 'id': null},
          ],
        },
      });

      final page = await repository.list(
        pageIndex: 1,
        filter: const MentorTaskFilter(),
      );
      expect(page.items.map((t) => t.status), [
        TaskRequestStatus.unknown,
        TaskRequestStatus.pending,
      ]);
    });

    test('a count asks for one row, of one status or of all', () async {
      expect(await repository.count(TaskRequestStatus.changesRequested), 4);
      expect(await repository.count(), 4);
      expect(adapter.requests.map((r) => r.uri.queryParameters), [
        {
          'pageIndex': '1',
          'perPage': '1',
          'approval_status': 'changes_requested',
        },
        {'pageIndex': '1', 'perPage': '1'},
      ]);
    });
  });

  group('one task', () {
    test('reads its fields', () async {
      final task = await repository.get('task-1');

      expect(task.title, 'Task 1');
      expect(task.hashtag, '#task-1');
      expect(task.description, 'First line.\n\nSecond line.');
      expect(task.karma, 10);
      expect(task.usageCount, 1);
      expect(task.interestGroup, 'Web Development');
      expect(task.type, 'Course');
      expect(task.level, 'lvl2');
      expect(task.skills, [(id: 'skill-flutter', name: 'Flutter')]);
      expect(task.createdAt, isNotNull);
      expect(task.reviewedAt, isNull);
    });

    test('reads its karma and how often it can be earned', () async {
      final body = loadFixture('serializer/mentor_task_detail');
      final response = body['response'] as Map<String, dynamic>;
      adapter.routes['GET $_tasks/task-1/'] = (_) => FakeResponse(200, {
        ...body,
        'response': {...response, 'karma': 250, 'usage_count': 3},
      });

      final task = await repository.get('task-1');
      expect((task.karma, task.usageCount), (250, 3));
      expect(
        (task.bonusKarma, task.bonusUntil, task.variableKarma),
        (null, null, false),
      );
    });

    test('reads a bonus with its end, and variable karma', () async {
      final body = loadFixture('serializer/mentor_task_detail');
      final response = body['response'] as Map<String, dynamic>;
      adapter.routes['GET $_tasks/task-1/'] = (_) => FakeResponse(200, {
        ...body,
        'response': {
          ...response,
          'bonus_karma': 50,
          'bonus_time': '2026-12-31T18:30:00Z',
          'variable_karma': true,
        },
      });

      final task = await repository.get('task-1');
      expect(
        (task.bonusKarma, task.bonusUntil, task.variableKarma),
        (50, DateTime.utc(2026, 12, 31, 18, 30), true),
      );
    });

    test('reads blank text as none', () async {
      final body = loadFixture('serializer/mentor_task_detail');
      final response = body['response'] as Map<String, dynamic>;
      adapter.routes['GET $_tasks/task-1/'] = (_) => FakeResponse(200, {
        ...body,
        'response': {
          ...response,
          for (final field in [
            'title',
            'description',
            'ig',
            'type',
            'level',
            'rejection_reason',
          ])
            field: ' ',
        },
      });

      final task = await repository.get('task-1');
      expect(task.title, 'Untitled task');
      expect([
        task.description,
        task.interestGroup,
        task.type,
        task.level,
        task.reviewerNote,
      ], everyElement(isNull));
    });

    test('that is gone, or not theirs, is "not found"', () async {
      adapter.routes['GET $_tasks/gone/'] = (_) =>
          fixture('mentor_task_missing', 400);

      await expectLater(
        repository.get('gone'),
        throwsA(
          isA<ApiException>()
              .having((e) => e.kind, 'kind', ApiErrorKind.notFound)
              .having((e) => e.message, 'message', 'Task not found.'),
        ),
      );
    });
  });

  test('the choices: own groups, and all types, levels and skills', () async {
    final choices = await repository.choices();

    expect(choices.interestGroups.map((c) => c.name), ['Web Development']);
    expect(choices.types, [
      (id: 'type-course', name: 'Course'),
      (id: 'type-project', name: 'Project'),
    ]);
    expect(choices.levels.map((c) => c.id), ['lvl-1', 'lvl-2']);
    expect(choices.skills.map((c) => c.name), ['Dart', 'Flutter']);
  });

  test('choices go by name, except levels; a row lacking either part is '
      'skipped', () async {
    FakeResponse rows(String key) => FakeResponse(200, {
      ...loadFixture('serializer/mentor_task_types'),
      'response': [
        {'id': 'b', key: 'Beta'},
        {'id': 'a', key: ' alpha '},
        {'id': null, key: 'No id'},
        {'id': 'no-name', key: ' '},
        {'id': 'no-name-2'},
      ],
    });
    adapter.routes['GET $_tasks/ig-dropdown/'] = (_) => rows('name');
    adapter.routes['GET /api/v1/dashboard/task/task-types/'] = (_) =>
        rows('title');
    adapter.routes['GET /api/v1/dashboard/task/level/'] = (_) => rows('name');
    adapter.routes['GET /api/v1/dashboard/skill/dropdown/'] = (_) =>
        rows('name');

    final choices = await repository.choices();
    const byName = [(id: 'a', name: 'alpha'), (id: 'b', name: 'Beta')];
    expect(choices.interestGroups, byName);
    expect(choices.types, byName);
    expect(choices.skills, byName);
    expect(choices.levels, byName.reversed);
  });

  group('writing', () {
    const draft = MentorTaskDraft(
      title: 'Build a page',
      hashtag: 'build-a-page',
      karma: 100,
      usageCount: 1,
      interestGroupId: 'ig-web',
      typeId: 'type-course',
    );

    test('proposing sends the draft and returns the message', () async {
      adapter.routes['POST $_tasks/'] = (_) => const FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {
          'general': ['Task submitted for approval.'],
        },
        'response': <String, Object>{},
      });

      expect(await repository.propose(draft), 'Task submitted for approval.');
      expect(adapter.requests.single.data, draft.toCreateJson());
    });

    test('a refusal names each field', () async {
      adapter.routes['POST $_tasks/'] = (_) =>
          fixture('mentor_task_invalid', 400);

      await expectLater(
        repository.propose(draft),
        throwsA(
          isA<ApiException>()
              .having(
                (e) => e.errorFor('ig'),
                'ig',
                'You are not assigned as a mentor for this Interest Group.',
              )
              .having(
                (e) => e.errorFor('description'),
                'description',
                'Value contains disallowed HTML/script content.',
              ),
        ),
      );
    });

    test('an edit puts only what changed', () async {
      adapter.routes['PUT $_tasks/task-1/'] = (_) => const FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {
          'general': ['Task updated and re-submitted for approval.'],
        },
        'response': <String, Object>{},
      });

      expect(
        await repository.update(
          'task-1',
          draft.copyWith(title: 'Build two'),
          before: draft,
        ),
        'Task updated and re-submitted for approval.',
      );
      expect(adapter.requests.single.data, {'title': 'Build two'});
    });

    test('deleting a task that is not waiting is refused', () async {
      adapter.routes['DELETE $_tasks/task-2/'] = (_) =>
          fixture('mentor_task_delete_refused', 400);

      await expectLater(
        repository.delete('task-2'),
        throwsA(
          isA<ApiException>().having(
            (e) => e.message,
            'message',
            "Cannot delete a task with status 'approved'. Only pending tasks "
                'can be deleted.',
          ),
        ),
      );
    });
  });

  // The screens show what the backend said, whichever call it refused.
  test('every call hands on the reason for a refusal', () async {
    const draft = MentorTaskDraft(title: 'A');
    for (final MapEntry(key: route, value: call) in {
      'GET $_tasks/': () =>
          repository.list(pageIndex: 1, filter: const MentorTaskFilter()),
      'GET $_tasks/task-1/': () => repository.get('task-1'),
      'GET $_tasks/ig-dropdown/': () => repository.choices(),
      'POST $_tasks/': () => repository.propose(draft),
      'PUT $_tasks/task-1/': () => repository.update(
        'task-1',
        draft,
        before: const MentorTaskDraft(title: 'B'),
      ),
      'DELETE $_tasks/task-1/': () => repository.delete('task-1'),
    }.entries) {
      adapter.routes[route] = (_) => fixture('mentor_task_deactivated', 403);
      await expectLater(
        call(),
        throwsA(
          isA<ApiException>().having(
            (e) => e.message,
            'message',
            startsWith('Your mentor account is deactivated.'),
          ),
        ),
        reason: route,
      );
    }
    await expectLater(
      repository.count(TaskRequestStatus.pending),
      throwsA(isA<ApiException>()),
    );
  });

  test('what each status allows', () {
    expect(TaskRequestStatus.values.where((s) => s.canEdit), [
      TaskRequestStatus.pending,
      TaskRequestStatus.changesRequested,
      TaskRequestStatus.rejected,
    ]);
    expect(TaskRequestStatus.values.where((s) => s.canDelete), [
      TaskRequestStatus.pending,
    ]);
  });

  test('a task has moved on when its review or its availability changed', () {
    const task = MentorTask(
      id: 'task-1',
      title: 'Task 1',
      hashtag: '#task-1',
      status: TaskRequestStatus.changesRequested,
      reviewerNote: 'Add steps.',
    );
    for (final (now, movedOn) in [
      (task, false),
      (task.copyWith(title: 'Task one', karma: 50), false),
      (task.copyWith(status: TaskRequestStatus.rejected), true),
      (task.copyWith(reviewerNote: 'Add more steps.'), true),
      (task.copyWith(active: true), true),
    ]) {
      expect(now.hasMovedOnSince(task), movedOn, reason: '$now');
    }
  });
}
