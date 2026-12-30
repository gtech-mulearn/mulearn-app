import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/intern/data/intern_repositories.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_overview.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_change.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_days.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_draft.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_prefill.dart';
import 'package:mulearn_app/features/intern/domain/repositories/timesheets_repository.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_tasks_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/leave_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'timesheets_providers.g.dart';

/// The timesheets of a month, given by its first day; the latest day first.
@Riverpod(retry: noRetry)
Future<List<InternTimesheet>> monthTimesheets(Ref ref, DateTime month) {
  ref
    ..keepRecent()
    // Another day can bring another timesheet, logged on the web.
    ..watch(indiaTodayProvider);
  return ref.watch(timesheetsRepositoryProvider).ofMonth(month);
}

/// One of the intern's timesheets, fresh from the backend.
@Riverpod(retry: noRetry)
Future<InternTimesheet> internTimesheet(Ref ref, String id) =>
    ref.watch(timesheetsRepositoryProvider).get(id);

/// What a new timesheet can name today, or why there can be none.
@Riverpod(retry: noRetry)
Future<TimesheetPrefill> timesheetPrefill(Ref ref) {
  ref.watch(indiaTodayProvider);
  return ref.watch(timesheetsRepositoryProvider).prefill();
}

/// Which days are logged, which still can be, and which are leave. Fails only
/// when it isn't known what is logged: without the rest, the backend decides.
@Riverpod(retry: noRetry)
Future<TimesheetDays> timesheetDays(Ref ref) async {
  final today = ref.watch(indiaTodayProvider);
  // All watched before the first wait, so a change to any of them counts.
  final months = [
    for (final month in {firstOfMonth(today), firstOfMonth(addDays(today, -1))})
      ref.watch(monthTimesheetsProvider(month).future),
  ];
  final prefill = _orNull(ref.watch(timesheetPrefillProvider.future));
  final leave = _orNull(ref.watch(approvedLeaveProvider.future));
  final overview = _orNull<InternOverview?>(
    ref.watch(internOverviewProvider.future),
  );
  final logged = {
    for (final sheets in await Future.wait(months))
      for (final sheet in sheets) sheet.day,
  };
  return TimesheetDays(
    today: today,
    logged: logged,
    prefill: await prefill,
    leave: await leave,
    addedOn: (await overview)?.addedOn,
  );
}

/// [value], or null when it can't be loaded.
Future<T?> _orNull<T>(Future<T> value) =>
    value.then<T?>((value) => value, onError: (Object _) => null);

/// The days for the form that logs one: as they are now, not as the page
/// below last saw them.
@Riverpod(retry: noRetry)
Future<TimesheetDays> timesheetLogForm(Ref ref) =>
    ref.watch(timesheetDaysProvider.future);

/// The timesheet for the form that changes it, as it is now: the fields are
/// filled in only once.
@Riverpod(retry: noRetry)
Future<InternTimesheet> timesheetEditForm(Ref ref, String id) =>
    ref.watch(internTimesheetProvider(id).future);

/// Logs and changes timesheets. What shows them loads again afterwards, even
/// if the screen closed meanwhile (keep-alive), and also after a failure:
/// the backend can have done it before its answer got lost. Errors are
/// thrown to the caller, which shows them.
@riverpod
class TimesheetActions extends _$TimesheetActions {
  @override
  void build() {}

  /// Loads the timesheets again, and what else decides which days to log.
  void reload() => ref
    ..invalidate(monthTimesheetsProvider)
    ..invalidate(internTimesheetProvider)
    ..invalidate(timesheetPrefillProvider)
    ..invalidate(approvedLeaveProvider);

  Future<void> log(TimesheetDraft draft) => _run(
    (timesheets) => timesheets.log(draft),
    // It sets their statuses.
    changesTasks: draft.tasks.isNotEmpty,
  );

  Future<void> edit(String id, TimesheetChange change) =>
      _run((timesheets) => timesheets.edit(id, change));

  Future<void> _run(
    Future<void> Function(TimesheetsRepository timesheets) call, {
    bool changesTasks = false,
  }) async {
    final link = ref.keepAlive();
    try {
      await call(ref.read(timesheetsRepositoryProvider));
    } finally {
      if (ref.mounted) {
        reload();
        if (changesTasks) {
          ref
            ..invalidate(internTasksControllerProvider)
            ..invalidate(internTaskControllerProvider);
        }
      }
      link.close();
    }
  }
}
