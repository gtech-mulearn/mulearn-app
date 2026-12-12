import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/admin_tasks/data/admin_tasks_data.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task_filter.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/task_changes.dart';

/// The task list's query, the edit's PUT body, and reading the backend's
/// shapes.
void main() {
  group('list query', () {
    test('newest first, 20 a page, nothing else by default', () {
      expect(AdminTasksRepositoryImpl.query(1, const AdminTaskFilter()), {
        'pageIndex': 1,
        'perPage': 20,
        'sortBy': '-created_at',
      });
    });

    test('search is trimmed and a source uses the backend value', () {
      for (final (source, value) in [
        (TaskSource.platform, 'platform'),
        (TaskSource.company, 'company'),
        (TaskSource.igMentor, 'ig_mentor'),
        (TaskSource.campusMentor, 'campus_mentor'),
      ]) {
        expect(
          AdminTasksRepositoryImpl.query(
            3,
            AdminTaskFilter(search: ' git ', source: source),
          ),
          {
            'pageIndex': 3,
            'perPage': 20,
            'sortBy': '-created_at',
            'search': 'git',
            'task_source': value,
          },
        );
      }
    });

    test('a blank search is left out', () {
      expect(
        AdminTasksRepositoryImpl.query(1, const AdminTaskFilter(search: '  ')),
        isNot(contains('search')),
      );
    });
  });

  group('edit', () {
    const original = AdminTask(
      id: 't-1',
      title: 'Intro to Git',
      hashtag: '#intro-to-git',
      active: true,
      description: 'Push your first commit.',
      karma: 200,
      interestGroupId: 'ig-1',
      typeId: 'type-1',
      levelId: 'level-2',
    );

    TaskChanges diff({
      String title = 'Intro to Git',
      String hashtag = '#intro-to-git',
      String description = 'Push your first commit.',
      int? karma = 200,
      bool variableKarma = false,
      int usageCount = 1,
      String? interestGroupId = 'ig-1',
      String? typeId = 'type-1',
      String? levelId = 'level-2',
    }) => TaskChanges.diff(
      original,
      title: title,
      hashtag: hashtag,
      description: description,
      karma: karma,
      variableKarma: variableKarma,
      usageCount: usageCount,
      interestGroupId: interestGroupId,
      typeId: typeId,
      levelId: levelId,
    );

    Map<String, Object?> body(TaskChanges changes) =>
        AdminTasksRepositoryImpl.body(changes);

    test('an untouched form changes nothing', () {
      expect(diff().isEmpty, isTrue);
      expect(diff(title: ' Intro to Git  ').isEmpty, isTrue);
      expect(body(diff()), isEmpty);
    });

    test('each changed field goes out alone, under its backend name', () {
      expect(body(diff(title: 'Git basics')), {'title': 'Git basics'});
      expect(body(diff(hashtag: '#git')), {'hashtag': '#git'});
      expect(body(diff(karma: 300)), {'karma': 300});
      expect(body(diff(variableKarma: true)), {'variable_karma': true});
      expect(body(diff(usageCount: 3)), {'usage_count': 3});
      expect(body(diff(interestGroupId: 'ig-2')), {'ig': 'ig-2'});
      expect(body(diff(typeId: 'type-2')), {'type': 'type-2'});
      expect(body(diff(levelId: 'level-1')), {'level': 'level-1'});
    });

    test('cleared description, interest group and level are null', () {
      expect(
        body(diff(description: '', interestGroupId: null, levelId: null)),
        {'description': null, 'ig': null, 'level': null},
      );
    });
  });

  group('reading', () {
    test('a page of rows, tolerating gaps', () {
      final page = AdminTasksRepositoryImpl.parsePage({
        'data': [
          {
            'id': 't-1',
            'title': 'Intro to Git',
            'hashtag': '#intro-to-git',
            'karma': 200,
            'active': false,
            'variable_karma': true,
            'ig': 'Web Development',
            'type': 'Practice',
            'level': null,
          },
          {'id': 't-2', 'title': ' ', 'hashtag': null, 'karma': '50'},
        ],
        'pagination': {'count': 41, 'totalPages': 3, 'isNext': true},
      });

      expect(page.count, 41);
      expect(page.hasNext, isTrue);
      expect(
        page.items.first,
        const AdminTaskRow(
          id: 't-1',
          title: 'Intro to Git',
          hashtag: '#intro-to-git',
          active: false,
          karma: 200,
          variableKarma: true,
          interestGroup: 'Web Development',
          type: 'Practice',
        ),
      );
      expect(page.items.last.title, 'Untitled task');
      expect(page.items.last.active, isTrue);
      expect(page.items.last.karma, 50);
    });

    test('choices skip rows without an id or a name', () {
      expect(
        AdminTasksRepositoryImpl.parseChoices([
          {'id': 'type-1', 'title': 'Practice'},
          {'id': 'type-2', 'title': ''},
          {'title': 'No id'},
          'junk',
        ], 'title'),
        [(id: 'type-1', name: 'Practice')],
      );
    });
  });
}
