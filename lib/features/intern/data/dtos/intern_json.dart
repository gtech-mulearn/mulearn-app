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

/// Null in the database counts as no.
bool isTrue(Object? value) => value == true;

/// A moment, in UTC.
DateTime? instantOrNull(Object? value) =>
    DateTime.tryParse('${value ?? ''}')?.toUtc();
