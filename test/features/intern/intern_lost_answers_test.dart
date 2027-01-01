import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_request.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';
import 'package:mulearn_app/features/intern/domain/entities/named_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_text.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_change.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_draft.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_text.dart';
import 'package:mulearn_app/features/intern/presentation/providers/leave_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reviews_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheets_providers.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

/// A change can be saved with only its answer lost on the way. Whoever sends
/// it again is refused, though all is well: the change is there. If what is
/// there says something else, the refusal is what counts.
void main() {
  // Today is looked at again when the app comes back.
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeHttpAdapter adapter;
  late ProviderContainer container;

  setUp(() {
    adapter = internAdapter();
    container = ProviderContainer.test(
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        clockProvider.overrideWithValue(() => internTestNow),
      ],
    );
  });

  FakeResponse refusal(String fixture, [int status = 400]) =>
      FakeResponse(status, loadFixture('serializer/$fixture'));

  final fine = completes;
  Matcher refusedWith(int status) => throwsA(
    isA<ApiException>().having((e) => e.statusCode, 'statusCode', status),
  );

  group('logging a day', () {
    const list = 'GET $internBase/timesheets/';
    const send = 'POST $internBase/timesheets/';
    final draft = TimesheetDraft(
      day: DateTime(2026, 12, 30),
      text: const TimesheetText(
        hours: '6',
        description: 'Reviewed two pull requests and wrote the notes.',
      ),
      tasks: const [
        NamedTask(
          id: 'task-checklist',
          title: 'Onboarding checklist',
          status: InternTaskStatus.onHold,
          remark: 'No copy',
        ),
      ],
    );

    /// The backend has a timesheet with [changes] for the 30th.
    void have([Map<String, dynamic> changes = const {}]) =>
        adapter.routes[list] = (request) =>
            request.uri.queryParameters['search'] == '2026-12'
            ? FakeResponse(
                200,
                internPageOf([
                  {
                    ...internFixture('intern_timesheet')['response']
                        as Map<String, dynamic>,
                    'entry_date': '2026-12-30',
                    'hours': '6.00',
                    'description':
                        'Reviewed two pull requests and wrote the notes.',
                    'blockers': null,
                    'end_of_day_note': null,
                    'task': [
                      {
                        'task_id': 'task-checklist',
                        'title': 'Onboarding checklist',
                        'status': 'ON_HOLD',
                        'remark': 'No copy',
                      },
                    ],
                    ...changes,
                  },
                ]),
              )
            : internTimesheetsOf(request);

    Future<void> log() =>
        container.read(timesheetActionsProvider.notifier).log(draft);

    test('that is there already', () async {
      have();
      adapter.routes[send] = (_) => refusal('intern_timesheet_duplicate', 409);
      await expectLater(log(), fine);
    });

    test('that is there, though it is too late for it by now', () async {
      have();
      adapter.routes[send] = (_) => refusal('intern_timesheet_refused_old');
      await expectLater(log(), fine);
    });

    test('that is there with something else', () async {
      adapter.routes[send] = (_) => refusal('intern_timesheet_duplicate', 409);
      for (final other in <Map<String, dynamic>>[
        {'hours': '7.00'},
        {'entry_date': '2026-12-29'},
        {
          'task': [
            {
              'task_id': 'task-checklist',
              'title': 'Onboarding checklist',
              'status': 'IN_PROGRESS',
              'remark': 'No copy',
            },
          ],
        },
      ]) {
        have(other);
        await expectLater(log(), refusedWith(409), reason: '$other');
      }
    });
  });

  group('changing a day', () {
    const detail = 'GET $internBase/timesheets/sheet-dec-28/';
    const send = 'PATCH $internBase/timesheets/sheet-dec-28/';
    const from = TimesheetText(hours: '7', description: 'Planned the week.');

    void have(Map<String, dynamic> changes) =>
        adapter.routes[detail] = (_) =>
            FakeResponse(200, internFixture('intern_timesheet', changes));

    final before = TimesheetChange(
      from: from,
      to: from.copyWith(hours: '6'),
      reason: 'Tpyo',
    );

    /// The second try. Returns whether the first one's reason was kept.
    Future<bool> edit() => container
        .read(timesheetActionsProvider.notifier)
        .edit(
          'sheet-dec-28',
          before.copyWith(reason: 'Counted lunch', before: before),
        );

    test('that the first try didn’t reach', () async {
      adapter.routes[send] = (_) => refusal('intern_timesheet_edited', 200);
      expect(await edit(), isFalse);
    });

    test('that says so already, whatever else it says', () async {
      for (final (reason, isKept) in [
        ('Tpyo', true),
        ('Counted lunch', false),
        ('On the web', false),
        (null, false),
      ]) {
        have({
          'hours': '6.00',
          'end_of_day_note': 'Changed on the web.',
          'edit_reason': reason,
        });
        for (final refused in [
          'intern_timesheet_edit_no_change',
          'intern_timesheet_edit_closed',
        ]) {
          adapter.routes[send] = (_) => refusal(refused);
          // The backend keeps the reason it was changed with.
          expect(await edit(), isKept, reason: '$refused, $reason');
        }
      }
    });

    test('that says something else', () async {
      have({'hours': '5.00'});
      adapter.routes[send] = (_) => refusal('intern_timesheet_edit_closed');
      await expectLater(edit(), refusedWith(400));
    });
  });

  group('asking for leave', () {
    const list = 'GET $internBase/leave/';
    const send = 'POST $internBase/leave/';

    void have(Map<String, dynamic> changes) =>
        adapter.routes[list] = (_) => FakeResponse(
          200,
          internPageOf([
            internLeaveJson('leave-trip'),
            internLeaveJson('leave-wedding', {
              'leave_type': 'CASUAL',
              'start_date': '2027-01-20',
              'end_date': '2027-01-21',
              'reason': 'Trip',
              ...changes,
            }),
          ]),
        );

    Future<void> ask() => container
        .read(leaveActionsProvider.notifier)
        .request(
          LeaveRequest(
            type: LeaveType.casual,
            firstDay: DateTime(2027, 1, 20),
            lastDay: DateTime(2027, 1, 21),
            reason: 'Trip',
          ),
        );

    test('that was asked for already', () async {
      have({});
      for (final refused in ['overlap', 'past']) {
        adapter.routes[send] = (_) => refusal('intern_leave_refused_$refused');
        await expectLater(ask(), fine, reason: refused);
      }
    });

    test('for days that something else was asked for', () async {
      have({'reason': 'Wedding'});
      adapter.routes[send] = (_) => refusal('intern_leave_refused_overlap');
      await expectLater(ask(), refusedWith(400));
    });
  });

  group('taking leave back', () {
    const send = 'PATCH $internBase/leave/leave-wedding/';

    Future<void> cancel() =>
        container.read(leaveActionsProvider.notifier).cancel('leave-wedding');

    test('that is cancelled already', () async {
      serveInternLeave(adapter, 'leave-wedding', {'status': 'CANCELLED'});
      adapter.routes[send] = (_) => refusal('intern_leave_not_pending');
      await expectLater(cancel(), fine);
    });

    test('that was decided on', () async {
      adapter.routes[send] = (_) => refusal('intern_leave_not_pending');
      for (final status in ['APPROVED', 'REJECTED']) {
        serveInternLeave(adapter, 'leave-wedding', {'status': status});
        await expectLater(cancel(), refusedWith(400), reason: status);
      }
    });
  });

  group('a monthly review', () {
    const list = 'GET $internBase/monthly-reviews/';
    const detail = 'GET $internBase/monthly-reviews/review-dec/';
    const send = 'POST $internBase/monthly-reviews/';
    const change = 'PATCH $internBase/monthly-reviews/review-dec/';
    const text = ReviewText(learnings: 'Testing.');

    /// December's review, which says [text], with [changes].
    Map<String, dynamic> december([Map<String, dynamic> changes = const {}]) =>
        internReviewJson('intern_review_pending', {
          'monthly_review': null,
          'task_remarks': {'learnings': 'Testing.'},
          'blockers': null,
          'suggestions': null,
          ...changes,
        });

    void have(List<Map<String, dynamic>> reviews) =>
        adapter.routes[list] = (_) => FakeResponse(200, internPageOf(reviews));

    Future<void> write() => container
        .read(reviewActionsProvider.notifier)
        .send(DateTime(2026, 12), text);

    Future<void> edit() => container
        .read(reviewActionsProvider.notifier)
        .change('review-dec', text);

    test('that was sent already', () async {
      adapter.routes[send] = (_) => refusal('intern_review_duplicate', 409);
      for (final status in ['PENDING', 'APPROVED']) {
        have([
          december({'status': status}),
        ]);
        await expectLater(write(), fine, reason: status);
      }
    });

    test(
      'that is another month’s, says something else or was sent back',
      () async {
        adapter.routes[send] = (_) => refusal('intern_review_duplicate', 409);
        for (final other in <Map<String, dynamic>>[
          {'month': 11},
          {
            'task_remarks': {'learnings': 'Time zones.'},
          },
          {'status': 'REJECTED'},
        ]) {
          have([december(other)]);
          await expectLater(write(), refusedWith(409), reason: '$other');
        }
      },
    );

    test('whose change is there', () async {
      adapter
        ..routes[change] = ((_) => refusal('intern_review_not_pending'))
        ..routes[detail] = (_) =>
            FakeResponse(200, internEnvelope(december({'status': 'APPROVED'})));
      await expectLater(edit(), fine);
    });

    test('whose change isn’t, or was sent back', () async {
      adapter.routes[change] = (_) => refusal('intern_review_not_pending');
      for (final other in <Map<String, dynamic>>[
        {'status': 'REJECTED'},
        {
          'status': 'APPROVED',
          'task_remarks': {'learnings': 'Time zones.'},
        },
      ]) {
        adapter.routes[detail] = (_) =>
            FakeResponse(200, internEnvelope(december(other)));
        await expectLater(edit(), refusedWith(400), reason: '$other');
      }
    });
  });
}
