import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/error_log/domain/entities/error_log_entry.dart';

part 'error_log_entry_dto.freezed.dart';
part 'error_log_entry_dto.g.dart';

/// A log time as UTC. The log writes server time (Django's `TIME_ZONE` is
/// UTC) and the API sends it without a zone ("2026-12-10T08:15:42.123"),
/// which `DateTime.parse` would read as the phone's local time.
DateTime? _utc(String value) {
  final text = value.trim();
  if (text.isEmpty) return null;
  final zoned = RegExp(r'(Z|[+-]\d\d:?\d\d)$').hasMatch(text);
  return DateTime.tryParse(zoned ? text : '${text}Z')?.toUtc();
}

String? _first(List<String> values) {
  for (final v in values) {
    if (v.trim().isNotEmpty) return v.trim();
  }
  return null;
}

/// One entry of `dashboard/error-log/` (`logHandler.parse_logs`): the
/// error's id, then each field as a list of the distinct values seen, the
/// most recent first.
///
/// Only the fields below are read; anything else in an entry is ignored.
@freezed
abstract class ErrorLogEntryDto with _$ErrorLogEntryDto {
  const factory ErrorLogEntryDto({
    @Default('') String id,
    @Default(<String>[]) List<String> timestamp,
    @Default(<String>[]) List<String> type,
    @Default(<String>[]) List<String> message,
    @Default(<String>[]) List<String> method,
    @Default(<String>[]) List<String> path,
    @Default(<String>[]) List<String> traceback,
  }) = _ErrorLogEntryDto;

  const ErrorLogEntryDto._();

  factory ErrorLogEntryDto.fromJson(Map<String, dynamic> json) =>
      _$ErrorLogEntryDtoFromJson(json);

  ErrorLogEntry toDomain() {
    final times = [
      for (final t in timestamp)
        if (_utc(t) case final time?) time,
    ]..sort((a, b) => b.compareTo(a));
    return ErrorLogEntry(
      id: id.trim(),
      occurrences: times,
      type: _first(type),
      message: _first(message),
      method: _first(method)?.toUpperCase(),
      path: _first(path),
      traceback: _first(traceback),
    );
  }
}
