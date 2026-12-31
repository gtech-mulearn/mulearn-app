import 'package:mulearn_app/core/network/paged_rows.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/or_null.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/intern/data/intern_repositories.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_change.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_days.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_draft.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_prefill.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_tasks_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/leave_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reloading_actions.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheet_prefill_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/why_read_only.dart';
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

/// All of the intern's timesheets, page by page, the latest day first.
@Riverpod(retry: noRetry)
class InternTimesheetsController extends _$InternTimesheetsController
    with PagedRowsNotifier<InternTimesheet> {
  @override
  Future<PagedRows<InternTimesheet>> build() {
    ref
      ..keepRecent()
      ..watch(timesheetsRepositoryProvider);
    return loadRows();
  }

  @override
  Future<InternPage<InternTimesheet>> fetchPage(int pageIndex) =>
      ref.read(timesheetsRepositoryProvider).list(pageIndex: pageIndex);

  @override
  Object idOf(InternTimesheet row) => row.id;
}

/// One of the intern's timesheets, fresh from the backend.
@Riverpod(retry: noRetry)
Future<InternTimesheet> internTimesheet(Ref ref, String id) =>
    ref.watch(timesheetsRepositoryProvider).get(id);

/// Which days are logged, which still can be, and which are leave. Fails only
/// when it isn't known what is logged: without the rest, the backend decides.
@Riverpod(retry: noRetry)
Future<TimesheetDays> timesheetDays(Ref ref) async {
  final today = ref.watch(indiaTodayProvider);
  // All watched before the first wait, so a change to any of them counts.
  final months = [
    for (final month in TimesheetDays.openMonths(today))
      ref.watch(monthTimesheetsProvider(month).future),
  ];
  final prefill = ref.watch(timesheetPrefillProvider.future).orNull();
  final readOnly = ref.watch(whyReadOnlyProvider);
  final leave = ref.watch(approvedLeaveProvider.future).orNull();
  final overview = ref.watch(internOverviewProvider.future).orNull();
  final logged = {
    for (final sheets in await Future.wait(months))
      for (final sheet in sheets) sheet.day,
  };
  return TimesheetDays(
    today: today,
    logged: logged,
    prefill:
        await prefill ??
        // Their status can say it, too.
        (readOnly == null ? null : TimesheetPrefill(refusal: readOnly)),
    leave: await leave,
    addedOn: (await overview)?.addedOn,
  );
}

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

/// Logs and changes timesheets.
@riverpod
class TimesheetActions extends _$TimesheetActions with ReloadingActions {
  @override
  void build() {}

  /// Loads the timesheets again, and what else decides which days to log.
  @override
  void reload() => ref
    ..invalidate(monthTimesheetsProvider)
    ..invalidate(internTimesheetsControllerProvider)
    ..invalidate(internTimesheetProvider)
    ..invalidate(timesheetPrefillProvider)
    ..invalidate(approvedLeaveProvider);

  /// Logs a day.
  Future<void> log(TimesheetDraft draft) {
    final timesheets = ref.read(timesheetsRepositoryProvider);
    return thenReload(
      () => timesheets.log(draft),
      isDone: () async {
        final month = await timesheets.ofMonth(firstOfMonth(draft.day));
        return month.any(draft.isSavedAs);
      },
      // It sets the status of its tasks.
      also: draft.tasks.isEmpty
          ? null
          : () => ref
              ..invalidate(internTasksControllerProvider)
              ..invalidate(internTaskControllerProvider),
    );
  }

  /// Changes a timesheet. Returns whether it has the reason of an earlier
  /// attempt, not this one's: that attempt was saved, with only its answer
  /// lost.
  Future<bool> edit(String id, TimesheetChange change) async {
    final timesheets = ref.read(timesheetsRepositoryProvider);
    var hasEarlierReason = false;
    await thenReload(
      () => timesheets.edit(id, change),
      isDone: () async {
        final sheet = await timesheets.get(id);
        hasEarlierReason = change.hasEarlierReason(sheet);
        return change.isSavedIn(sheet);
      },
    );
    return hasEarlierReason;
  }
}
