import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/error_log/data/datasources/error_log_remote_datasource.dart';
import 'package:mulearn_app/features/error_log/data/repositories/error_log_repository_impl.dart';
import 'package:mulearn_app/features/error_log/domain/entities/error_log_entry.dart';
import 'package:mulearn_app/features/error_log/domain/entities/error_log_summary.dart';
import 'package:mulearn_app/features/error_log/domain/repositories/error_log_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'error_log_providers.g.dart';

@Riverpod(keepAlive: true)
ErrorLogRepository errorLogRepository(Ref ref) =>
    ErrorLogRepositoryImpl(ErrorLogRemoteDataSource(ref.watch(dioProvider)));

/// Every logged backend error, the most recent first. The whole log comes
/// at once (mulearnbackend#3516); it is dropped when the screen closes.
@Riverpod(retry: noRetry)
Future<List<ErrorLogEntry>> errorLogEntries(Ref ref) =>
    ref.watch(errorLogRepositoryProvider).entries();

/// Figures about the whole log, for the summary at the top.
@Riverpod(retry: noRetry)
Future<ErrorLogSummary> errorLogSummary(Ref ref) =>
    ref.watch(errorLogRepositoryProvider).summary();
