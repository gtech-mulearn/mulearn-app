import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_session.dart';
import 'package:mulearn_app/features/mentor/domain/entities/session_draft.dart';
import 'package:mulearn_app/features/mentor/domain/entities/session_enums.dart';
import 'package:mulearn_app/features/mentor/presentation/providers/mentor_sessions_controller.dart';
import 'package:mulearn_app/features/mentor/presentation/providers/persona_controller.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/session_labels.dart';

/// Create a session, or edit one when [sessionId] is given. An edit changes
/// title, description, mode, times, link and venue only — what the backend's
/// `SessionUpdateSerializer` accepts; a series is changed on the web.
class SessionFormScreen extends ConsumerWidget {
  const SessionFormScreen({this.sessionId, super.key});

  final String? sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = sessionId;
    final title = id == null ? 'New session' : 'Edit session';
    Widget waiting(String label) => MuWorkspacePage(
      title: title,
      body: Center(child: MuDotsLoader(label: label)),
    );
    Widget failed(Object error, VoidCallback retry) => MuWorkspacePage(
      title: title,
      body: ErrorRetryView(error: error, onRetry: retry),
    );
    if (id != null) {
      return ref
          .watch(mentorSessionProvider(id))
          .when(
            loading: () => waiting('Loading the session…'),
            error: (e, _) =>
                failed(e, () => ref.invalidate(mentorSessionProvider(id))),
            data: (session) => _SessionForm(title: title, editing: session),
          );
    }
    return ref
        .watch(sessionTargetsProvider)
        .when(
          loading: () => waiting('Loading where you mentor…'),
          error: (e, _) =>
              failed(e, () => ref.invalidate(sessionTargetsProvider)),
          data: (targets) {
            // Wait for who the mentor acts as (its scope is the default); a
            // failure just means no default.
            final persona = ref.watch(personaControllerProvider);
            if (persona.isLoading && !persona.hasValue) {
              return waiting('Loading where you mentor…');
            }
            final acting = persona.value;
            return _SessionForm(
              title: title,
              targets: targets,
              preferredEntityId: acting != null && acting.isMentor
                  ? acting.scopeId
                  : null,
            );
          },
        );
  }
}

class _SessionForm extends ConsumerStatefulWidget {
  const _SessionForm({
    required this.title,
    this.targets = const [],
    this.editing,
    this.preferredEntityId,
  });

  /// The top bar's title ("New session").
  final String title;
  final List<SessionTarget> targets;
  final MentorSession? editing;

  /// The scope the mentor acts in; preselected when it's a target.
  final String? preferredEntityId;

  @override
  ConsumerState<_SessionForm> createState() => _SessionFormState();
}

/// A target as one option id: its session type and entity together, since
/// a campus and an interest group could in principle share an id.
String _targetId(SessionTarget t) => '${t.type.wire}:${t.entityId}';

class _SessionFormState extends ConsumerState<_SessionForm> {
  late final TextEditingController _title;
  late final TextEditingController _description;
  late final TextEditingController _link;
  late final TextEditingController _venue;
  late final TextEditingController _max;
  late final TextEditingController _interval;
  late SessionDraft _draft;

  /// The draft as the form opened, to tell when it has changes.
  late final SessionDraft _startDraft;
  bool _busy = false;
  String? _formError;
  Map<String, String> _fieldErrors = const {};

  bool get _isEdit => widget.editing != null;

