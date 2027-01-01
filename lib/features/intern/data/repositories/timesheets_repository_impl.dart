import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/data/datasources/timesheets_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_timesheet_dto.dart';
import 'package:mulearn_app/features/intern/data/dtos/timesheet_task_choice_dto.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_calls.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_change.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_draft.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_prefill.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_text.dart';
import 'package:mulearn_app/features/intern/domain/repositories/timesheets_repository.dart';

class TimesheetsRepositoryImpl implements TimesheetsRepository {
  const TimesheetsRepositoryImpl(this._remote);

  final TimesheetsRemoteDataSource _remote;

  @override
  Future<List<InternTimesheet>> ofMonth(DateTime month) async {
    final page = await _page({
      // The backend looks for this in the days.
      'search': isoDay(month).substring(0, 'yyyy-MM'.length),
      // One a day at most: they all fit.
      ...PageIndexPaging.query(1, perPage: 31),
    });
    return page.items;
  }

  @override
  Future<InternPage<InternTimesheet>> list({required int pageIndex}) =>
      _page(PageIndexPaging.query(pageIndex));

  Future<InternPage<InternTimesheet>> _page(Map<String, Object> query) =>
      internCall(
        () async => internPage(
          await _remote.fetchPage({
            // Those of an earlier team too: their days are logged.
            'scope': 'all',
            'sortBy': '-entry_date',
            ...query,
          }),
          (json) => InternTimesheetDto.fromJson(json).toDomain(),
          what: 'timesheet',
        ),
      );

  @override
  Future<InternTimesheet> get(String id) => internItem(
    () async =>
        InternTimesheetDto.fromJson(await _remote.fetchOne(id)).toDomain(),
  );

  @override
  Future<TimesheetPrefill> prefill() async {
    try {
      final json = await internCall(_remote.fetchPrefill);
      return TimesheetPrefill(
        tasks: parseEachOrReport(
          objectsIn(json['tasks']),
          (json) => TimesheetTaskChoiceDto.fromJson(json).toDomain(),
          what: 'task for a timesheet',
        ),
        onLeave: isTrue(json['on_leave']),
      );
    } on ApiException catch (e) {
      if (e.statusCode != 400) rethrow;
      return TimesheetPrefill(refusal: e.message, lastDay: _lastDay(e.message));
    }
  }

  @override
  Future<void> log(TimesheetDraft draft) {
    final text = draft.text.trimmed;
    return internCall(
      () => _remote.create({
        TimesheetDraft.dayField: isoDay(draft.day),
        TimesheetText.hoursField: ?text.hoursValue,
        TimesheetText.descriptionField: text.description,
        if (text.blockers.isNotEmpty)
          TimesheetText.blockersField: text.blockers,
        if (text.endOfDayNote.isNotEmpty)
          TimesheetText.endOfDayNoteField: text.endOfDayNote,
        if (draft.tasks.isNotEmpty)
          TimesheetDraft.tasksField: [
            for (final task in draft.tasks)
              {
                'task_id': task.id,
                'status': ?task.status?.wire,
                'remark': ?textOrNull(task.remark),
              },
          ],
      }),
    );
  }

  @override
  Future<void> edit(String id, TimesheetChange change) {
    final text = change.to.trimmed;
    final values = {
      TimesheetText.hoursField: text.hoursValue,
      TimesheetText.descriptionField: text.description,
      // Null takes one away.
      TimesheetText.blockersField: textOrNull(text.blockers),
      TimesheetText.endOfDayNoteField: textOrNull(text.endOfDayNote),
    };
    return internCall(
      () => _remote.change(id, {
        for (final field in change.fields) field: values[field],
        TimesheetChange.reasonField: change.reason.trim(),
      }),
    );
  }

  static const _months = [
    ...['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
    ...['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
  ];
  static final _ended = RegExp(r'ended on (\d{2}) ([A-Z][a-z]{2}) (\d{4})');

  /// The day in "Your internship ended on 05 Jan 2027.": the only place where
  /// the backend tells the intern.
  static DateTime? _lastDay(String refusal) {
    final parts = _ended.firstMatch(refusal);
    if (parts == null) return null;
    final month = '${_months.indexOf(parts[2]!) + 1}'.padLeft(2, '0');
    return tryParseDay('${parts[3]}-$month-${parts[1]}');
  }
}
