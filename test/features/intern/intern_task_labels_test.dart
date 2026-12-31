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
        startsWith('Change what was asked for'),
      );
      expect(
        taskNextStep(task(InternTaskStatus.completed, handedIn: true)),
        startsWith('Your Lead or an admin checks it next.'),
      );
      expect(
        taskNextStep(
          task(
            InternTaskStatus.completed,
            handedIn: true,
            appraisal: AppraisalStatus.returned,
          ),
        ),
        startsWith('The Appraiser sent it back, so it’s checked again.'),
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
        'It’s verified. If the Appraiser agrees, you earn about '
        '1,200 karma.',
      );
      for (final karma in [null, 0]) {
        expect(
          taskNextStep(waiting(karma)),
          'It’s verified. The Appraiser decides its karma next.',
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

  group('what the home says about all of them', () {
    final today = DateTime(2026, 12, 30);
    final yesterday = DateTime(2026, 12, 29);
    final monday = DateTime(2026, 12, 28);
    final tomorrow = DateTime(2026, 12, 31);

    InternTask task(
      InternTaskStatus? status, {
      DateTime? deadline,
      bool handedIn = false,
      bool verified = false,
    }) => InternTask(
      id: 't',
      title: 'Release notes',
      status: status,
      deadline: deadline,
      submittedAt: handedIn ? DateTime.utc(2026, 12, 28) : null,
      isVerified: verified,
    );

    test('the most pressing, whatever their order', () {
      final sentBack = task(InternTaskStatus.inProgress, handedIn: true);
      final overdue = task(InternTaskStatus.overdue, deadline: yesterday);
      final late = task(InternTaskStatus.inProgress, deadline: yesterday);
      final older = task(InternTaskStatus.onHold, deadline: monday);
      final dueToday = task(InternTaskStatus.notStarted, deadline: today);
      final later = task(InternTaskStatus.inProgress, deadline: tomorrow);
      for (final (tasks, label) in [
        ([later, dueToday, overdue, sentBack], 'Sent back'),
        ([sentBack, overdue], 'Sent back'),
        ([later, dueToday, late, overdue], 'Overdue'),
        ([overdue, dueToday], 'Overdue'),
        ([later, dueToday, late], 'Was due yesterday'),
        ([late, older, dueToday], 'Was due Mon 28 Dec'),
        ([later, dueToday], 'Due today'),
        ([later], null),
        (<InternTask>[], null),
      ]) {
        expect(tasksDueLabel(tasks, today), label);
      }
    });

    test('overdue is what the list calls overdue, nothing else', () {
      for (final deadline in [yesterday, today, tomorrow, null]) {
        final each = task(InternTaskStatus.overdue, deadline: deadline);
        expect(tasksDueLabel([each], today), 'Overdue', reason: '$each');
      }
      // The backend only says so from the next night on, and no longer once
      // the intern goes on with it. The list says when it was due.
      for (final status in [
        InternTaskStatus.notStarted,
        InternTaskStatus.inProgress,
        InternTaskStatus.onHold,
        null,
      ]) {
        final each = task(status, deadline: yesterday);
        expect(
          tasksDueLabel([each], today),
          'Was due yesterday',
          reason: '$each',
        );
      }
    });

    test('nothing about what isn’t due, or was handed in already', () {
      for (final deadline in [yesterday, today, null]) {
        for (final each in [
          task(InternTaskStatus.waitingForReview, deadline: deadline),
          task(InternTaskStatus.completed, deadline: deadline),
          task(InternTaskStatus.inProgress, deadline: deadline, verified: true),
          // Sent back, then put aside by the intern: the list says on hold.
          task(InternTaskStatus.onHold, deadline: deadline, handedIn: true),
          if (deadline == null) task(InternTaskStatus.notStarted),
        ]) {
          expect(tasksDueLabel([each], today), isNull, reason: '$each');
        }
      }
    });
  });
}
