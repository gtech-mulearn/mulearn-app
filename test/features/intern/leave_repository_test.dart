import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/intern/data/datasources/leave_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/repositories/leave_repository_impl.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_request.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _leave = '$internBase/leave/';

void main() {
  late FakeHttpAdapter adapter;
  late LeaveRepositoryImpl leave;

  setUp(() {
    adapter = internAdapter();
    leave = LeaveRepositoryImpl(LeaveRemoteDataSource(fakeDio(adapter)));
  });

  /// Makes the backend answer [route] with a recording.
  void answer(String route, String fixture, {int status = 200}) =>
      adapter.routes[route] = (_) =>
          FakeResponse(status, loadFixture('serializer/$fixture'));

  group('reading', () {
    test('a request with everything in it', () async {
      answer('GET ${_leave}leave-dentist/', 'intern_leave');
      expect(
        await leave.get('leave-dentist'),
        InternLeave(
          id: 'leave-dentist',
          type: LeaveType.sick,
          firstDay: DateTime(2026, 12, 21),
          lastDay: DateTime(2026, 12, 21),
          reason: 'Dentist',
          status: LeaveStatus.rejected,
          reviewNote: 'We have the demo that day. Can you move it?',
          reviewedByName: 'Meera Nair',
          reviewedAt: DateTime.utc(2026, 12, 17, 10, 31, 20),
          team: const InternTeam(
            id: 'team-pix',
            name: 'Pixel Pioneers',
            code: 'PIX',
          ),
          createdAt: DateTime.utc(2026, 12, 17, 10, 31),
        ),
      );
    });

    test('one that isn’t there', () async {
      answer('GET ${_leave}nope/', 'intern_leave_missing', status: 400);
      await expectLater(
        leave.get('nope'),
        throwsA(
          isA<ApiException>().having(
            (e) => e.kind,
            'kind',
            ApiErrorKind.notFound,
          ),
        ),
      );
    });

    test('a page of them, the latest first', () async {
      final page = await leave.list(pageIndex: 2);
      expect(
        [for (final each in page.items) (each.id, each.type, each.status)],
        [
          ('leave-wedding', LeaveType.casual, LeaveStatus.pending),
          ('leave-exam', LeaveType.emergency, LeaveStatus.cancelled),
          ('leave-dentist', LeaveType.sick, LeaveStatus.rejected),
          ('leave-trip', LeaveType.casual, LeaveStatus.approved),
        ],
      );
      expect(page.hasNext, isFalse);
      expect(page.count, 4);
      expect(sentTo(adapter, 'GET $_leave').single.queryParameters, {
        'pageIndex': '2',
        'perPage': '20',
        'sortBy': '-created_at',
      });
    });

    test('a row without real days is left out, an odd one isn’t', () async {
      final row = internLeaveJson('leave-trip');
      adapter.routes['GET $_leave'] = (_) => FakeResponse(
        200,
        internPageOf([
          {...row, 'id': 'no start', 'start_date': null},
          {...row, 'id': 'no end', 'end_date': '2026-02-31'},
          // From before teams, of a type there no longer is.
          {
            ...row,
            'id': 'old',
            'leave_type': 'WFH',
            'status': 'ODD',
            'reason': null,
            'team': null,
            'reviewed_by': null,
          },
        ]),
      );
      final [only] = (await leave.list(pageIndex: 1)).items;
      expect(only.id, 'old');
      expect(only.type, isNull);
      expect(only.status, isNull);
      expect(only.reason, '');
      expect(only.team, isNull);
      expect(only.reviewedByName, isNull);
    });

    test('what is approved, and nothing else the search finds', () async {
      final row = internLeaveJson('leave-trip');
      adapter.routes['GET $_leave'] = (_) => FakeResponse(
        200,
        internPageOf([
          row,
          {...row, 'id': 'odd', 'leave_type': 'APPROVED', 'status': 'PENDING'},
        ]),
      );
      final approved = await leave.approved();
      expect([for (final each in approved) each.id], ['leave-trip']);
      expect(sentTo(adapter, 'GET $_leave').single.queryParameters, {
        'pageIndex': '1',
        'perPage': '100',
        'search': 'APPROVED',
        'sortBy': '-created_at',
      });
    });

    test('the days approved so far', () async {
      expect(await leave.daysApproved(), {
        LeaveType.casual: 2,
        LeaveType.sick: 0,
        LeaveType.emergency: 0,
      });

      adapter.routes['GET ${_leave}balance/'] = (_) => FakeResponse(
        200,
        internEnvelope({
          'SICK': {'used': '3'},
          'CASUAL': {'used': null},
          'EMERGENCY': 'odd',
        }),
      );
      expect(await leave.daysApproved(), {
        LeaveType.casual: 0,
        LeaveType.sick: 3,
        LeaveType.emergency: 0,
      });
    });
  });

  group('asking', () {
    final request = LeaveRequest(
      type: LeaveType.casual,
      firstDay: DateTime(2027, 1, 20),
      lastDay: DateTime(2027, 1, 21),
      reason: ' Trip\n',
    );

    test('sends what the backend was sent when it was recorded', () async {
      answer('POST $_leave', 'intern_leave_requested');
      await leave.request(request);
      expect(
        adapter.requests.single.data,
        loadFixtureSent('serializer/intern_leave_requested'),
      );
    });

    Future<ApiException> refused(String fixture) async {
      answer('POST $_leave', fixture, status: 400);
      try {
        await leave.request(request);
      } on ApiException catch (e) {
        return e;
      }
      fail('It was not refused.');
    }

    test('a refusal names the field it is about', () async {
      final overlap = await refused('intern_leave_refused_overlap');
      expect(overlap.fieldErrors, {
        LeaveRequest.daysField: [
          contains('already have a pending or approved leave request'),
        ],
      });
      final afterEnd = await refused('intern_leave_refused_after_end');
      expect(afterEnd.fieldErrors, {
        LeaveRequest.lastDayField: [
          "Leave can't go past the end of your internship (31 Mar 2027).",
        ],
      });
      final empty = await refused('intern_leave_refused_empty');
      expect(empty.fieldErrors.keys, [
        LeaveRequest.typeField,
        LeaveRequest.firstDayField,
        LeaveRequest.lastDayField,
        LeaveRequest.reasonField,
      ]);
      final notStarted = await refused('intern_leave_refused_not_started');
      expect(notStarted.message, 'Your internship starts on 01 Feb 2027.');
    });

    test('the app knows the backend’s limits', () async {
      Future<String> why(String fixture) async =>
          (await refused(fixture)).fieldErrors.values.single.single;
      expect(
        await why('intern_leave_refused_long'),
        contains('cannot exceed ${LeaveRequest.maxDays} consecutive days'),
      );
      expect(
        await why('intern_leave_refused_past'),
        contains('more than ${LeaveRequest.maxDaysBack} days in the past'),
      );
      expect(
        await why('intern_leave_refused_far'),
        contains('more than ${LeaveRequest.maxDaysAhead} days in the future'),
      );
    });
  });

  test('taking a request back', () async {
    answer('PATCH ${_leave}leave-new/', 'intern_leave_cancelled');
    await leave.cancel('leave-new');
    expect(
      adapter.requests.single.data,
      loadFixtureSent('serializer/intern_leave_cancelled'),
    );

    answer(
      'PATCH ${_leave}leave-new/',
      'intern_leave_not_pending',
      status: 400,
    );
    await expectLater(
      leave.cancel('leave-new'),
      throwsA(
        isA<ApiException>()
            .having((e) => e.statusCode, 'status', 400)
            .having(
              (e) => e.message,
              'message',
              'Pending leave request not found.',
            ),
      ),
    );
  });

  test('an id can’t lead to another address', () async {
    answer('GET $_leave..%2Fbalance/', 'intern_leave');
    await leave.get('../balance');
    expect(adapter.requests.single.uri.path, '$_leave..%2Fbalance/');
  });
}
