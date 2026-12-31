import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_request.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';

/// What leave covers, and which days can be asked for.
void main() {
  final trip = InternLeave(
    id: 'l',
    type: LeaveType.casual,
    firstDay: DateTime(2026, 12, 30),
    lastDay: DateTime(2027, 1, 2),
    reason: 'Trip',
    status: LeaveStatus.approved,
  );

  test('counts its first and last day', () {
    expect(trip.days, 4);
    expect(trip.copyWith(lastDay: trip.firstDay).days, 1);
  });

  test('is pending until someone decides', () {
    expect(
      [
        for (final status in [...LeaveStatus.values, null])
          if (trip.copyWith(status: status).isPending) status,
      ],
      [LeaveStatus.pending],
    );
  });

  group('gives a day off', () {
    test('from its first to its last day', () {
      expect(
        [
          for (var i = -1; i <= 5; i++)
            trip.givesOff(addDays(trip.firstDay, i)),
        ],
        [false, true, true, true, true, false, false],
      );
    });

    test('only once it is approved', () {
      expect(
        [
          for (final status in [...LeaveStatus.values, null])
            if (trip.copyWith(status: status).givesOff(trip.firstDay)) status,
        ],
        [LeaveStatus.approved],
      );
    });

    test('not when it was for working from home', () {
      expect(trip.copyWith(type: null).givesOff(trip.firstDay), isFalse);
    });
  });

  group('a request', () {
    final today = DateTime(2026, 12, 30);

    test('can be for 30 days back to 90 days ahead', () {
      final (:first, :last) = LeaveRequest.window(today);
      expect(first, DateTime(2026, 11, 30));
      expect(last, DateTime(2027, 3, 30));
    });

    test('is for 30 days at most, and ends within those', () {
      DateTime latest(DateTime first) => LeaveRequest.latestEnd(first, today);
      expect(latest(DateTime(2027)), DateTime(2027, 1, 30));
      // The 30th day is the last there is.
      expect(latest(DateTime(2027, 3)), DateTime(2027, 3, 30));
      expect(latest(DateTime(2027, 3, 2)), DateTime(2027, 3, 30));
      expect(latest(DateTime(2027, 3, 30)), DateTime(2027, 3, 30));
    });

    test('is recognised in what was saved', () {
      final request = LeaveRequest(
        type: LeaveType.casual,
        firstDay: trip.firstDay,
        lastDay: trip.lastDay,
        reason: ' Trip\n',
      );
      final saved = trip.copyWith(status: LeaveStatus.pending);
      expect(request.isSavedAs(saved), isTrue);
      for (final (what, other) in [
        ('another type', saved.copyWith(type: LeaveType.sick)),
        ('another start', saved.copyWith(firstDay: DateTime(2026, 12, 29))),
        ('another end', saved.copyWith(lastDay: DateTime(2027, 1, 3))),
        ('another reason', saved.copyWith(reason: 'Trip home')),
        // Asked for before.
        for (final status in [...LeaveStatus.values, null])
          if (status != LeaveStatus.pending)
            ('one that is $status', saved.copyWith(status: status)),
      ]) {
        expect(request.isSavedAs(other), isFalse, reason: what);
      }
    });
  });

  test('the backend’s values', () {
    expect(LeaveType.fromWire('SICK'), LeaveType.sick);
    expect(LeaveType.fromWire('WFH'), isNull);
    expect(LeaveType.fromWire(null), isNull);
    expect(LeaveStatus.fromWire('CANCELLED'), LeaveStatus.cancelled);
    expect(LeaveStatus.fromWire('pending'), isNull);
  });
}
