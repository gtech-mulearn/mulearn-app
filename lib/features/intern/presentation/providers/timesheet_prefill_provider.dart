import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/intern/data/intern_repositories.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_prefill.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'timesheet_prefill_provider.g.dart';

/// What a new timesheet can name today, or why there can be none.
@Riverpod(retry: noRetry)
Future<TimesheetPrefill> timesheetPrefill(Ref ref) {
  ref.watch(indiaTodayProvider);
  return ref.watch(timesheetsRepositoryProvider).prefill();
}
