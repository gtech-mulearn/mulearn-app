import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_choices.dart';

part 'mentor_task_draft.freezed.dart';

/// What a mentor fills in to propose a task or to change one. Fields go
/// under the backend's names (`hashtag`, `usage_count`, `ig`…), in what is
/// sent and in [problems].
@freezed
abstract class MentorTaskDraft with _$MentorTaskDraft {
  const factory MentorTaskDraft({
    @Default('') String title,

    /// As typed, with or without its "#".
    @Default('') String hashtag,
    @Default('') String description,

    /// Null while the field holds no whole number.
    int? karma,

    /// How many times one learner can earn the task.
    int? usageCount,
    String? interestGroupId,
    String? typeId,
    String? levelId,
    @Default(<String>[]) List<String> skillIds,
  }) = _MentorTaskDraft;

  const MentorTaskDraft._();

  /// A new task, with the dashboard's starting values and the interest
  /// group picked when there is only one.
  factory MentorTaskDraft.blank(MentorTaskChoices choices) => MentorTaskDraft(
    karma: 100,
    usageCount: 1,
    interestGroupId: choices.interestGroups.length == 1
        ? choices.interestGroups.single.id
        : null,
  );

  /// [task] as its edit form starts, its choices found by name.
  factory MentorTaskDraft.of(MentorTask task, MentorTaskChoices choices) {
    final all = choices.including(task);
    return MentorTaskDraft(
      title: task.title,
      hashtag: task.hashtag,
      description: task.description ?? '',
      karma: task.karma,
      usageCount: task.usageCount,
      interestGroupId: MentorTaskChoices.idOf(
        all.interestGroups,
        task.interestGroup,
      ),
      typeId: MentorTaskChoices.idOf(all.types, task.type),
      levelId: MentorTaskChoices.idOf(all.levels, task.level),
      skillIds: [for (final skill in task.skills) skill.id],
    );
  }

  /// The backend's column widths for the title and the hashtag, # included.
  static const titleMax = 75;
  static const hashtagMax = 75;

  static const _descriptionMax = 5000;

  /// The dashboard's upper limit for karma. The backend has none.
  static const _karmaMax = 9999;

  /// The hashtag as the backend stores it: one "#" and the text.
  String get tag {
    final text = hashtag.trim().replaceFirst(RegExp(r'^[#\s]+'), '');
    return text.isEmpty ? '' : '#$text';
  }

  Map<String, Object?> _fields() {
    final about = description.trim();
    return {
      'title': title.trim(),
      'hashtag': tag,
      'description': about.isEmpty ? null : about,
      'karma': karma,
      'usage_count': usageCount,
      'ig': interestGroupId,
      'type': typeId,
      'level': levelId,
      'skill_ids': skillIds,
    };
  }

  /// `POST mentor/tasks/`: what is empty is left out.
  Map<String, Object?> toCreateJson() => {
    for (final MapEntry(:key, :value) in _fields().entries)
      if (value != null && !(value is List && value.isEmpty)) key: value,
  };

  /// `PUT mentor/tasks/<id>/`: only what differs from [before], the task as
  /// the form knows it. Sending more does harm: the backend refuses an
  /// unchanged group the mentor has left, and `skill_ids: []` deletes the
  /// skills. An empty one does something too: every PUT puts the task back
  /// in review.
  Map<String, Object?> toUpdateJson(MentorTaskDraft before) {
    final was = before._fields();
    return {
      for (final MapEntry(:key, :value) in _fields().entries)
        if (!_same(value, was[key])) key: value,
    };
  }

  Set<String> _changedSince(MentorTaskDraft before) =>
      toUpdateJson(before).keys.toSet();

  /// The fields where this edit of [before] would replace what someone else
  /// changed since: the task is [now].
  Set<String> replaces(MentorTaskDraft now, {required MentorTaskDraft before}) {
    final changes = _changedSince(before).intersection(_changedSince(now));
    return changes.intersection(now._changedSince(before));
  }

  /// The task as it is [now], with what this edit of [before] changed.
  MentorTaskDraft onto(MentorTaskDraft now, {required MentorTaskDraft before}) {
    final changed = _changedSince(before);
    MentorTaskDraft from(String field) => changed.contains(field) ? this : now;
    return MentorTaskDraft(
      title: from('title').title,
      hashtag: from('hashtag').hashtag,
      description: from('description').description,
      karma: from('karma').karma,
      usageCount: from('usage_count').usageCount,
      interestGroupId: from('ig').interestGroupId,
      typeId: from('type').typeId,
      levelId: from('level').levelId,
      skillIds: from('skill_ids').skillIds,
    );
  }

  static bool _same(Object? a, Object? b) => a is List && b is List
      ? a.length == b.length && a.toSet().containsAll(b)
      : a == b;

  /// What to fix before this can be sent, by the backend's field, so these
  /// and the server's own errors show in the same places. In an edit of
  /// [before], only what would be sent is checked.
  Map<String, String> problems({MentorTaskDraft? before}) {
    final sent = before == null ? _fields() : toUpdateJson(before);
    final found = {
      'title': switch (_length(title)) {
        0 => 'Add a title.',
        > titleMax => 'Use $titleMax characters at most.',
        _ => null,
      },
      'hashtag': switch (tag) {
        '' => 'Add a hashtag.',
        // The Discord bot takes the first word of a post as its hashtag.
        final t when t.contains(RegExp(r'\s')) =>
          'Use one word, without spaces.',
        final t when _length(t) > hashtagMax =>
          'Use $hashtagMax characters at most, with the #.',
        _ => null,
      },
      'description': _length(description) > _descriptionMax
          ? 'Use 5,000 characters at most.'
          : null,
      'karma': switch (karma) {
        null => 'Add the karma.',
        < 1 || > _karmaMax => 'Use 1 to 9,999.',
        _ => null,
      },
      'usage_count': switch (usageCount) {
        null => 'Add the usage count.',
        < 1 => 'Use 1 or more.',
        _ => null,
      },
      'ig': interestGroupId == null ? 'Pick an interest group.' : null,
      'type': typeId == null ? 'Pick a type.' : null,
    };
    return {
      for (final MapEntry(:key, :value) in found.entries)
        if (value != null && sent.containsKey(key)) key: value,
    };
  }

  /// How long the backend finds [text]: it trims, then counts characters, so
  /// an emoji is one.
  static int _length(String text) => text.trim().runes.length;
}
