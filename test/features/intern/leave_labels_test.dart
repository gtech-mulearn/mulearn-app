import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/leave_labels.dart';

/// How leave is put into words.
void main() {
  final trip = InternLeave(
    id: 'l',
    firstDay: DateTime(2027, 1, 11),
    lastDay: DateTime(2027, 1, 12),
    status: LeaveStatus.approved,
  );

  test('no two types or statuses read the same', () {
    for (final labels in [
      LeaveType.values.map(leaveTypeLabel),
      LeaveType.values.map(leaveTypeMeaning),
      LeaveStatus.values.map(leaveStatusLabel),
    ]) {
      expect(labels.toSet(), hasLength(labels.length));
      expect(labels.where((label) => label.trim().isEmpty), isEmpty);
    }
  });

  test('a request goes by its type, if the app knows it', () {
    expect(leaveTitle(LeaveType.sick), 'Sick leave');
    expect(leaveTitle(null), 'Leave');
  });

  test('its days, and how many', () {
    expect(leaveDaysLabel(trip), '11–12 Jan 2027 · 2 days');
    expect(
      leaveDaysLabel(trip.copyWith(lastDay: trip.firstDay)),
      '11 Jan 2027 · 1 day',
    );
  });

  test('each status has its own look, and only a refusal is a problem', () {
    final looks = [
      for (final status in LeaveStatus.values) leaveStatusLook(status),
    ];
    expect({
      for (final look in looks) look.icon,
    }, hasLength(LeaveStatus.values.length));
    for (final status in [null, ...LeaveStatus.values]) {
      final look = leaveStatusLook(status);
      final refused = status == LeaveStatus.rejected;
      expect(look.tone == MuFeedTone.problem, refused, reason: '$status');
      expect(look.pill == MuPillTone.danger, refused, reason: '$status');
    }
  });

  group('what comes next', () {
    final today = DateTime(2027, 1, 12);

    String? next(LeaveStatus? status, {DateTime? on}) =>
        leaveNextStep(trip.copyWith(status: status), on ?? today);

    test('the Lead decides, and it can be taken back until then', () {
      expect(
        next(LeaveStatus.pending),
        'Your Lead or an admin decides on it. You can cancel it until then.',
      );
    });

    test('approved leave is final, which matters until it is over', () {
      const text =
          'Approved leave can’t be cancelled. Tell your Lead or an admin if '
          'your plans change.';
      expect(next(LeaveStatus.approved, on: DateTime(2026, 12, 30)), text);
      expect(next(LeaveStatus.approved), text);
      expect(next(LeaveStatus.approved, on: DateTime(2027, 1, 13)), isNull);
    });

    test('nothing for one that is closed or unknown', () {
      expect(next(LeaveStatus.rejected), isNull);
      expect(next(LeaveStatus.cancelled), isNull);
      expect(next(null), isNull);
    });
  });

  test('how much was approved, without the types that were never used', () {
    expect(
      leaveApprovedLabel({
        LeaveType.sick: 1,
        LeaveType.casual: 2,
        LeaveType.emergency: 0,
      }),
      'Approved so far: 2 days casual, 1 day sick.',
    );
    expect(leaveApprovedLabel(const {}), 'No days off approved so far.');
    expect(
      leaveApprovedLabel({for (final type in LeaveType.values) type: 0}),
      'No days off approved so far.',
    );
  });
}
