/// An interest group, task type or level a task can be given.
typedef TaskChoice = ({String id, String name});

/// What a task's interest group, type and level are picked from
/// (`task/ig/`, `task/task-types/`, `task/level/`). Short lists: every IG,
/// a handful of types, the levels in order.
class TaskChoices {
  const TaskChoices({
    required this.interestGroups,
    required this.types,
    required this.levels,
  });

  final List<TaskChoice> interestGroups;
  final List<TaskChoice> types;
  final List<TaskChoice> levels;

  static String? _nameIn(List<TaskChoice> choices, String? id) {
    if (id == null) return null;
    for (final choice in choices) {
      if (choice.id == id) return choice.name;
    }
    return null;
  }

  String? interestGroupName(String? id) => _nameIn(interestGroups, id);

  String? typeName(String? id) => _nameIn(types, id);

  String? levelName(String? id) => _nameIn(levels, id);
}
