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
