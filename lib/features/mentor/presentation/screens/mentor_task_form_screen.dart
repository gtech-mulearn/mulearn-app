import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/level_label.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';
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
    final choices = ref.watch(mentorTaskChoicesProvider);

    Widget whenLoaded<T>(
      AsyncValue<T> value, {
      required VoidCallback retry,
      required Widget Function(T value) builder,
    }) => value.when(
      // A reload behind the form never takes away what is being filled in.
      skipError: true,
      skipLoadingOnReload: true,
      loading: () => MuWorkspacePage(
        title: title,
        body: const Center(child: MuDotsLoader(label: 'Loading the form…')),
      ),
      error: (error, _) => MuWorkspacePage(
        title: title,
        body: ErrorRetryView(error: error, onRetry: retry),
      ),
      data: builder,
    );

    Widget form({MentorTask? editing}) => whenLoaded(
      choices,
      retry: () => ref.invalidate(mentorTaskChoicesProvider),
      builder: (choices) => editing == null && choices.interestGroups.isEmpty
          ? MuWorkspacePage(title: title, body: const _NoInterestGroup())
          : _TaskForm(title: title, choices: choices, editing: editing),
    );

    if (id == null) return form();
    final task = mentorTaskProvider(id);
    return whenLoaded(
      ref.watch(task),
      retry: () => ref.invalidate(task),
      builder: (task) => form(editing: task),
    );
  }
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
        variant: MuStateVariant.noTasks,
        title: 'You don’t mentor an interest group yet',
        description:
            'Every task belongs to an interest group you mentor. Apply for '
            'one, or ask an admin to link you to it.',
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
  final MentorTask? editing;

  @override
  ConsumerState<_TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends ConsumerState<_TaskForm> {
  /// The "none" choice of the level picker.
  static const _noLevel = '';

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

  // As the form opened: a reload must not change it halfway.
  late final _editing = widget.editing;
  late final MentorTaskChoices _choices;
  late final MentorTaskDraft _start;

  /// The reviewer sent the task back: saving it asks for another review.
  bool get _sendsAgain => switch (_editing?.status) {
    TaskRequestStatus.changesRequested || TaskRequestStatus.rejected => true,
    _ => false,
  };

  /// The pickers' values. What is typed is in the controllers.
  late MentorTaskDraft _picked;
  late final TextEditingController _title;
  late final TextEditingController _hashtag;
  late final TextEditingController _description;
  late final TextEditingController _karma;
  late final TextEditingController _usage;
  Map<String, String> _errors = const {};
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    final editing = _editing;
    if (editing == null) {
      _choices = widget.choices;
      _start = MentorTaskDraft.blank(_choices);
    } else {
      _choices = widget.choices.including(editing);
      _start = MentorTaskDraft.of(editing, _choices);
    }
    _picked = _start;
    _title = TextEditingController(text: _start.title);
    _hashtag = TextEditingController(text: _start.hashtag);
    _description = TextEditingController(text: _start.description);
    _karma = TextEditingController(text: _start.karma?.toString());
    _usage = TextEditingController(text: _start.usageCount?.toString());
  }

  late final _typed = [_title, _hashtag, _description, _karma, _usage];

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
    final draft = _draft;
    final editing = _editing;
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
    FocusScope.of(context).unfocus();
    setState(() {
      _sending = true;
      _errors = const {};
    });
    final actions = ref.read(mentorTaskActionsProvider.notifier);
    try {
      final message = editing == null
          ? await actions.propose(draft)
          : await actions.update(editing.id, draft, before: _start);
      if (!mounted) return;
      MuToast.show(context, message: message, type: MuToastType.success);
      _leave();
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
    }
  }

  void _leave() => context.canPop()
      ? context.pop()
      : context.go(
          _editing == null
              ? RoutePaths.mentorTasks
              : RoutePaths.mentorTaskPath(_editing.id),
        );

  /// Puts [errors] under their fields and brings the first into view: the
  /// button stays on screen, the field may not.
  void _showErrors(Map<String, String> errors) {
    setState(() => _errors = errors);
    final first = _fields.entries
        .where((field) => errors.containsKey(field.key))
        .firstOrNull
        ?.value
        .currentContext;
    if (first == null) return;
    unawaited(
      Scrollable.ensureVisible(
        first,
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
    final mu = context.mu;
    final editing = _editing;
    final fields = [
      if (editing != null && ReviewerNoteCard.headingFor(editing) != null)
        ReviewerNoteCard(task: editing),
      MuTextField(
        key: _fields['title'],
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
        label: 'Interest group',
        hint: 'Pick an interest group',
        options: [
          for (final group in _choices.interestGroups)
            MuOption(group.id, group.name),
        ],
        value: _picked.interestGroupId,
        error: _errors['ig'],
        onChanged: (id) => _pick('ig', _picked.copyWith(interestGroupId: id)),
      ),
      MuSelectField(
        key: _fields['type'],
        label: 'Type',
        hint: 'Pick a type',
        options: [
          for (final type in _choices.types) MuOption(type.id, type.name),
        ],
        value: _picked.typeId,
        error: _errors['type'],
        onChanged: (id) => _pick('type', _picked.copyWith(typeId: id)),
      ),
      MuSelectField(
        key: _fields['level'],
        label: 'Level (optional)',
        options: [
          const MuOption(_noLevel, 'No level'),
          for (final level in _choices.levels)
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
        label: 'Skills (optional)',
        hint: 'Pick skills',
        searchHint: 'Search skills',
        options: [
          for (final skill in _choices.skills) MuOption(skill.id, skill.name),
        ],
        selected: [
          for (final skill in _choices.skills)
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
        label: 'Karma',
        controller: _karma,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        textInputAction: TextInputAction.next,
        error: _errors['karma'],
        onChanged: (_) => _clearError('karma'),
      ),
      MuTextField(
        key: _fields['usage_count'],
        label: 'Usage count',
        controller: _usage,
        help: 'How many times one learner can earn it.',
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        error: _errors['usage_count'],
        onChanged: (_) => _clearError('usage_count'),
      ),
    ];
    return MuDiscardGuard(
      controllers: _typed,
      dirty: _picked != _start,
      saving: _sending,
      child: MuWorkspacePage(
        title: widget.title,
        bottom: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _sendsAgain
                  ? 'It goes back to an admin for approval.'
                  : 'An admin approves it before learners see it.',
              textAlign: TextAlign.center,
              style: mu.text.caption,
            ),
            const SizedBox(height: MuSpacing.space2),
            MuButton(
              label: _sendsAgain
                  ? 'Send again'
                  : editing == null
                  ? 'Send for approval'
                  : 'Save changes',
              loadingLabel: 'Sending…',
              block: true,
              loading: _sending,
              onPressed: _sending ? null : () => unawaited(_send()),
            ),
          ],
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
