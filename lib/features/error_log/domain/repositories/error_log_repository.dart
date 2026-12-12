import 'package:mulearn_app/features/error_log/domain/entities/error_log_entry.dart';
import 'package:mulearn_app/features/error_log/domain/entities/error_log_summary.dart';

/// The backend's error log (`api/dashboard/error_log`), read-only: Admins,
/// Fellows and the Tech Team. Throws `ApiException`.
abstract interface class ErrorLogRepository {
  /// Every logged error, the most recent first.
  Future<List<ErrorLogEntry>> entries();

  /// Figures about the whole log.
  Future<ErrorLogSummary> summary();
}
