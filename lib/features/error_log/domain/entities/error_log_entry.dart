import 'package:freezed_annotation/freezed_annotation.dart';

part 'error_log_entry.freezed.dart';

/// One backend error and every time it happened (`error.log`, grouped by
/// the backend into one entry per error [id]: a hash of its type, message,
/// method and path).
///
/// It keeps only what is needed to see what broke.
@freezed
abstract class ErrorLogEntry with _$ErrorLogEntry {
  const factory ErrorLogEntry({
    required String id,

    /// When it happened (UTC), newest first.
    required List<DateTime> occurrences,

    /// The exception's class ("KeyError").
    String? type,
    String? message,

    /// "GET", "POST"…
    String? method,

    /// The request path ("/api/v1/dashboard/user/").
    String? path,

    /// The newest traceback.
    String? traceback,
  }) = _ErrorLogEntry;

  const ErrorLogEntry._();

  /// How many times it happened.
  int get count => occurrences.length;

  DateTime? get lastSeen => occurrences.isEmpty ? null : occurrences.first;

  DateTime? get firstSeen => occurrences.isEmpty ? null : occurrences.last;
}
