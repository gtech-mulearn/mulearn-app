import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/closes_when_done.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/level_label.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_changed.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_choices.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_draft.dart';
import 'package:mulearn_app/features/mentor/domain/entities/task_request_status.dart';
import 'package:mulearn_app/features/mentor/presentation/providers/mentor_tasks_providers.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/reviewer_note_card.dart';

/// Proposes a task, or edits one when [taskId] is given. An edit sends only
/// what changed and puts the task back in review.
class MentorTaskFormScreen extends ConsumerWidget {
  const MentorTaskFormScreen({this.taskId, super.key});

  final String? taskId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = taskId;
    final title = id == null ? 'New task request' : 'Edit task request';
    Widget page(Widget body) => MuWorkspacePage(title: title, body: body);
    final latest = ref.watch(mentorTaskFormProvider(id));
    // Without a form yet, a retry shows that it loads.
    final loaded = latest.hasValue ? latest : latest.unwrapPrevious();
    return loaded.when(
      // A reload behind the form keeps it on screen, also one that fails.
      skipError: true,
      skipLoadingOnReload: true,
      loading: () =>
          page(const Center(child: MuDotsLoader(label: 'Loading the form…'))),
      error: (error, _) => page(
        ErrorRetryView(
          error: error,
          onRetry: () {
            ref.invalidate(mentorTaskChoicesProvider);
            if (id != null) ref.invalidate(mentorTaskProvider(id));
          },
        ),
      ),
      data: (form) => switch (form.task) {
        null when form.choices.interestGroups.isEmpty => page(
          const _NoInterestGroup(),
        ),
        final task => _TaskForm(
          title: title,
          choices: form.choices,
          editing: task,
        ),
      },
    );
  }
}

/// The task was approved while its form was open, or the form was opened by
/// a link.
class _NotEditable extends StatelessWidget {
  const _NotEditable({required this.id});

  final String id;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: muListPadding,
    child: MuStateDisplay(
      variant: MuStateVariant.noResults,
      title: 'This task can’t be changed',
      description:
          'You can change a task while it waits for approval or when it was '
          'sent back. Changing an approved one would take it offline.',
      action: MuButton(
        label: 'See the task',
        onPressed: () => context.canPop()
            ? context.pop()
            : context.go(RoutePaths.mentorTaskPath(id)),
      ),
    ),
  );
}

/// Every task belongs to an interest group, so without one there is nothing
/// to fill in.
class _NoInterestGroup extends ConsumerWidget {
  const _NoInterestGroup();

  @override
  Widget build(BuildContext context, WidgetRef ref) => MuRefresh(
    onRefresh: () => ref.refresh(mentorTaskChoicesProvider.future),
    child: SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: muListPadding,
      child: MuStateDisplay(
        variant: MuStateVariant.noResults,
        title: 'You’re not linked to an interest group',
        description:
            'Every task belongs to an interest group you mentor. Ask an admin '
            'to link you to one, or apply if you haven’t yet.',
        action: MuButton(
          label: 'Your applications',
          onPressed: () =>
              unawaited(context.push(RoutePaths.mentorApplications)),
        ),
      ),
    ),
  );
}

class _TaskForm extends ConsumerStatefulWidget {
  const _TaskForm({required this.title, required this.choices, this.editing});

  /// The top bar's title.
  final String title;
  final MentorTaskChoices choices;

  /// The task as last loaded: others can change it while the form is open.
  final MentorTask? editing;

