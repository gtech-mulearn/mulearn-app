import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task.dart';

/// What an edit changes. A null field stays as it is; an empty
/// [description], [interestGroupId] or [levelId] clears it.
class TaskChanges {
  const TaskChanges({
    this.title,
    this.hashtag,
    this.description,
    this.karma,
    this.variableKarma,
    this.usageCount,
    this.interestGroupId,
    this.typeId,
    this.levelId,
  });

  /// The fields of a form that differ from [original]. Text is trimmed,
  /// and text that only gained or lost spaces at its ends is unchanged. A
  /// null [interestGroupId] or [levelId] means none.
  factory TaskChanges.diff(
    AdminTask original, {
    required String title,
    required String hashtag,
    required String description,
    required int? karma,
    required bool variableKarma,
    required int usageCount,
    required String? interestGroupId,
    required String? typeId,
    required String? levelId,
  }) {
    String? text(String value, String? before) {
      final now = value.trim();
      return now == (before ?? '').trim() ? null : now;
    }

    String? choice(String? value, String? before) =>
        value == before ? null : value ?? '';

    return TaskChanges(
      title: text(title, original.title),
      hashtag: text(hashtag, original.hashtag),
      description: text(description, original.description),
      karma: karma == original.karma ? null : karma,
      variableKarma: variableKarma == original.variableKarma
          ? null
          : variableKarma,
      usageCount: usageCount == original.usageCount ? null : usageCount,
      interestGroupId: choice(interestGroupId, original.interestGroupId),
      typeId: typeId == original.typeId ? null : typeId,
      levelId: choice(levelId, original.levelId),
    );
  }

  final String? title;
  final String? hashtag;
  final String? description;
  final int? karma;
  final bool? variableKarma;
  final int? usageCount;
  final String? interestGroupId;
  final String? typeId;
  final String? levelId;

  /// Nothing to save.
  bool get isEmpty =>
      title == null &&
      hashtag == null &&
      description == null &&
      karma == null &&
      variableKarma == null &&
      usageCount == null &&
      interestGroupId == null &&
      typeId == null &&
      levelId == null;
}
