import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_task.freezed.dart';

/// A row of the task list (`TaskListSerializer`): the interest group, type
/// and level by name.
@freezed
abstract class AdminTaskRow with _$AdminTaskRow {
  const factory AdminTaskRow({
    required String id,
    required String title,
    required String hashtag,
    required bool active,
    int? karma,
    @Default(false) bool variableKarma,
    String? interestGroup,
    String? type,
    String? level,
  }) = _AdminTaskRow;
}

/// One page of tasks, with the total the backend reports.
typedef AdminTaskPage = ({List<AdminTaskRow> items, bool hasNext, int count});

/// One task as its edit form reads it (`TaskModifySerializer`): the
/// interest group, type and level by id.
@freezed
abstract class AdminTask with _$AdminTask {
  const factory AdminTask({
    required String id,
    required String title,
    required String hashtag,
    required bool active,
    String? description,
    int? karma,

    /// The dashboard's "Variable karma" flag.
    @Default(false) bool variableKarma,

    /// The dashboard's "Usage count" (1 unless set).
    @Default(1) int usageCount,
    String? interestGroupId,
    String? typeId,
    String? levelId,
  }) = _AdminTask;
}