  @override
  ConsumerState<_TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends ConsumerState<_TaskForm>
    with ClosesWhenDone<_TaskForm> {
  /// The "none" choice of the level picker.
  static const _noLevel = '';

  /// A longer number may not fit the backend's column.
  static const _maxDigits = 9;

  /// The fields in order, under the backend's names. An error shows under
  /// its field.
  final _fields = {
    for (final name in const [
      'title',
      'hashtag',
      'description',
      'ig',
      'type',
      'level',
      'skill_ids',
      'karma',
      'usage_count',
    ])
      name: GlobalKey(),
  };

  /// What is said about the task, above its fields.
  final _about = GlobalKey();

  /// The task as the form knows it. It stands still while the form is sent:
  /// a saved task has lost its note, and the page would jump as it closes.
  late MentorTask? _task = widget.editing;

  /// The one last loaded behind the form when [_task] was set. A save that
  /// was held back may know a newer one.
  late MentorTask? _loaded = widget.editing;

  /// The fields of [_task], to tell what the mentor changed.
  late MentorTaskDraft _start = switch (_task) {
    null => MentorTaskDraft.blank(_choices),
    final task => MentorTaskDraft.of(task, _choices),
  };

  /// What the pickers offer, with the task's own values among them.
  MentorTaskChoices get _choices => switch (_task) {
    null => widget.choices,
    final task => widget.choices.including(task),
  };

  /// The backend drops a skill that is no longer offered from a changed
  /// list, without a word.
  String? get _skillsHelp {
    final gone = switch (_task) {
      null => const <String>[],
      final task => [
        for (final skill in widget.choices.goneSkills(task)) skill.name,
      ],
    };
    return switch (gone) {
      [] => null,
      [final name] =>
        '$name is no longer offered. Changing the skills removes it.',
      _ =>
        '${gone.join(', ')} are no longer offered. Changing the skills '
            'removes them.',
    };
  }

  /// The reviewer sent the task back: saving it asks for another review.
  bool get _sendsAgain => switch (_task?.status) {
    TaskRequestStatus.changesRequested || TaskRequestStatus.rejected => true,
    _ => false,
  };

  /// The pickers' values. What is typed is in the controllers.
  late MentorTaskDraft _picked = _start;
  final _title = TextEditingController();
  final _hashtag = TextEditingController();
  final _description = TextEditingController();
  final _karma = TextEditingController();
  final _usage = TextEditingController();
  late final _typed = [_title, _hashtag, _description, _karma, _usage];
  Map<String, String> _errors = const {};
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _fillIn(_start);
  }

  /// Puts [draft] into the text fields. One that already reads so is left
  /// alone, with its cursor where it is.
  void _fillIn(MentorTaskDraft draft) {
    for (final (controller, text) in [
      (_title, draft.title),
      (_hashtag, draft.hashtag),
      (_description, draft.description),
      (_karma, '${draft.karma ?? ''}'),
      (_usage, '${draft.usageCount ?? ''}'),
    ]) {
      if (controller.text != text) controller.text = text;
    }
  }

  @override
  void didUpdateWidget(_TaskForm old) {
    super.didUpdateWidget(old);
    _catchUp();
  }

  /// Takes in what was loaded behind the form, once it isn't being sent.
  void _catchUp() {
    final loaded = widget.editing;
    if (_sending || loaded == null || loaded == _loaded) return;
    _takeIn(loaded);
  }

  /// Goes on with the task as it is [now]. A field the mentor left alone
  /// shows its new value. One they changed keeps theirs, and says so when it
  /// changed elsewhere too: only then may the next save replace it.
  void _takeIn(MentorTask now) {
    _loaded = widget.editing;
    final before = _task;
    if (before == null || now == before) return;
    final latest = MentorTaskDraft.of(now, widget.choices);
    final (mine, overtaken) = (
      _draft.onto(latest, before: _start),
      _draft.replaces(latest, before: _start),
    );
    setState(() {
      _task = now;
      _start = latest;
      _picked = mine;
      _errors = {
        ..._errors,
        for (final field in overtaken)
          field:
              'This changed while you were editing. Saving again replaces it.',
      };
    });
    _fillIn(mine);
    // A reviewer answered: show what they wrote, once it is on the page.
    final show = now.hasMovedOnSince(before) ? _about : _firstOf(overtaken);
    WidgetsBinding.instance.addPostFrameCallback((_) => _reveal(show));
  }

  @override
  void dispose() {
    for (final controller in _typed) {
      controller.dispose();
    }
    super.dispose();
  }

  MentorTaskDraft get _draft => _picked.copyWith(
    title: _title.text,
    hashtag: _hashtag.text,
    description: _description.text,
    karma: int.tryParse(_karma.text),
    usageCount: int.tryParse(_usage.text),
  );

