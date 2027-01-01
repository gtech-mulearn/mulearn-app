import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/intern/domain/entities/appraisal_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_state.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_complexity.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_rating.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_submission.dart';

/// Where a task is and what it asks of the intern, and what can be handed in.
void main() {
  InternTask task({
    InternTaskStatus? status = InternTaskStatus.inProgress,
    bool verified = false,
    AppraisalStatus? appraisal,
    DateTime? submittedAt,
    int daysLate = 0,
    bool reasonRequired = false,
    String? lateReason,
    String? link,
    DateTime? deadline,
  }) => InternTask(
    id: 't',
    title: 'Release notes',
    status: status,
    isVerified: verified,
    appraisalStatus: appraisal,
    submittedAt: submittedAt,
    daysLate: daysLate,
    lateReasonRequired: reasonRequired,
    lateReason: lateReason,
    outputLink: link,
    deadline: deadline,
  );
  final handedIn = DateTime.utc(2026, 12, 29);

  test('it is due from its deadline on, until it is handed in', () {
    final day = DateTime(2026, 12, 30);
    bool isDue(InternTask task) => task.isDueBy(day);

    expect(isDue(task(deadline: DateTime(2026, 12, 29))), isTrue);
    expect(isDue(task(deadline: day)), isTrue);
    expect(isDue(task(deadline: DateTime(2026, 12, 31))), isFalse);
    expect(isDue(task()), isFalse);
    // The backend's status can be older, or one the app doesn't know.
    for (final status in [InternTaskStatus.overdue, null]) {
      expect(isDue(task(status: status, deadline: day)), isTrue);
    }

    for (final done in [
      task(deadline: day, status: InternTaskStatus.waitingForReview),
      task(deadline: day, status: InternTaskStatus.completed),
      task(deadline: day, verified: true),
      // Sent back: only the first time has to be in time.
      task(deadline: day, submittedAt: handedIn),
    ]) {
      expect(isDue(done), isFalse, reason: '$done');
    }
  });

  group('where a task is', () {
    for (final (status, state, open) in [
      (InternTaskStatus.notStarted, InternTaskState.notStarted, true),
      (InternTaskStatus.inProgress, InternTaskState.inProgress, true),
      (InternTaskStatus.onHold, InternTaskState.onHold, true),
      (InternTaskStatus.overdue, InternTaskState.overdue, true),
      (
        InternTaskStatus.waitingForReview,
        InternTaskState.waitingForLead,
        false,
      ),
      (InternTaskStatus.completed, InternTaskState.waitingForLead, false),
      (null, null, true),
    ]) {
      test('${status?.name} is ${state?.name}', () {
        final each = task(status: status);
        expect(each.state, state);
        expect(each.isOpen, open);
      });
    }

    test('in progress after it was handed in: the Lead sent it back', () {
      final each = task(submittedAt: handedIn);
      expect(each.state, InternTaskState.sentBack);
      expect(each.isOpen, isTrue);
    });

    test('a task put on hold after that says so', () {
      expect(
        task(status: InternTaskStatus.onHold, submittedAt: handedIn).state,
        InternTaskState.onHold,
      );
    });

    test('returned by the Appraiser, it is the Lead’s move again', () {
      for (final status in [
        InternTaskStatus.completed,
        InternTaskStatus.waitingForReview,
      ]) {
        final each = task(
          status: status,
          submittedAt: handedIn,
          appraisal: AppraisalStatus.returned,
        );
        expect(each.state, InternTaskState.returned);
        expect(each.isOpen, isFalse);
      }
    });

    test('returned and then sent back by the Lead, it is the intern’s', () {
      final each = task(
        submittedAt: handedIn,
        appraisal: AppraisalStatus.returned,
      );
      expect(each.state, InternTaskState.sentBack);
      expect(each.isOpen, isTrue);
    });

    for (final (appraisal, state) in [
      (AppraisalStatus.pending, InternTaskState.waitingForAppraisal),
      (AppraisalStatus.returned, InternTaskState.waitingForAppraisal),
      (AppraisalStatus.approved, InternTaskState.appraised),
      (null, InternTaskState.verified),
    ]) {
      test('verified, appraisal ${appraisal?.name}: ${state.name}', () {
        for (final status in [InternTaskStatus.completed, null]) {
          final each = task(
            status: status,
            verified: true,
            appraisal: appraisal,
          );
          expect(each.state, state);
          expect(each.isOpen, isFalse, reason: 'verified is final');
        }
      });
    }
  });

  group('the reason for a delay', () {
    test('is not asked for in time', () {
      expect(task().asksLateReason, isFalse);
      expect(task().needsLateReason, isFalse);
    });

    test('is needed when the task is handed in after its deadline', () {
      final late = task(reasonRequired: true);
      expect(late.asksLateReason, isTrue);
      expect(late.needsLateReason, isTrue);
    });

    test('can be changed on a task that was late', () {
      final late = task(daysLate: 2, lateReason: 'Power cut.');
      expect(late.asksLateReason, isTrue);
      expect(late.needsLateReason, isTrue, reason: 'it can’t be taken back');
    });

    test('can be added to a late task without one', () {
      final late = task(daysLate: 2);
      expect(late.asksLateReason, isTrue);
      expect(late.needsLateReason, isFalse);
    });

    test('one that is stored doesn’t matter in time', () {
      final inTime = task(lateReason: 'Power cut.');
      expect(inTime.asksLateReason, isFalse);
      expect(inTime.needsLateReason, isFalse);
      expect(TaskSubmission.of(inTime).lateReason, isEmpty);
    });
  });

  group('handing in', () {
    const good = 'https://github.com/pixel/web/pull/1';
    Map<String, String> problems(
      String link, {
      String reason = '',
      InternTask? of,
    }) => TaskSubmission(
      link: link,
      lateReason: reason,
    ).problemsFor(of ?? task());

    test('starts with what is stored', () {
      expect(
        TaskSubmission.of(task(link: good, daysLate: 1, lateReason: 'Ill.')),
        const TaskSubmission(link: good, lateReason: 'Ill.'),
      );
      expect(TaskSubmission.of(task()), const TaskSubmission(link: ''));
    });

    test('takes any web link, spaces around it or not', () {
      for (final link in [good, '  $good\n', 'http://x.in', 'HTTPS://X.IN/a']) {
        expect(problems(link), isEmpty, reason: link);
      }
    });

    test('needs a link', () {
      for (final link in ['', '   ']) {
        expect(problems(link), {'output_link': 'Enter the link to your work.'});
      }
    });

    test('takes nothing else for a link', () {
      for (final link in [
        'github.com/pixel/web',
        'ftp://x.in/a',
        'javascript:alert(1)',
        'https://',
        'my work',
        '$good and $good',
      ]) {
        expect(
          problems(link)['output_link'],
          startsWith('Enter one full link'),
          reason: link,
        );
      }
    });

    test('a link has at most 500 characters, without spaces around it', () {
      final longest = 'https://x.in/${'a' * 487}';
      expect(longest, hasLength(500));
      expect(problems(' $longest '), isEmpty);
      expect(problems('${longest}a'), {
        'output_link': 'A link can have at most 500 characters.',
      });
      // An emoji is one character, as the backend counts.
      expect(problems('https://x.in/${'🎉' * 487}'), isEmpty);
    });

    test('late, it needs a reason', () {
      final late = task(reasonRequired: true);
      expect(problems(good, reason: ' ', of: late), {
        'late_reason': 'Give a reason for the delay.',
      });
      expect(problems(good, reason: 'Ill.', of: late), isEmpty);
    });

    test('a reason has at most 1000 characters', () {
      final late = task(daysLate: 1);
      expect(problems(good, reason: ' ${'a' * 1000} ', of: late), isEmpty);
      expect(problems(good, reason: '🎉' * 1000, of: late), isEmpty);
      expect(problems(good, reason: 'a' * 1001, of: late), {
        'late_reason': 'A reason can have at most 1000 characters.',
      });
      expect(problems(good, reason: 'a' * 1001), isEmpty, reason: 'not sent');
    });

    test('names everything that is wrong at once', () {
      expect(problems('', of: task(reasonRequired: true)).keys, [
        'output_link',
        'late_reason',
      ]);
    });
  });

  test('the backend’s values are read, unknown ones are null', () {
    for (final each in InternTaskStatus.values) {
      expect(InternTaskStatus.fromWire(each.wire), each);
    }
    for (final each in AppraisalStatus.values) {
      expect(AppraisalStatus.fromWire(each.wire), each);
    }
    for (final each in TaskComplexity.values) {
      expect(TaskComplexity.fromWire(each.wire), each);
    }
    for (final each in TaskRating.values) {
      expect(TaskRating.fromWire(each.wire), each);
    }
    expect(InternTaskStatus.fromWire('ARCHIVED'), isNull);
    expect(AppraisalStatus.fromWire(null), isNull);
    expect(TaskComplexity.fromWire(''), isNull);
    expect(TaskRating.fromWire('good'), isNull);
  });
}