  @override
  void initState() {
    super.initState();
    final s = widget.editing;
    if (s != null) {
      _draft = SessionDraft(
        target: SessionTarget(
          type: s.type,
          entityId: s.entityId,
          label: s.entityName,
        ),
        title: s.title,
        description: s.description,
        mode: s.mode == SessionMode.unknown ? SessionMode.online : s.mode,
        startsLocal: s.startsAt.toLocal(),
        endsLocal: s.endsAt.toLocal(),
        meetingLink: s.meetingLink ?? '',
        venue: s.venue ?? '',
      );
    } else {
      // Tomorrow 10:00–11:00 local; the mentor adjusts.
      final now = ref.read(clockProvider)().toLocal();
      final starts = DateTime(now.year, now.month, now.day + 1, 10);
      _draft = SessionDraft(
        target:
            widget.targets
                .where((t) => t.entityId == widget.preferredEntityId)
                .firstOrNull ??
            (widget.targets.length == 1 ? widget.targets.single : null),
        title: '',
        description: '',
        mode: SessionMode.online,
        startsLocal: starts,
        endsLocal: starts.add(const Duration(hours: 1)),
        meetingLink: '',
        venue: '',
      );
    }
    _title = TextEditingController(text: _draft.title);
    _description = TextEditingController(text: _draft.description);
    _link = TextEditingController(text: _draft.meetingLink);
    _venue = TextEditingController(text: _draft.venue);
    _max = TextEditingController();
    _interval = TextEditingController(text: '1');
    _startDraft = _draft;
  }

  @override
  void dispose() {
    for (final c in [_title, _description, _link, _venue, _max, _interval]) {
      c.dispose();
    }
    super.dispose();
  }

  SessionDraft _current() => _draft.copyWith(
    title: _title.text,
    description: _description.text,
    meetingLink: _link.text,
    venue: _venue.text,
    maxParticipants: int.tryParse(_max.text.trim()),
    recurrenceInterval: int.tryParse(_interval.text.trim())?.clamp(1, 365) ?? 1,
  );