  Future<void> _send() async {
    // Two taps can land before the button is switched off.
    if (_sending) return;
    final draft = _draft;
    final editing = _task;
    final problems = draft.problems(before: editing == null ? null : _start);
    if (problems.isNotEmpty) {
      _showErrors(problems);
      return;
    }
    // Nothing to save. A task that was sent back can still go again as it is.
    if (editing != null && !_sendsAgain && draft.toUpdateJson(_start).isEmpty) {
      _leave();
      return;
    }
    setState(() {
      _sending = true;
      _errors = const {};
    });
    final actions = ref.read(mentorTaskActionsProvider.notifier);
    try {
      final message = editing == null
          ? await actions.propose(draft)
          : await actions.update(
              editing,
              draft,
              before: _start,
              choices: widget.choices,
            );
      if (!mounted) return;
      MuToast.show(context, message: message, type: MuToastType.success);
      _leave(sent: true);
    } on MentorTaskChanged catch (e) {
      if (!mounted) return;
      setState(() => _sending = false);
      _takeIn(e.now);
      MuToast.show(
        context,
        message: 'Not saved: this task changed while you were editing.',
        type: MuToastType.error,
      );
    } on Object catch (e) {
      if (!mounted) return;
      setState(() => _sending = false);
      final errors = {
        if (e is ApiException)
          for (final MapEntry(:key, value: messages) in e.fieldErrors.entries)
            if (_fields.containsKey(key) && messages.isNotEmpty)
              key: messages.first,
      };
      _showErrors(errors);
      if (errors.isEmpty) {
        MuToast.show(
          context,
          message: ApiException.messageFor(e),
          type: MuToastType.error,
        );
      }
      _catchUp();
    }
  }

  /// Whoever opened the form is told whether something was [sent].
  void _leave({bool sent = false}) => closePage(
    orGoTo: switch (_task) {
      null => RoutePaths.mentorTasks,
      final task => RoutePaths.mentorTaskPath(task.id),
    },
    result: sent,
  );

  /// Puts [errors] under their fields and brings the first into view: the
  /// button stays on screen, the field may not.
  void _showErrors(Map<String, String> errors) {
    setState(() => _errors = errors);
    _reveal(_firstOf(errors.keys));
  }

  /// The one of [names] that comes first on the page.
  GlobalKey? _firstOf(Iterable<String> names) => _fields.entries
      .where((field) => names.contains(field.key))
      .firstOrNull
      ?.value;

