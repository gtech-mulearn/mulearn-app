import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';
import 'package:mulearn_app/features/intern/domain/entities/named_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_change.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_day_state.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_days.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_draft.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_prefill.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_task_choice.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_text.dart';

/// Which days can be logged and changed, and what a timesheet accepts.
void main() {
  // A Wednesday.
  final today = DateTime(2026, 12, 30);
  final yesterday = DateTime(2026, 12, 29);

  group('changing one', () {
    final sheet = InternTimesheet(
      id: 's',
      day: DateTime(2026, 12, 28),
      hours: 7,
      description: 'Planned the week.',
    );

    test('is possible until the end of the second day after it', () {
      expect(sheet.editableUntil, DateTime(2026, 12, 30));
      expect(sheet.isEditable(DateTime(2026, 12, 28)), isTrue);
      expect(sheet.isEditable(DateTime(2026, 12, 30)), isTrue);
      expect(sheet.isEditable(DateTime(2026, 12, 31)), isFalse);
    });

    test('sends only what differs, and needs a reason', () {
      const from = TimesheetText(
        hours: '7',
        description: 'Planned the week with the whole team.',
        blockers: 'No copy yet.',
      );
      TimesheetChange change(TimesheetText to, {String reason = 'Typo'}) =>
          TimesheetChange(from: from, to: to, reason: reason);

      expect(change(from.copyWith(hours: ' 7.00 ')).fields, isEmpty);
      expect(change(from.copyWith(hours: '7.5')).fields, {'hours'});
      expect(change(from.copyWith(blockers: '')).fields, {'blockers'});
      expect(
        change(
          from.copyWith(
            description: 'Planned the week with everyone in it.',
            endOfDayNote: 'Icons next.',
          ),
        ).fields,
        {'description', 'end_of_day_note'},
      );

      // What may be saved already is sent, whatever it says.
      final hours = change(from.copyWith(hours: '7.5'));
      final undone = change(from).copyWith(before: hours);
      expect(undone.fields, {'hours'});
      final blockers = change(from.copyWith(blockers: ''));
      expect(blockers.copyWith(before: hours).fields, {'hours', 'blockers'});
      // Also what was sent before that.
      expect(blockers.copyWith(before: undone).fields, {'hours', 'blockers'});

      expect(change(from).problems, isEmpty);
      expect(change(from, reason: ' ').problems, {
        'edit_reason': 'Say why you’re changing it.',
      });
      expect(change(from, reason: 'a' * 300).problems, isEmpty);
      expect(change(from, reason: '🎉' * 300).problems, isEmpty);
      expect(change(from, reason: 'a' * 301).problems, {
        'edit_reason': 'Use at most 300 characters.',
      });
      expect(change(from.copyWith(hours: '0'), reason: '').problems.keys, [
        'hours',
        'edit_reason',
      ]);
    });

    test('is there once all that was sent is, whatever the rest says', () {
      const from = TimesheetText(hours: '7', description: 'Planned the week.');
      final change = TimesheetChange(
        from: from,
        to: from.copyWith(hours: '6,50'),
        reason: 'Counted lunch',
      );
      expect(change.isSavedIn(sheet), isFalse);

      final changed = sheet.copyWith(hours: 6.5);
      expect(change.isSavedIn(changed), isTrue);
      expect(
        change.isSavedIn(changed.copyWith(endOfDayNote: 'From the web.')),
        isTrue,
      );
      // Put back after an attempt that may have saved another one.
      final undone = change.copyWith(to: from, before: change);
      expect(undone.isSavedIn(changed), isFalse);
      expect(undone.isSavedIn(sheet), isTrue);
    });
  });

  test('a timesheet has the reason of the attempt that was saved', () {
    final sheet = InternTimesheet(
      id: 's',
      day: DateTime(2026, 12, 28),
      hours: 6,
      description: 'Planned the week.',
      editReason: 'Counted lunch',
    );
    const text = TimesheetText(hours: '7', description: 'Planned the week.');
    TimesheetChange because(String reason, {TimesheetChange? before}) =>
        TimesheetChange(from: text, to: text, reason: reason, before: before);

    // The backend keeps it without the spaces around it.
    final lunch = because(' Counted lunch\n');
    expect(because('Typo', before: lunch).hasEarlierReason(sheet), isTrue);
    expect(
      because(
        'Typo',
        before: because('Forgot it', before: lunch),
      ).hasEarlierReason(sheet),
      isTrue,
    );
    // It is this one's.
    expect(lunch.copyWith(before: lunch).hasEarlierReason(sheet), isFalse);
    // Nobody gave it here.
    expect(because('Typo').hasEarlierReason(sheet), isFalse);
    expect(
      because('Typo', before: because('Forgot it')).hasEarlierReason(sheet),
      isFalse,
    );
    expect(
      because(
        'Typo',
        before: lunch,
      ).hasEarlierReason(sheet.copyWith(editReason: null)),
      isFalse,
    );
  });

  group('the days', () {
    TimesheetDays days({
      Set<DateTime> logged = const {},
      TimesheetPrefill? prefill = const TimesheetPrefill(),
      List<InternLeave>? leave = const [],
      DateTime? addedOn,
    }) => TimesheetDays(
      today: today,
      logged: logged,
      prefill: prefill,
      leave: leave,
      addedOn: addedOn,
    );

    /// Leave in December, from the [first] to the [last].
    InternLeave leave(
      int first,
      int last, {
      LeaveType? type = LeaveType.casual,
      LeaveStatus status = LeaveStatus.approved,
    }) => InternLeave(
      id: 'l$first',
      firstDay: DateTime(2026, 12, first),
      lastDay: DateTime(2026, 12, last),
      type: type,
      status: status,
    );

    test('today and yesterday can be logged, each once', () {
      expect(days().open, [today, yesterday]);
      expect(days(logged: {yesterday}).open, [today]);
      expect(days(logged: {today}).open, [yesterday]);
      expect(days(logged: {today, yesterday}).open, isEmpty);
    });

    test('whatever the backend would say, while that isn’t known', () {
      expect(days(prefill: null).open, [today, yesterday]);
    });

    test('none on leave, and none before an internship starts', () {
      expect(
        days(prefill: const TimesheetPrefill(onLeave: true)).open,
        isEmpty,
      );
      expect(
        days(
          prefill: const TimesheetPrefill(refusal: 'It starts on 01 Feb 2027.'),
        ).open,
        isEmpty,
      );
    });

    test('no day of approved leave', () {
      expect(days(leave: [leave(29, 29)]).open, [today]);
      expect(days(leave: [leave(30, 31)]).open, [yesterday]);
      expect(days(leave: [leave(21, 21), leave(29, 31)]).open, isEmpty);
      // Not known, or not approved.
      expect(days(leave: null).open, [today, yesterday]);
      expect(days(leave: [leave(29, 31, status: LeaveStatus.pending)]).open, [
        today,
        yesterday,
      ]);
    });

    test('the last day of an internship, on the day after it', () {
      TimesheetPrefill ended(DateTime lastDay) =>
          TimesheetPrefill(refusal: 'It ended.', lastDay: lastDay);
      expect(days(prefill: ended(yesterday)).open, [yesterday]);
      expect(
        days(prefill: ended(yesterday), logged: {yesterday}).open,
        isEmpty,
      );
      expect(days(prefill: ended(DateTime(2026, 12, 28))).open, isEmpty);
    });

    test('today is due on a working day, if it is known that it can be', () {
      TimesheetDays on(
        DateTime today, {
        TimesheetPrefill? prefill = const TimesheetPrefill(),
        Set<DateTime> logged = const {},
      }) => TimesheetDays(today: today, logged: logged, prefill: prefill);

      expect(on(today).isTodayDue, isTrue);
      // Yesterday isn't today.
      expect(on(today, logged: {yesterday}).isTodayDue, isTrue);
      expect(on(today, logged: {today}).isTodayDue, isFalse);
      for (final prefill in [
        null,
        const TimesheetPrefill(onLeave: true),
        const TimesheetPrefill(refusal: 'Not an active intern.'),
        TimesheetPrefill(refusal: 'It ended.', lastDay: yesterday),
      ]) {
        expect(
          on(today, prefill: prefill).isTodayDue,
          isFalse,
          reason: '$prefill',
        );
      }

      // Friday to Monday.
      for (final (day, due) in [
        (DateTime(2027), true),
        (DateTime(2027, 1, 2), false),
        (DateTime(2027, 1, 3), false),
        (DateTime(2027, 1, 4), true),
      ]) {
        expect(on(day).isTodayDue, due, reason: '$day');
      }
    });

    test('they are in this month, and on the 1st also in the last', () {
      final december = DateTime(2026, 12);
      expect(TimesheetDays.openMonths(today), {december});
      expect(TimesheetDays.openMonths(DateTime(2026, 12, 2)), {december});
      expect(TimesheetDays.openMonths(DateTime(2027)), {
        DateTime(2027),
        december,
      });
    });

    test('how a day stands in the calendar', () {
      final all = days(addedOn: DateTime(2026, 12, 17));
      TimesheetDayState state(int day, {bool isLogged = false}) =>
          all.stateOf(DateTime(2026, 12, day), isLogged: isLogged);

      expect(state(30), TimesheetDayState.open);
      expect(state(29), TimesheetDayState.open);
      expect(state(29, isLogged: true), TimesheetDayState.logged);
      // A Monday.
      expect(state(28), TimesheetDayState.missed);
      expect(state(28, isLogged: true), TimesheetDayState.logged);
      // Sunday, Saturday, Friday.
      expect(state(27), TimesheetDayState.none);
      expect(state(26), TimesheetDayState.none);
      expect(state(26, isLogged: true), TimesheetDayState.logged);
      expect(state(25), TimesheetDayState.missed);
      // The day they were added, and the one before.
      expect(state(17), TimesheetDayState.missed);
      expect(state(16), TimesheetDayState.none);
      // Tomorrow.
      expect(state(31), TimesheetDayState.none);
    });

    test('leave is leave: a weekend, a day to come and a long one', () {
      final all = days(
        addedOn: DateTime(2026, 12, 17),
        leave: [leave(24, 27), leave(29, 31), leave(14, 15)],
      );
      TimesheetDayState state(int day, {bool isLogged = false}) =>
          all.stateOf(DateTime(2026, 12, day), isLogged: isLogged);

      for (final day in [24, 25, 26, 27, 29, 30, 31, 14, 15]) {
        expect(state(day), TimesheetDayState.onLeave, reason: '$day');
      }
      expect(state(23), TimesheetDayState.missed);
      expect(state(28), TimesheetDayState.missed);
      // Whoever worked on such a day can have logged it.
      expect(state(24, isLogged: true), TimesheetDayState.logged);
      expect(all.leaveOn(DateTime(2026, 12, 25))?.id, 'l24');
      expect(all.leaveOn(DateTime(2026, 12, 28)), isNull);
    });

    test('a day is still expected on leave that isn’t given, or isn’t any', () {
      for (final other in [
        leave(28, 28, status: LeaveStatus.pending),
        leave(28, 28, status: LeaveStatus.rejected),
        leave(28, 28, status: LeaveStatus.cancelled),
        // A type there no longer is, like working from home.
        leave(28, 28, type: null),
      ]) {
        final all = days(addedOn: DateTime(2026, 12, 17), leave: [other]);
        expect(
          all.stateOf(DateTime(2026, 12, 28), isLogged: false),
          TimesheetDayState.missed,
          reason: '$other',
        );
      }
    });

    test('a weekend can be logged like any day', () {
      final sunday = TimesheetDays(
        today: DateTime(2026, 12, 27),
        logged: const {},
        prefill: const TimesheetPrefill(),
      );
      expect(
        sunday.stateOf(DateTime(2026, 12, 26), isLogged: false),
        TimesheetDayState.open,
      );
    });

    test('nothing is missed when it isn’t known since when, or till when', () {
      final monday = DateTime(2026, 12, 28);
      TimesheetDayState state(TimesheetDays days, [DateTime? day]) =>
          days.stateOf(day ?? monday, isLogged: false);
      final added = DateTime(2026, 11, 2);

      expect(state(days()), TimesheetDayState.none);
      expect(state(days(addedOn: added)), TimesheetDayState.missed);
      expect(
        state(days(addedOn: added, prefill: null)),
        TimesheetDayState.missed,
      );
      // It can have been leave.
      expect(state(days(addedOn: added, leave: null)), TimesheetDayState.none);
      // Not an active intern.
      const refused = TimesheetPrefill(refusal: 'No.');
      expect(
        state(days(addedOn: added, prefill: refused)),
        TimesheetDayState.none,
      );
      // It ended: that day still counts, the next doesn't.
      final friday = DateTime(2026, 12, 25);
      final ended = refused.copyWith(lastDay: friday);
      expect(
        state(days(addedOn: added, prefill: ended), friday),
        TimesheetDayState.missed,
      );
      expect(
        state(days(addedOn: added, prefill: ended)),
        TimesheetDayState.none,
      );
    });
  });

  group('what the backend has ready', () {
    test('says whether a logged day can be changed', () {
      const ready = TimesheetPrefill();
      const refused = TimesheetPrefill(refusal: 'No.');
      expect(ready.takesChanges, isTrue);
      expect(ready.copyWith(onLeave: true).takesChanges, isTrue);
      expect(refused.takesChanges, isFalse);
      // The internship ended.
      expect(refused.copyWith(lastDay: yesterday).takesChanges, isTrue);
    });

    test('goes on with what is ticked, each task once', () {
      TimesheetTaskChoice task(String id, [String title = 'Now']) =>
          TimesheetTaskChoice(id: id, title: title);
      final prefill = TimesheetPrefill(
        tasks: [task('b'), task('c')],
        refusal: 'It ended.',
      );
      expect(
        prefill.keeping([task('a', 'Before'), task('b', 'Before')]),
        prefill.copyWith(tasks: [task('a', 'Before'), task('b'), task('c')]),
      );
      expect(prefill.keeping(const []), prefill);
    });
  });

  group('the hours', () {
    for (final (typed, value) in [
      ('8', 8.0),
      (' 7.5 ', 7.5),
      ('7,5', 7.5),
      ('.5', 0.5),
      ('7.', 7.0),
      ('5.25', 5.25),
      ('24', 24.0),
      ('8.000', 8.0),
    ]) {
      test('“$typed” is $value', () {
        final text = TimesheetText(hours: typed);
        expect(text.hoursValue, value);
        expect(text.problems, isNot(contains('hours')));
      });
    }

    for (final (typed, problem) in [
      ('', 'Enter how many hours you worked.'),
      ('  ', 'Enter how many hours you worked.'),
      ('eight', 'Enter a number, like 7.5.'),
      ('.', 'Enter a number, like 7.5.'),
      ('7.5.1', 'Enter a number, like 7.5.'),
      ('-2', 'Enter a number, like 7.5.'),
      ('1e1', 'Enter a number, like 7.5.'),
      ('0', 'Enter more than 0 hours.'),
      ('0.00', 'Enter more than 0 hours.'),
      ('7.255', 'Use at most two decimals, like 7.25.'),
      ('24.01', 'A day has at most 24 hours.'),
      ('80', 'A day has at most 24 hours.'),
    ]) {
      test('“$typed”: $problem', () {
        expect(TimesheetText(hours: typed).problems['hours'], problem);
      });
    }
  });

  group('the description', () {
    String? problem(String description) =>
        TimesheetText(description: description).problems['description'];

    test('has 30 to 2,000 characters, spaces around it not counted', () {
      expect(problem('  '), 'Write what you did, in at least 30 characters.');
      expect(problem('${'a' * 29}     '), 'Write at least 30 characters.');
      expect(problem('a' * 30), isNull);
      expect(problem('a' * 2000), isNull);
      expect(problem('a' * 2001), 'Use at most 2,000 characters.');
    });

    test('is counted as the backend counts it: an emoji is one', () {
      expect(problem('🎉' * 29), 'Write at least 30 characters.');
      expect(problem('🎉' * 30), isNull);
      expect(
        TimesheetText(description: ' ${'🎉' * 12} ').descriptionLength,
        12,
      );
    });
  });

  test('the notes are optional, with a limit each', () {
    const text = TimesheetText(
      hours: '8',
      description: 'It went as planned today.',
    );
    final fine = text.copyWith(description: 'a' * 30);
    expect(fine.problems, isEmpty);
    expect(fine.copyWith(blockers: 'a' * 1000).problems, isEmpty);
    expect(fine.copyWith(blockers: 'a' * 1001).problems, {
      'blockers': 'Use at most 1,000 characters.',
    });
    expect(fine.copyWith(endOfDayNote: 'a' * 1001).problems, {
      'end_of_day_note': 'Use at most 1,000 characters.',
    });
    // An emoji is one character, as the backend counts.
    expect(
      fine.copyWith(blockers: '🎉' * 1000, endOfDayNote: '🎉' * 1000).problems,
      isEmpty,
    );
  });

  group('a task on it', () {
    TimesheetTaskChoice choice(InternTaskStatus? status, {bool link = false}) =>
        TimesheetTaskChoice(
          id: 't',
          title: 'Icon set',
          status: status,
          hasLink: link,
        );

    test('is in progress unless something else is picked', () {
      final icons = choice(InternTaskStatus.overdue);
      expect(icons.choices, [
        InternTaskStatus.inProgress,
        InternTaskStatus.onHold,
        InternTaskStatus.notStarted,
      ]);
      expect(
        icons.named(),
        const NamedTask(
          id: 't',
          title: 'Icon set',
          status: InternTaskStatus.inProgress,
        ),
      );
      expect(
        icons.named(status: InternTaskStatus.onHold, remark: 'No copy'),
        const NamedTask(
          id: 't',
          title: 'Icon set',
          status: InternTaskStatus.onHold,
          remark: 'No copy',
        ),
      );
    });

    test('can be handed in only when its link is stored', () {
      const review = InternTaskStatus.waitingForReview;
      expect(choice(null, link: true).choices.last, review);
      expect(choice(null, link: true).named(status: review).status, review);
      // The link is gone since it was picked.
      expect(choice(null).choices, isNot(contains(review)));
      expect(
        choice(null).named(status: review).status,
        InternTaskStatus.inProgress,
      );
    });

    test('keeps the status it was handed in with', () {
      for (final status in [
        InternTaskStatus.waitingForReview,
        InternTaskStatus.completed,
      ]) {
        final submitted = choice(status, link: true);
        expect(submitted.isSubmitted, isTrue);
        expect(submitted.choices, isEmpty);
        expect(
          submitted.named(status: InternTaskStatus.inProgress).status,
          status,
        );
      }
    });

    test('keeps what was picked when the task isn’t what it was', () {
      const review = InternTaskStatus.waitingForReview;
      final open = choice(InternTaskStatus.inProgress, link: true);
      final submitted = choice(review, link: true);
      NamedTask picked(InternTaskStatus status) =>
          NamedTask(id: 't', title: 'Icons', status: status, remark: 'No copy');

      for (final (what, before, now, status, expected) in [
        ('chosen', open, open, review, review),
        (
          'chosen',
          open,
          open,
          InternTaskStatus.onHold,
          InternTaskStatus.onHold,
        ),
        ('handed in since', open, submitted, InternTaskStatus.onHold, review),
        ('handed in', submitted, submitted, review, review),
        // The intern didn't choose to hand it in.
        ('sent back', submitted, open, review, InternTaskStatus.inProgress),
      ]) {
        expect(
          now.renamed(picked(status), before: before),
          NamedTask(
            id: 't',
            title: 'Icon set',
            status: expected,
            remark: 'No copy',
          ),
          reason: what,
        );
      }
    });
  });

  test('a stored timesheet is the draft when day, text and tasks agree', () {
    const task = NamedTask(
      id: 'a',
      title: 'A',
      status: InternTaskStatus.onHold,
      remark: ' No copy yet ',
    );
    const other = NamedTask(id: 'b', title: 'B');
    final draft = TimesheetDraft(
      day: today,
      text: const TimesheetText(
        hours: '7,50',
        description: ' Fixed the footer links on every page. ',
      ),
      tasks: const [task, other],
    );
    // The backend keeps the title a task had then.
    final same = task.copyWith(title: 'Old A', remark: 'No copy yet');
    final stored = InternTimesheet(
      id: 's',
      day: today,
      hours: 7.5,
      description: 'Fixed the footer links on every page.',
      tasks: [other, same],
    );
    expect(draft.isSavedAs(stored), isTrue);
    expect(draft.isSavedAs(stored.copyWith(day: yesterday)), isFalse);
    expect(draft.isSavedAs(stored.copyWith(hours: 7)), isFalse);
    expect(draft.isSavedAs(stored.copyWith(blockers: 'None')), isFalse);
    for (final tasks in [
      [same],
      [same, other, const NamedTask(id: 'c', title: 'C')],
      [same, const NamedTask(id: 'c', title: 'C')],
      [same.copyWith(status: InternTaskStatus.inProgress), other],
      [same.copyWith(remark: 'No copy'), other],
      [same.copyWith(remark: null), other],
      [same, other.copyWith(remark: 'Done')],
    ]) {
      expect(
        draft.isSavedAs(stored.copyWith(tasks: tasks)),
        isFalse,
        reason: '$tasks',
      );
    }
  });
}
