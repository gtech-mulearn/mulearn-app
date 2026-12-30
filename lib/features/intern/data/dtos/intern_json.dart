/// How the intern DTOs read a single value: as far as it makes sense, so an
/// odd one costs a detail and not the whole row.
library;

String? textOrNull(Object? value) {
  if (value == null) return null;
  final text = '$value'.trim();
  return text.isEmpty ? null : text;
}

int? intOrNull(Object? value) =>
    value is num ? value.toInt() : int.tryParse('${value ?? ''}');

/// Also from text: the backend sends decimals as "7.50".
double? doubleOrNull(Object? value) =>
    value is num ? value.toDouble() : double.tryParse('${value ?? ''}');

/// Null in the database counts as no.
bool isTrue(Object? value) => value == true;

/// A moment, in UTC.
DateTime? instantOrNull(Object? value) =>
    DateTime.tryParse('${value ?? ''}')?.toUtc();

/// The name in `{id, full_name, muid}`, as the backend sends a person.
String? personName(Object? value) =>
    value is Map ? textOrNull(value['full_name']) : null;

/// The objects in a list; none when it is missing.
List<Map<String, dynamic>> objectsIn(Object? value) => [
  if (value is List)
    for (final each in value)
      if (each is Map<String, dynamic>) each,
];
