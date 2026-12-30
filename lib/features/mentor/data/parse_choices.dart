import 'package:mulearn_app/features/mentor/domain/entities/mentor_application_form.dart';

/// Rows like `[{id, title}]` as choices, in the order they come. [name] is
/// the key their name is under. A row without an id or a name is skipped.
List<MentorChoice> parseChoices(Object? rows, {required String name}) => [
  if (rows is List)
    for (final row in rows.whereType<Map<String, dynamic>>())
      if ('${row['id'] ?? ''}'.trim() case final id when id.isNotEmpty)
        if ('${row[name] ?? ''}'.trim() case final label when label.isNotEmpty)
          (id: id, name: label),
];

/// [parseChoices], sorted by name.
List<MentorChoice> parseChoicesByName(Object? rows, {required String name}) =>
    parseChoices(rows, name: name)
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