  Future<void> _pickDateTime({required bool start}) async {
    final initial =
        (start ? _draft.startsLocal : _draft.endsLocal) ?? DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 1),
      lastDate: DateTime(initial.year + 2),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null || !mounted) return;
    final picked = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    setState(() {
      if (start) {
        final length = (_draft.endsLocal ?? picked).difference(
          _draft.startsLocal ?? picked,
        );
        _draft = _draft.copyWith(
          startsLocal: picked,
          endsLocal: length.isNegative || length == Duration.zero
              ? picked.add(const Duration(hours: 1))
              : picked.add(length),
        );
      } else {
        _draft = _draft.copyWith(endsLocal: picked);
      }
    });
  }

  Future<void> _pickUntil() async {
    final starts = _draft.startsLocal ?? DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate:
          _draft.recurrenceEndDate ?? starts.add(const Duration(days: 28)),
      // The backend needs the end after the first session's day.
      firstDate: starts.add(const Duration(days: 1)),
      lastDate: DateTime(starts.year + 2),
    );
    if (date != null && mounted) {
      setState(() => _draft = _draft.copyWith(recurrenceEndDate: date));
    }
  }

  Future<void> _pasteLink() async {
    final text = (await Clipboard.getData(Clipboard.kTextPlain))?.text?.trim();
    if (text != null && text.isNotEmpty && mounted) {
      setState(() => _link.text = text);
      _edited('meeting_link');
    }
  }

  Future<void> _submit() async {
    final draft = _current();
    final problem = draft.validate();
    if (problem != null) {
      setState(() {
        _formError = problem;
        _fieldErrors = const {};
      });
      return;
    }
    setState(() {
      _busy = true;
      _formError = null;
      _fieldErrors = const {};
    });
    final actions = ref.read(sessionActionsProvider.notifier);
    try {
      final editing = widget.editing;
      if (editing != null) {
        final message = await actions.update(editing.id, draft);
        if (!mounted) return;
        MuToast.show(
          context,
          message: message.isEmpty ? 'Session updated' : message,
          type: MuToastType.success,
        );
        context.canPop()
            ? context.pop()
            : context.go(RoutePaths.mentorSessionDetailPath(editing.id));
        return;
      }
      final created = await actions.create(draft);
      if (!mounted) return;
      MuToast.show(
        context,
        message: created.message.isEmpty ? 'Session created' : created.message,
        type: MuToastType.success,
      );
      // Show what was just created, in place of the form.
      if (created.id.isEmpty) {
        context.canPop()
            ? context.pop()
            : context.go(RoutePaths.mentorSessions);
      } else {
        context.pushReplacement(RoutePaths.mentorSessionDetailPath(created.id));
      }
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        if (e is ApiException && e.fieldErrors.isNotEmpty) {
          _fieldErrors = {
            for (final f in e.fieldErrors.entries)
              f.key: f.value.firstOrNull ?? '',
          };
          // A field this form doesn't show (recurrence_*, non_field_errors,
          // …) still has to reach the mentor, under the form.
          final hidden = [
            for (final f in e.fieldErrors.entries)
              if (!_shownFields.contains(f.key)) ...f.value,
          ];
          if (hidden.isNotEmpty) _formError = hidden.join('\n');
        } else {
          _formError = ApiException.messageFor(e);
        }
      });
    }
  }

  /// Backend fields that have a place under an input on this form.
  static const _shownFields = {
    'entity_id',
    'title',
    'description',
    'meeting_link',
    'venue',
    'starts_at',
    'ends_at',
    'max_participants', //
  };

  /// A field's error: the backend's for that field, else the local one.
  String? _errorFor(String field) {
    final backend = _fieldErrors[field];
    if (backend != null) return backend;
    return switch ((field, _formError)) {
      ('title', 'Title is required.') => _formError,
      ('venue', 'Venue is required for a hybrid session.') => _formError,
      ('meeting_link', 'Meeting link is required for a hybrid session.') =>
        _formError,
      _ => null,
    };
  }

  String? get _generalError {
    final e = _formError;
    if (e == null) return null;
    return ['title', 'venue', 'meeting_link'].any((f) => _errorFor(f) == e)
        ? null
        : e;
  }

  /// A text field clears its own error as the mentor types; drop it here
  /// too, so the same error shows again if the next try fails the same way.
  void _edited(String field) {
    if (_fieldErrors.containsKey(field)) {
      setState(() => _fieldErrors = {..._fieldErrors}..remove(field));
    } else if (_formError != null && _errorFor(field) == _formError) {
      setState(() => _formError = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final noTarget = !_isEdit && widget.targets.isEmpty;
    final mode = _draft.mode;
    final starts = _draft.startsLocal;
    final ends = _draft.endsLocal;
    final until = _draft.recurrenceEndDate;
    final content = MuWorkspacePage(
      title: widget.title,
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_generalError != null) ...[
            Text(_generalError!, style: mu.text.body.copyWith(color: c.danger)),
            const SizedBox(height: MuSpacing.space2),
          ],
          MuButton(
            label: _isEdit ? 'Save changes' : 'Create session',
            loadingLabel: 'Please wait…',
            block: true,
            loading: _busy,
            onPressed: _busy || noTarget ? null : () => unawaited(_submit()),
          ),
        ],
      ),
      body: ListView(
        padding: muListPadding,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: [
          if (noTarget)
            MuSurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('No mentoring scope yet', style: mu.text.bodyStrong),
                  const SizedBox(height: MuSpacing.space1),
                  Text(
                    'An admin assigns the interest group, campus or company you mentor. '
                    'You can create sessions once you have one.',
                    style: mu.text.body.copyWith(color: c.ink2),
                  ),
                ],
              ),
            )
          else if (_isEdit)
            MuFieldChrome(
              label: 'Where',
              readOnly: true,
              child: Text(
                _draft.target?.label ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: mu.text.body.copyWith(fontSize: 16, color: c.ink2),
              ),
            )
          else
            MuSelectField(
              label: 'Where',
              value: _draft.target == null ? null : _targetId(_draft.target!),
              error: _fieldErrors['entity_id'],
              options: [
                for (final t in widget.targets) MuOption(_targetId(t), t.label),
              ],
              onChanged: (id) => setState(
                () => _draft = _draft.copyWith(
                  target: widget.targets
                      .where((t) => _targetId(t) == id)
                      .firstOrNull,
                ),
              ),
            ),
          const SizedBox(height: MuSpacing.space4),
          MuTextField(
            label: 'Title',
            controller: _title,
            error: _errorFor('title'),
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.next,
            onChanged: (_) => _edited('title'),
          ),
          const SizedBox(height: MuSpacing.space4),
          MuTextField(
            label: 'Description',
            controller: _description,
            error: _fieldErrors['description'],
            minLines: 2,
            maxLines: 5,
            onChanged: (_) => _edited('description'),
          ),
          const SizedBox(height: MuSpacing.space5),
          MuSegmented<SessionMode>(
            values: const [
              SessionMode.online,
              SessionMode.offline,
              SessionMode.hybrid,
            ],
            selected: mode,
            label: sessionModeLabel,
            onChanged: (m) => setState(() => _draft = _draft.copyWith(mode: m)),
          ),
          // Keyed: a MuTextField keeps the controller it was built with, so
          // when a mode change puts one field where the other was, an
          // unkeyed venue would still write into the link.
          if (mode != SessionMode.offline) ...[
            const SizedBox(height: MuSpacing.space4),
            MuTextField(
              key: const ValueKey('meeting-link'),
              label: 'Meeting link',
              controller: _link,
              error: _errorFor('meeting_link'),
              keyboardType: TextInputType.url,
              onChanged: (_) => _edited('meeting_link'),
              trailing: MuIconButton(
                icon: LucideIcons.clipboardPaste,
                tooltip: 'Paste link',
                variant: MuIconButtonVariant.sunk,
                onPressed: () => unawaited(_pasteLink()),
              ),
            ),
          ],
          if (mode != SessionMode.online) ...[
            const SizedBox(height: MuSpacing.space4),
            MuTextField(
              key: const ValueKey('venue'),
              label: 'Venue',
              controller: _venue,
              error: _errorFor('venue'),
              onChanged: (_) => _edited('venue'),
            ),
          ],
          const SizedBox(height: MuSpacing.space4),
          MuPickField(
            label: 'Starts',
            value: starts == null ? null : formatDayTime(starts),
            icon: LucideIcons.calendar,
            onTap: () => unawaited(_pickDateTime(start: true)),
          ),
          const SizedBox(height: MuSpacing.space4),
          MuPickField(
            label: 'Ends',
            value: ends == null ? null : formatDayTime(ends),
            icon: LucideIcons.clock,
            error: _fieldErrors['ends_at'] ?? _fieldErrors['starts_at'],
            onTap: () => unawaited(_pickDateTime(start: false)),
          ),
          if (!_isEdit) ...[
            const SizedBox(height: MuSpacing.space4),
            MuTextField(
              label: 'Max participants (optional)',
              controller: _max,
              error: _fieldErrors['max_participants'],
              keyboardType: TextInputType.number,
              onChanged: (_) => _edited('max_participants'),
            ),
            const SizedBox(height: MuSpacing.space2),
            MuSwitchTile(
              label: 'Repeats',
              value: _draft.isRecurring,
              onChanged: (v) =>
                  setState(() => _draft = _draft.copyWith(isRecurring: v)),
            ),
            if (_draft.isRecurring) ...[
              const SizedBox(height: MuSpacing.space2),
              Wrap(
                spacing: MuSpacing.space2,
                runSpacing: MuSpacing.space2,
                children: [
                  for (final (type, label) in const [
                    (RecurrenceType.daily, 'Daily'),
                    (RecurrenceType.weekly, 'Weekly'),
                    (RecurrenceType.monthly, 'Monthly'),
                  ])
                    MuFilterChip(
                      label: label,
                      selected: _draft.recurrenceType == type,
                      // Tapping the chosen one again clears it.
                      onTap: () => setState(
                        () => _draft = _draft.copyWith(
                          recurrenceType: _draft.recurrenceType == type
                              ? null
                              : type,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: MuSpacing.space4),
              MuTextField(
                label: 'Every (1 = each time)',
                controller: _interval,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: MuSpacing.space4),
              MuPickField(
                label: 'Until',
                value: until == null ? null : formatDay(until),
                placeholder: 'Pick a date',
                icon: LucideIcons.calendar,
                onTap: () => unawaited(_pickUntil()),
              ),
            ],
          ],
        ],
      ),
    );
    return MuDiscardGuard(
      controllers: [_title, _description, _link, _venue, _max, _interval],
      dirty: _draft != _startDraft,
      saving: _busy,
      child: content,
    );
  }
}
