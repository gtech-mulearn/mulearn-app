import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/intern/domain/entities/appraisal_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_state.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_complexity.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_rating.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_task_labels.dart';

/// How tasks are put into words.
void main() {
  void allDiffer(Iterable<String> labels) {
    expect(labels.toSet(), hasLength(labels.length));
    expect(labels.where((label) => label.trim().isEmpty), isEmpty);
  }

  test('no two states, statuses, complexities or ratings read the same', () {
    allDiffer(InternTaskState.values.map(taskStateLabel));
    allDiffer(InternTaskStatus.values.map(taskStatusLabel));
    allDiffer(TaskComplexity.values.map(taskComplexityLabel));
    allDiffer(TaskRating.values.map(taskRatingLabel));
  });

  test('what the intern has to act on stands out, the rest doesn’t', () {
    for (final state in [null, ...InternTaskState.values]) {
      final urgent =
          state == InternTaskState.overdue || state == InternTaskState.sentBack;
      final look = taskStateLook(state);
      expect(look.tone == MuFeedTone.problem, urgent, reason: '$state');
      expect(look.pill == MuPillTone.danger, urgent, reason: '$state');
    }
  });

  group('what comes next', () {
    InternTask task(
      InternTaskStatus status, {
      bool handedIn = false,
      bool late = false,
      bool verified = false,
      AppraisalStatus? appraisal,
      int? pendingKarma,
    }) => InternTask(
      id: 't',
      title: 'Release notes',
      status: status,
      submittedAt: handedIn ? DateTime.utc(2026, 12, 29) : null,
      lateReasonRequired: late,
      isVerified: verified,
      appraisalStatus: appraisal,
      pendingKarma: pendingKarma,
    );

    test('nothing to say about a task that is being worked on', () {
      for (final status in [
        InternTaskStatus.notStarted,
        InternTaskStatus.inProgress,
        InternTaskStatus.onHold,
      ]) {
        expect(taskNextStep(task(status)), isNull);
      }
    });

    test('past the deadline, whatever the status says', () {
      for (final status in [
        InternTaskStatus.overdue,
        InternTaskStatus.inProgress,
      ]) {
        expect(
          taskNextStep(task(status, late: true)),
          'The deadline has passed. You can still submit it, with a reason '
          'for the delay.',
        );
      }
      // Overdue in the backend's nightly job, but not late: approved leave.
      expect(
        taskNextStep(task(InternTaskStatus.overdue)),
        'The deadline has passed. You can still submit it.',
      );
    });

    test('sent back, handed in, returned', () {
      expect(
        taskNextStep(task(InternTaskStatus.inProgress, handedIn: true)),
        startsWith('Change what your Lead asks for'),
      );
      expect(
        taskNextStep(task(InternTaskStatus.completed, handedIn: true)),
        startsWith('Your Lead checks it next.'),
      );
      expect(
        taskNextStep(
          task(
            InternTaskStatus.completed,
            handedIn: true,
            appraisal: AppraisalStatus.returned,
          ),
        ),
        startsWith('The Appraiser sent it back to your Lead'),
      );
    });

    test('verified: what it may bring, if that is known', () {
      InternTask waiting(int? karma) => task(
        InternTaskStatus.completed,
        verified: true,
        appraisal: AppraisalStatus.pending,
        pendingKarma: karma,
      );
      expect(
        taskNextStep(waiting(1200)),
        'Your Lead verified it. If the Appraiser agrees, it brings about '
        '1,200 karma.',
      );
      for (final karma in [null, 0]) {
        expect(
          taskNextStep(waiting(karma)),
          'Your Lead verified it. The Appraiser decides its karma next.',
        );
      }
    });

    test('nothing once it is through', () {
      for (final appraisal in [null, AppraisalStatus.approved]) {
        expect(
          taskNextStep(
            task(
              InternTaskStatus.completed,
              verified: true,
              appraisal: appraisal,
            ),
          ),
          isNull,
        );
      }
    });
  });

  test('a deadline, near and far', () {
    final today = DateTime(2026, 12, 30);
    for (final (deadline, label) in [
      (DateTime(2026, 12, 30), 'Due today'),
      (DateTime(2026, 12, 31), 'Due tomorrow'),
      (DateTime(2026, 12, 29), 'Was due yesterday'),
      (DateTime(2027), 'Due Fri 1 Jan'),
      (DateTime(2026, 12, 28), 'Was due Mon 28 Dec'),
      (DateTime(2025, 12, 28), 'Was due 28 Dec 2025'),
      (DateTime(2027, 9), 'Due 1 Sep 2027'),
    ]) {
      expect(taskDueLabel(deadline, today), label);
    }
  });
}
