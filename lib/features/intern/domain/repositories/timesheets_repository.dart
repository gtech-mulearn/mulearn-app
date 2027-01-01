import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_change.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_draft.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_prefill.dart';

/// The signed-in intern's daily timesheets. Throws an `ApiException` on
/// failure.
abstract interface class TimesheetsRepository {
  /// The timesheets of the month [month] is in, the latest day first, from
  /// every team the intern was in. There is at most one for a day.
  Future<List<InternTimesheet>> ofMonth(DateTime month);

  /// One page of all of them, the latest day first, from every team.
  Future<InternPage<InternTimesheet>> list({required int pageIndex});

  /// One timesheet. An `ApiException` of the kind `notFound` when there is no
  /// such one, or it belongs to someone else.
  Future<InternTimesheet> get(String id);

  /// What a new timesheet can name, or why the intern can't log anything.
  Future<TimesheetPrefill> prefill();

  /// Saves a new timesheet, and the statuses its tasks have in it. An
  /// `ApiException` with the status code 409 when the day has one already.
  Future<void> log(TimesheetDraft draft);

  /// Changes a timesheet, as long as `InternTimesheet.isEditable`.
  Future<void> edit(String id, TimesheetChange change);
}
