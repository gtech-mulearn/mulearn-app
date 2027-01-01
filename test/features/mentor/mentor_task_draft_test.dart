import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_choices.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_draft.dart';
import 'package:mulearn_app/features/mentor/domain/entities/task_request_status.dart';

/// What a mentor fills in to propose a task: what must be fixed first, what
/// is sent, and that an edit sends only what changed.
void main() {
  const choices = MentorTaskChoices(
    interestGroups: [(id: 'ig-web', name: 'Web Development')],
    types: [
      (id: 'type-course', name: 'Course'),
      (id: 'type-project', name: 'Project'),
    ],
    levels: [(id: 'lvl-1', name: 'lvl1'), (id: 'lvl-2', name: 'lvl2')],
    skills: [
      (id: 'skill-dart', name: 'Dart'),
      (id: 'skill-flutter', name: 'Flutter'),
    ],
  );

  const task = MentorTask(
    id: 't-1',
    title: 'Build a page',
    hashtag: '#build-a-page',
    status: TaskRequestStatus.rejected,
    description: 'First line.\n\nSecond line.',
    karma: 100,
    interestGroup: 'Web Development',
    type: 'Course',
    level: 'lvl2',
    skills: [(id: 'skill-flutter', name: 'Flutter')],
  );

  const complete = MentorTaskDraft(
    title: ' Build a page ',
    hashtag: 'build-a-page',
    karma: 100,
    usageCount: 1,
    interestGroupId: 'ig-web',
    typeId: 'type-course',
  );

  group('a new task', () {
    test('starts at 100 karma, once per learner', () {
      final draft = MentorTaskDraft.blank(choices);

      expect(draft.karma, 100);
      expect(draft.usageCount, 1);
      expect(draft.title, '');
    });

    test('has the interest group picked only when there is just one', () {
      expect(MentorTaskDraft.blank(choices).interestGroupId, 'ig-web');
      expect(
        MentorTaskDraft.blank(
          choices.copyWith(
            interestGroups: [
              ...choices.interestGroups,
              (id: 'ig-ai', name: 'AI'),
            ],
          ),
        ).interestGroupId,
        isNull,
      );
      expect(
        MentorTaskDraft.blank(
          choices.copyWith(interestGroups: []),
        ).interestGroupId,
        isNull,
      );
    });

    test('sends trimmed text, and leaves out what is empty', () {
      expect(complete.problems(), isEmpty);
      expect(complete.toCreateJson(), {
        'title': 'Build a page',
        'hashtag': '#build-a-page',
        'karma': 100,
        'usage_count': 1,
        'ig': 'ig-web',
        'type': 'type-course',
      });
    });

    test('sends every field that is filled in', () {
      expect(
        complete
            .copyWith(
              description: ' Steps. ',
              levelId: 'lvl-2',
              skillIds: ['skill-dart'],
            )
            .toCreateJson(),
        {
          'title': 'Build a page',
          'hashtag': '#build-a-page',
          'description': 'Steps.',
          'karma': 100,
          'usage_count': 1,
          'ig': 'ig-web',
          'type': 'type-course',
          'level': 'lvl-2',
          'skill_ids': ['skill-dart'],
        },
      );
    });

    test('says what is missing, by the backend field', () {
      expect(const MentorTaskDraft(description: ' ').problems(), {
        'title': 'Add a title.',
        'hashtag': 'Add a hashtag.',
        'karma': 'Add the karma.',
        'usage_count': 'Add the usage count.',
        'ig': 'Pick an interest group.',
        'type': 'Pick a type.',
      });
    });
  });

  group('the hashtag', () {
    test('gets its one # however it is typed', () {
      for (final typed in [
        'git',
        '#git',
        ' #git ',
        '##git',
        '# git',
        '# #git',
      ]) {
        expect(complete.copyWith(hashtag: typed).tag, '#git', reason: typed);
      }
      expect(complete.copyWith(hashtag: ' # ').tag, '');
    });

    // The Discord bot takes the first word of a post as its hashtag.
    test('is one word', () {
      expect(complete.copyWith(hashtag: 'build a page').problems(), {
        'hashtag': 'Use one word, without spaces.',
      });
    });

    test('is 75 characters at most, # included', () {
      expect(complete.copyWith(hashtag: 'a' * 74).problems(), isEmpty);
      expect(complete.copyWith(hashtag: 'a' * 75).problems(), {
        'hashtag': 'Use 75 characters at most, with the #.',
      });
    });
  });

  test('the other limits', () {
    Map<String, String> problems({int? karma = 100, int? usage = 1}) =>
        complete.copyWith(karma: karma, usageCount: usage).problems();

    expect(problems(karma: 1), isEmpty);
    expect(problems(karma: 9999), isEmpty);
    expect(problems(karma: 0), {'karma': 'Use 1 to 9,999.'});
    expect(problems(karma: 10000), {'karma': 'Use 1 to 9,999.'});
    // Neither the dashboard nor the backend has an upper limit here.
    expect(problems(usage: 10000), isEmpty);
    expect(problems(usage: 0), {'usage_count': 'Use 1 or more.'});

    expect(complete.copyWith(title: 'a' * 75).problems(), isEmpty);
    expect(complete.copyWith(title: 'a' * 76).problems(), {
      'title': 'Use 75 characters at most.',
    });
    expect(complete.copyWith(description: 'a' * 5000).problems(), isEmpty);
    expect(complete.copyWith(description: 'a' * 5001).problems(), {
      'description': 'Use 5,000 characters at most.',
    });
  });

  // The backend counts characters. An emoji is one, though Dart's String
  // holds it as two.
  test('an emoji counts as one character', () {
    expect(
      complete
          .copyWith(
            title: '🚀' * 75,
            hashtag: '🚀' * 74,
            description: '🚀' * 5000,
          )
          .problems(),
      isEmpty,
    );
    expect(
      complete
          .copyWith(
            title: '🚀' * 76,
            hashtag: '🚀' * 75,
            description: '🚀' * 5001,
          )
          .problems()
          .keys,
      ['title', 'hashtag', 'description'],
    );
  });

  group('an edit', () {
    final before = MentorTaskDraft.of(task, choices);

    test('starts from the task, its names matched to ids', () {
      expect(
        before,
        const MentorTaskDraft(
          title: 'Build a page',
          hashtag: '#build-a-page',
          description: 'First line.\n\nSecond line.',
          karma: 100,
          usageCount: 1,
          interestGroupId: 'ig-web',
          typeId: 'type-course',
          levelId: 'lvl-2',
          skillIds: ['skill-flutter'],
        ),
      );
    });

    test('starts with the numbers the task has', () {
      final draft = MentorTaskDraft.of(
        task.copyWith(karma: 250, usageCount: 3),
        choices,
      );

      expect((draft.karma, draft.usageCount), (250, 3));
    });

    test('matches names whatever their letter case', () {
      final other = task.copyWith(
        interestGroup: 'web development',
        type: ' COURSE ',
      );
      final draft = MentorTaskDraft.of(other, choices);

      expect(draft.interestGroupId, 'ig-web');
      expect(draft.typeId, 'type-course');
      expect(choices.including(other), choices);
    });

    test('sends nothing when nothing changed', () {
      expect(before.toUpdateJson(before), isEmpty);
      expect(
        before
            .copyWith(
              title: ' Build a page ',
              hashtag: 'build-a-page',
              description: 'First line.\n\nSecond line.\n',
            )
            .toUpdateJson(before),
        isEmpty,
      );
    });

    test('sends only what changed', () {
      expect(before.copyWith(title: 'Build two').toUpdateJson(before), {
        'title': 'Build two',
      });
      expect(
        before
            .copyWith(
              hashtag: 'two',
              karma: 50,
              usageCount: 3,
              typeId: 'type-project',
            )
            .toUpdateJson(before),
        {
          'hashtag': '#two',
          'karma': 50,
          'usage_count': 3,
          'type': 'type-project',
        },
      );
    });

    test('clears a description or level with null', () {
      expect(
        before.copyWith(description: ' ', levelId: null).toUpdateJson(before),
        {'description': null, 'level': null},
      );
    });

    // Leaving skill_ids out keeps the skills; sending [] deletes them.
    test('sends skills only when they changed, whatever their order', () {
      final two = before.copyWith(skillIds: ['skill-dart', 'skill-flutter']);

      expect(two.toUpdateJson(before), {
        'skill_ids': ['skill-dart', 'skill-flutter'],
      });
      expect(before.copyWith(skillIds: ['skill-dart']).toUpdateJson(before), {
        'skill_ids': ['skill-dart'],
      });
      expect(before.copyWith(skillIds: []).toUpdateJson(before), {
        'skill_ids': <String>[],
      });
      expect(
        two
            .copyWith(skillIds: ['skill-flutter', 'skill-dart'])
            .toUpdateJson(two),
        isEmpty,
      );
    });

    // The backend refuses an unchanged group the mentor has left.
    test('keeps a group, type or level that is no longer offered', () {
      const gone = MentorTaskChoices(
        interestGroups: [(id: 'ig-ai', name: 'AI')],
        types: [(id: 'type-project', name: 'Project')],
        levels: [],
        skills: [],
      );
      final all = gone.including(task);
      final start = MentorTaskDraft.of(task, gone);

      expect(all.interestGroups.map((c) => c.name), ['Web Development', 'AI']);
      expect(all.types.map((c) => c.name), ['Course', 'Project']);
      expect(all.levels.map((c) => c.name), ['lvl2']);
      expect(all.skills.map((c) => c.name), ['Flutter']);
      expect(gone.goneSkills(task), task.skills);
      expect(choices.goneSkills(task), isEmpty);
      // The form can show each as picked…
      expect(start.interestGroupId, all.interestGroups.first.id);
      expect(start.typeId, all.types.first.id);
      expect(start.levelId, all.levels.first.id);
      // …and saving something else doesn't send them.
      expect(start.problems(before: start), isEmpty);
      expect(start.copyWith(title: 'New').toUpdateJson(start), {
        'title': 'New',
      });
      expect(start.copyWith(interestGroupId: 'ig-ai').toUpdateJson(start), {
        'ig': 'ig-ai',
      });
    });

    group('of a task that changed elsewhere meanwhile', () {
      Set<String> replaces(MentorTaskDraft mine, MentorTask now) =>
          mine.replaces(MentorTaskDraft.of(now, choices), before: before);
      final mine = before.copyWith(
        title: 'Mine',
        hashtag: 'mine',
        description: 'Mine.',
        karma: 50,
        usageCount: 5,
        interestGroupId: 'ig-ai',
        typeId: 'type-project',
        levelId: 'lvl-1',
        skillIds: ['skill-dart'],
      );
      final theirs = task.copyWith(
        title: 'Theirs',
        hashtag: '#theirs',
        description: null,
        karma: 70,
        usageCount: 7,
        interestGroup: 'Cyber Security',
        type: 'Quiz',
        level: null,
        skills: [],
      );

      test('replaces a newer value in each field it sends', () {
        expect(replaces(mine, theirs), mine.toUpdateJson(before).keys.toSet());
        expect(replaces(mine, theirs), hasLength(9));
        expect(replaces(before.copyWith(karma: 50), theirs), {'karma'});
      });

      test('replaces nothing when it sends other fields', () {
        expect(
          replaces(before.copyWith(title: 'Mine'), task.copyWith(karma: 70)),
          isEmpty,
        );
        expect(replaces(before, theirs), isEmpty);
        expect(replaces(mine, task), isEmpty);
      });

      // Such as when the reply to an earlier save got lost.
      test('replaces nothing when the newer value is the same', () {
        expect(
          replaces(
            mine.copyWith(interestGroupId: 'ig-web'),
            task.copyWith(
              title: 'Mine',
              hashtag: '#mine',
              description: 'Mine.',
              karma: 50,
              usageCount: 5,
              type: 'Project',
              level: 'lvl1',
              skills: [(id: 'skill-dart', name: 'Dart')],
            ),
          ),
          isEmpty,
        );
      });

      test('goes on with the newer values, and its own changes', () {
        final now = MentorTaskDraft.of(theirs, choices);

        expect(mine.onto(now, before: before), mine);
        expect(before.onto(now, before: before), now);
        for (final (change, expected) in [
          (
            before.copyWith(title: 'Mine', interestGroupId: 'ig-ai'),
            now.copyWith(title: 'Mine', interestGroupId: 'ig-ai'),
          ),
          (
            before.copyWith(hashtag: 'mine', typeId: 'type-project'),
            now.copyWith(hashtag: 'mine', typeId: 'type-project'),
          ),
          (
            before.copyWith(description: 'Mine.', levelId: 'lvl-1'),
            now.copyWith(description: 'Mine.', levelId: 'lvl-1'),
          ),
          (
            before.copyWith(karma: 50, skillIds: ['skill-dart']),
            now.copyWith(karma: 50, skillIds: ['skill-dart']),
          ),
          (before.copyWith(usageCount: 5), now.copyWith(usageCount: 5)),
          // Taken off, not left alone.
          (
            before.copyWith(karma: null, levelId: null, skillIds: []),
            now.copyWith(karma: null, levelId: null, skillIds: []),
          ),
        ]) {
          expect(change.onto(now, before: before), expected);
        }
      });
    });

    test('checks only what it sends', () {
      // The Admin's own endpoint takes any number, or no karma at all.
      final odd = MentorTaskDraft.of(
        task.copyWith(karma: null, usageCount: -1, title: 'a' * 80),
        choices,
      );

      expect(odd.problems(before: odd), isEmpty);
      expect(odd.copyWith(karma: 0).problems(before: odd), {
        'karma': 'Use 1 to 9,999.',
      });
      expect(before.copyWith(karma: null).problems(before: before), {
        'karma': 'Add the karma.',
      });
      expect(before.copyWith(title: ' ').problems(before: before), {
        'title': 'Add a title.',
      });
    });
  });
}
