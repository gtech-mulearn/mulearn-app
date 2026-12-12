import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/error_log/data/datasources/error_log_remote_datasource.dart';
import 'package:mulearn_app/features/error_log/data/dtos/error_log_entry_dto.dart';
import 'package:mulearn_app/features/error_log/data/dtos/error_log_summary_dto.dart';
import 'package:mulearn_app/features/error_log/domain/entities/error_log_entry.dart';
import 'package:mulearn_app/features/error_log/domain/entities/error_log_summary.dart';
import 'package:mulearn_app/features/error_log/domain/repositories/error_log_repository.dart';

class ErrorLogRepositoryImpl implements ErrorLogRepository {
  const ErrorLogRepositoryImpl(this._remote);

  final ErrorLogRemoteDataSource _remote;

  /// The most recent first; entries without a readable time go last.
  static int _newestFirst(ErrorLogEntry a, ErrorLogEntry b) {
    final x = a.lastSeen;
    final y = b.lastSeen;
    if (x == null) return y == null ? 0 : 1;
    if (y == null) return -1;
    return y.compareTo(x);
  }

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  /// The app receives the whole log file in one response: the backend has
  /// no paging for it (mulearnbackend#3516). The screen builds only the
  /// newest rows and adds more when asked.
  @override
  Future<List<ErrorLogEntry>> entries() => _guard(() async {
    final rows = await _remote.fetchEntries();
    return [
      for (final r in rows.whereType<Map<String, dynamic>>())
        ErrorLogEntryDto.fromJson(r).toDomain(),
    ]..sort(_newestFirst);
  });

  @override
  Future<ErrorLogSummary> summary() => _guard(
    () async =>
        ErrorLogSummaryDto.fromJson(await _remote.fetchGraph()).toDomain(),
  );
}
