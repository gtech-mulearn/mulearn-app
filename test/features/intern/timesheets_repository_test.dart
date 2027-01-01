import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/intern/data/datasources/timesheets_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/repositories/timesheets_repository_impl.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/named_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_change.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_draft.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_prefill.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_task_choice.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_text.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _sheets = '$internBase/timesheets/';
const _prefill = 'GET ${_sheets}prefill/';

void main() {
  late FakeHttpAdapter adapter;
  late TimesheetsRepositoryImpl timesheets;

  setUp(() {
    adapter = internAdapter();
    timesheets = TimesheetsRepositoryImpl(
      TimesheetsRemoteDataSource(fakeDio(adapter)),
    );
  });

  group('reading', () {
    test('a timesheet with everything in it', () async {
      adapter.routes['GET ${_sheets}sheet-dec-28/'] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_timesheet'));
      expect(
        await timesheets.get('sheet-dec-28'),
        InternTimesheet(
          id: 'sheet-dec-28',
          day: DateTime(2026, 12, 28),
          hours: 7,
          description:
              'Planned the week with the team and started the onboarding '
              'checklist.',
          tasks: const [
            NamedTask(
              id: 'task-checklist',
              title: 'Onboarding checklist',
              status: InternTaskStatus.inProgress,
              remark: 'First three steps done',
            ),
            NamedTask(
              id: 'task-storybook',
              title: 'Storybook setup',
              status: InternTaskStatus.onHold,
            ),
          ],
          blockers: 'Waiting for the copy from the content team.',
          endOfDayNote: 'Checklist first, then icons.',
          editReason: 'Forgot the evening call',
          reviewNote: 'Ask me for the copy, I have it.',
          reviewedByName: 'Meera Nair',
          reviewedAt: DateTime.utc(2026, 12, 29, 4, 0, 40),
          team: const InternTeam(
            id: 'team-pix',
            name: 'Pixel Pioneers',
            code: 'PIX',
          ),
          createdAt: DateTime.utc(2026, 12, 28, 12, 50, 20),
        ),
      );
    });

    test('one that isn’t there', () async {
      adapter.routes['GET ${_sheets}nope/'] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_timesheet_missing'));
      await expectLater(
        timesheets.get('nope'),
        throwsA(
          isA<ApiException>().having(
            (e) => e.kind,
            'kind',
            ApiErrorKind.notFound,
          ),
        ),
      );
    });

    test('a month, from every team', () async {
      adapter.routes['GET $_sheets'] = (_) => FakeResponse(
        200,
        loadFixture('serializer/intern_timesheets_november'),
      );
      final november = await timesheets.ofMonth(DateTime(2026, 11, 17));
      expect(
        [
          for (final each in november)
            (each.day, each.hours, each.isCurrentTeam),
        ],
        [
          (DateTime(2026, 11, 27), 7.5, false),
          (DateTime(2026, 11, 26), 6.0, false),
        ],
      );
      expect(november.first.team?.name, 'Backend Builders');
      expect(sentTo(adapter, 'GET $_sheets').single.queryParameters, {
        'scope': 'all',
        'search': '2026-11',
        'sortBy': '-entry_date',
        'pageIndex': '1',
        'perPage': '31',
      });
    });

    test('all of them, page by page', () async {
      adapter.routes['GET $_sheets'] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_timesheets'));
      final page = await timesheets.list(pageIndex: 2);
      expect(
        [for (final each in page.items) (each.day, each.team?.name)],
        [
          (DateTime(2026, 12, 29), 'Pixel Pioneers'),
          (DateTime(2026, 12, 28), 'Pixel Pioneers'),
          (DateTime(2026, 12, 22), 'Pixel Pioneers'),
          (DateTime(2026, 11, 27), 'Backend Builders'),
          (DateTime(2026, 11, 26), 'Backend Builders'),
        ],
      );
      expect(page.count, 5);
      expect(page.hasNext, isFalse);
      expect(sentTo(adapter, 'GET $_sheets').single.queryParameters, {
        'scope': 'all',
        'sortBy': '-entry_date',
        'pageIndex': '2',
        'perPage': '20',
      });
    });

    test('a row without a real day is left out', () async {
      final sheet =
          loadFixtureResponse('serializer/intern_timesheet')!
              as Map<String, dynamic>;
      adapter.routes['GET $_sheets'] = (_) => FakeResponse(
        200,
        internPageOf([
          {...sheet, 'id': 'odd', 'entry_date': '2026-02-31'},
          {...sheet, 'task': 'odd', 'hours': null, 'team': null},
        ]),
      );
      final [only] = await timesheets.ofMonth(DateTime(2026, 12));
      expect(only.id, 'sheet-dec-28');
      expect(only.tasks, isEmpty);
      expect(only.hours, 0);
      expect(only.team, isNull);
    });
  });

  group('what a new one can name', () {
    void answer(String fixture, {int status = 200}) =>
        adapter.routes[_prefill] = (_) =>
            FakeResponse(status, loadFixture('serializer/$fixture'));

    test('this week’s tasks', () async {
      answer('intern_timesheet_prefill');
      final prefill = await timesheets.prefill();
      expect(prefill.onLeave, isFalse);
      expect(prefill.refusal, isNull);
      expect(prefill.tasks, hasLength(7));
      expect(
        prefill.tasks[1],
        TimesheetTaskChoice(
          id: 'task-search',
          title: 'Search results page',
          status: InternTaskStatus.inProgress,
          deadline: DateTime(2026, 12, 30),
          hasLink: true,
        ),
      );
      expect(
        [
          for (final task in prefill.tasks)
            if (task.isSubmitted) task.id,
        ],
        ['task-dark', 'task-footer'],
      );
      expect(prefill.tasks.last.hasLink, isFalse);
    });

    test('nothing on leave', () async {
      answer('intern_timesheet_prefill_on_leave');
      expect(await timesheets.prefill(), const TimesheetPrefill(onLeave: true));
    });

    test('nothing after the internship, but its last day is known', () async {
      answer('intern_timesheet_prefill_ended', status: 400);
      expect(
        await timesheets.prefill(),
        TimesheetPrefill(
          refusal: 'Your internship ended on 05 Jan 2027.',
          lastDay: DateTime(2027, 1, 5),
        ),
      );
    });

    test('nor before it', () async {
      answer('intern_timesheet_prefill_upcoming', status: 400);
      expect(
        await timesheets.prefill(),
        const TimesheetPrefill(
          refusal: 'Your internship starts on 01 Feb 2027.',
        ),
      );
    });

    test('the last day in every month', () async {
      for (final (i, month) in const [
        ...['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
        ...['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
      ].indexed) {
        adapter.routes[_prefill] = (_) =>
            internRefusal('Your internship ended on 28 $month 2027.');
        final prefill = await timesheets.prefill();
        expect(prefill.lastDay, DateTime(2027, i + 1, 28));
      }
    });

    test('a failure is a failure', () async {
      adapter.routes[_prefill] = (_) => internRefusal('Down.', status: 500);
      await expectLater(timesheets.prefill(), throwsA(isA<ApiException>()));
    });
  });

  group('writing', () {
    Object? body() => adapter.requests.last.data;

    test('a new one, the least it can say', () async {
      adapter.routes['POST $_sheets'] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_timesheet_saved'));
      await timesheets.log(
        TimesheetDraft(
          day: DateTime(2026, 12, 30),
          text: const TimesheetText(
            hours: ' 7,5 ',
            description: ' Worked on the checklist and the icons. ',
            blockers: '  ',
          ),
        ),
      );
      expect(body(), {
        'entry_date': '2026-12-30',
        'hours': 7.5,
        'description': 'Worked on the checklist and the icons.',
      });
    });

    test('and all of it', () async {
      adapter.routes['POST $_sheets'] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_timesheet_saved'));
      await timesheets.log(
        TimesheetDraft(
          day: DateTime(2026, 12, 29),
          text: const TimesheetText(
            hours: '8',
            description: 'Worked on the checklist and the icons.',
            blockers: 'No copy yet. ',
            endOfDayNote: 'Icons next.',
          ),
          tasks: const [
            NamedTask(
              id: 'task-checklist',
              title: 'Onboarding checklist',
              status: InternTaskStatus.onHold,
              remark: ' Waiting for copy ',
            ),
            NamedTask(
              id: 'task-dark',
              title: 'Dark mode audit',
              status: InternTaskStatus.waitingForReview,
              remark: ' ',
            ),
          ],
        ),
      );
      expect(body(), {
        'entry_date': '2026-12-29',
        'hours': 8.0,
        'description': 'Worked on the checklist and the icons.',
        'blockers': 'No copy yet.',
        'end_of_day_note': 'Icons next.',
        'task': [
          {
            'task_id': 'task-checklist',
            'status': 'ON_HOLD',
            'remark': 'Waiting for copy',
          },
          {'task_id': 'task-dark', 'status': 'WAITING_FOR_REVIEW'},
        ],
      });
    });

    test('a day that has one', () async {
      adapter.routes['POST $_sheets'] = (_) => FakeResponse(
        409,
        loadFixture('serializer/intern_timesheet_duplicate'),
      );
      await expectLater(
        timesheets.log(
          TimesheetDraft(
            day: DateTime(2026, 12, 29),
            text: const TimesheetText(hours: '5'),
          ),
        ),
        throwsA(
          isA<ApiException>()
              .having((e) => e.statusCode, 'statusCode', 409)
              .having(
                (e) => e.message,
                'message',
                'Timesheet for this date already exists.',
              ),
        ),
      );
    });

    test('a change: only what differs, and why', () async {
      adapter.routes['PATCH ${_sheets}sheet-dec-30/'] = (_) =>
          FakeResponse(200, loadFixture('serializer/intern_timesheet_edited'));
      const from = TimesheetText(
        hours: '7.5',
        description: 'Worked on the checklist and the icons.',
        blockers: 'No copy yet.',
      );
      await timesheets.edit(
        'sheet-dec-30',
        TimesheetChange(
          from: from,
          to: from.copyWith(hours: '6'),
          reason: ' Counted lunch ',
        ),
      );
      expect(body(), {'hours': 6.0, 'edit_reason': 'Counted lunch'});

      await timesheets.edit(
        'sheet-dec-30',
        TimesheetChange(
          from: from,
          to: from.copyWith(
            description: 'Worked on the checklist, and on the icons.',
            blockers: ' ',
            endOfDayNote: 'Icons next.',
          ),
          reason: 'Got the copy',
        ),
      );
      expect(body(), {
        'description': 'Worked on the checklist, and on the icons.',
        'blockers': null,
        'end_of_day_note': 'Icons next.',
        'edit_reason': 'Got the copy',
      });
    });
  });
}
