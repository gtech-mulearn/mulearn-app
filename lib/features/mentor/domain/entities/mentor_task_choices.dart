import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_application_form.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';

part 'mentor_task_choices.freezed.dart';

/// What a proposed task picks from: the interest groups the mentor is
/// assigned to, and every type, level (in order) and active skill.
@freezed
abstract class MentorTaskChoices with _$MentorTaskChoices {
  const factory MentorTaskChoices({
    required List<MentorChoice> interestGroups,
    required List<MentorChoice> types,
    required List<MentorChoice> levels,
    required List<MentorChoice> skills,
  }) = _MentorTaskChoices;

  const MentorTaskChoices._();

  /// The id of the choice called [name], ignoring letter case.
  static String? idOf(List<MentorChoice> choices, String? name) {
    final wanted = name?.trim().toLowerCase();
    for (final choice in choices) {
      if (choice.name.trim().toLowerCase() == wanted) return choice.id;
    }
    return null;
  }

  /// These choices with [task]'s own among them, for its edit form. One
  /// that is no longer offered (the mentor left the group, say) is known by
  /// name only and gets a made-up id. An edit never sends that id, because it
  /// sends only what changed; a new task must not be made from these.
  MentorTaskChoices including(MentorTask task) => copyWith(
    interestGroups: _with(interestGroups, task.interestGroup),
    types: _with(types, task.type),
    levels: _with(levels, task.level),
    skills: [...skills, ...goneSkills(task)],
  );

  /// [task]'s skills that are no longer offered. They stay on it as long as
  /// an edit leaves the skills alone.
  List<MentorChoice> goneSkills(MentorTask task) => [
    for (final skill in task.skills)
      if (!skills.any((s) => s.id == skill.id)) skill,
  ];

  static List<MentorChoice> _with(List<MentorChoice> choices, String? name) =>
      name == null || idOf(choices, name) != null
      ? choices
      : [(id: 'current:$name', name: name), ...choices];
}