  /// Scrolls to what [key] is on.
  void _reveal(GlobalKey? key) {
    final target = key?.currentContext;
    if (target == null) return;
    unawaited(
      Scrollable.ensureVisible(
        target,
        alignment: 0.1,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 250),
      ),
    );
  }

  /// A changed field's error no longer applies.
  void _clearError(String field) {
    if (!_errors.containsKey(field)) return;
    setState(() => _errors = {..._errors}..remove(field));
  }

  void _pick(String field, MentorTaskDraft picked) {
    setState(() => _picked = picked);
    _clearError(field);
  }

  @override
  Widget build(BuildContext context) {
    final task = _task;
    if (task != null && !task.status.canEdit) {
      return MuWorkspacePage(
        title: widget.title,
        body: _NotEditable(id: task.id),
      );
    }
    final choices = _choices;
    final fields = [
      Column(
        key: _about,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (task != null && ReviewerNoteCard.headingFor(task) != null) ...[
            ReviewerNoteCard(task: task),
            const SizedBox(height: MuSpacing.space4),
          ],
          Text(
            task != null && task.isSwitchedOn
                ? 'Learners can earn it now. Saving takes it offline until '
                      'it’s approved.'
                : 'A reviewer approves it before learners see it.',
            style: context.mu.text.caption,
          ),
        ],
      ),
      MuTextField(
        key: _fields['title'],
        enabled: !_sending,
        label: 'Title',
        controller: _title,
        maxLength: MentorTaskDraft.titleMax,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.next,
        error: _errors['title'],
        onChanged: (_) => _clearError('title'),
      ),
      MuTextField(
        key: _fields['hashtag'],
        enabled: !_sending,
        label: 'Hashtag',
        controller: _hashtag,
        hint: '#intro-to-git',
        help: 'Learners start their Discord post with it.',
        maxLength: MentorTaskDraft.hashtagMax,
        textInputAction: TextInputAction.next,
        error: _errors['hashtag'],
        onChanged: (_) => _clearError('hashtag'),
      ),
      MuTextField(
        key: _fields['description'],
        enabled: !_sending,
        label: 'Description (optional)',
        controller: _description,
        hint: 'What learners should do and share',
        minLines: 3,
        maxLines: 8,
        textCapitalization: TextCapitalization.sentences,
        error: _errors['description'],
        onChanged: (_) => _clearError('description'),
      ),
      MuSelectField(
        key: _fields['ig'],
        enabled: !_sending,
        label: 'Interest group',
        options: [
          for (final group in choices.interestGroups)
            MuOption(group.id, group.name),
        ],
        value: _picked.interestGroupId,
        error: _errors['ig'],
        onChanged: (id) => _pick('ig', _picked.copyWith(interestGroupId: id)),
      ),
      MuSelectField(
        key: _fields['type'],
        enabled: !_sending,
        label: 'Type',
        options: [
          for (final type in choices.types) MuOption(type.id, type.name),
        ],
        value: _picked.typeId,
        error: _errors['type'],
        onChanged: (id) => _pick('type', _picked.copyWith(typeId: id)),
      ),
      MuSelectField(
        key: _fields['level'],
        enabled: !_sending,
        label: 'Level (optional)',
        options: [
          const MuOption(_noLevel, 'No level'),
          for (final level in choices.levels)
            MuOption(level.id, levelLabel(level.name)),
        ],
        value: _picked.levelId ?? _noLevel,
        error: _errors['level'],
        onChanged: (id) => _pick(
          'level',
          _picked.copyWith(levelId: id == _noLevel ? null : id),
        ),
      ),
      MuMultiSelectField(
        key: _fields['skill_ids'],
        enabled: !_sending,
        label: 'Skills (optional)',
        hint: 'Pick skills',
        searchHint: 'Search skills',
        help: _skillsHelp,
        options: [
          for (final skill in choices.skills) MuOption(skill.id, skill.name),
        ],
        selected: [
          for (final skill in choices.skills)
            if (_picked.skillIds.contains(skill.id))
              MuOption(skill.id, skill.name),
        ],
        error: _errors['skill_ids'],
        onChanged: (skills) => _pick(
          'skill_ids',
          _picked.copyWith(skillIds: [for (final skill in skills) skill.id]),
        ),
      ),
      MuTextField(
        key: _fields['karma'],
        enabled: !_sending,
        label: 'Karma',
        controller: _karma,
        maxLength: _maxDigits,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        textInputAction: TextInputAction.next,
        error: _errors['karma'],
        onChanged: (_) => _clearError('karma'),
      ),
      MuTextField(
        key: _fields['usage_count'],
        enabled: !_sending,
        label: 'Usage count',
        controller: _usage,
        maxLength: _maxDigits,
        help: 'How many times one learner can earn it.',
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        error: _errors['usage_count'],
        onChanged: (_) => _clearError('usage_count'),
      ),
    ];
    return ListenableBuilder(
      listenable: Listenable.merge(_typed),
      builder: (context, page) => MuDiscardGuard(
        dirty: _draft.toUpdateJson(_start).isNotEmpty,
        saving: _sending,
        child: page!,
      ),
      child: MuWorkspacePage(
        title: widget.title,
        // Only the button: with the keyboard open, all else takes room from
        // the fields.
        bottom: MuButton(
          label: _sendsAgain
              ? 'Send again'
              : task == null
              ? 'Send for approval'
              : 'Save changes',
          loadingLabel: 'Sending…',
          block: true,
          loading: _sending,
          onPressed: _sending ? null : () => unawaited(_send()),
        ),
        // Not a lazy list: an error's field is found even when off screen.
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: muListPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, field) in fields.indexed) ...[
                if (i > 0) const SizedBox(height: MuSpacing.space4),
                field,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
