import 'package:freezed_annotation/freezed_annotation.dart';

part 'error_log_summary.freezed.dart';

/// What the backend works out about the whole error log
/// (`error-log/graph/`).
@freezed
abstract class ErrorLogSummary with _$ErrorLogSummary {
  const factory ErrorLogSummary({
    /// The share of all members (0–100) whose requests appear in the log.
    required double affectedPercent,
  }) = _ErrorLogSummary;
}
