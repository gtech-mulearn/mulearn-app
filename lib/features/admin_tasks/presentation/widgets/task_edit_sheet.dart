import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/task_changes.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/task_choices.dart';
import 'package:mulearn_app/features/admin_tasks/presentation/providers/admin_tasks_providers.dart';

/// Edits a task's details: the ones a phone is good for. The Discord link,
/// channel, organisation, event, bonus karma and skills stay on the web.
/// Saves only what changed, so nothing else is touched.
class TaskEditSheet extends ConsumerStatefulWidget {
  const TaskEditSheet({required this.task, required this.choices, super.key});

  final AdminTask task;
  final TaskChoices choices;

  static Future<void> show(
    BuildContext context, {
    required AdminTask task,
    required TaskChoices choices,
  }) => showMuSheet<void>(
    context,
    builder: (_) => TaskEditSheet(task: task, choices: choices),
  );

  @override
  ConsumerState<TaskEditSheet> createState() => _TaskEditSheetState();
}

class _TaskEditSheetState extends ConsumerState<TaskEditSheet> {
  /// `TaskList` column widths on the backend.
  static const _titleMax = 75;
  static const _hashtagMax = 75;

  /// The dashboard's karma range.
  static const _karmaMin = 10;
  static const _karmaMax = 9999;

  /// The "none" choice of the interest group and level pickers.
  static const _none = '';

  /// Backend field names this form shows errors under. Any other error is
  /// a toast.
  static const _fields = {
    'title',
    'hashtag',
    'description',
    'karma',
    'usage_count',
    'ig',
    'type',
    'level',
  };

  final _formKey = GlobalKey<FormState>();
  late final AdminTask _original = widget.task;
  late final _title = TextEditingController(text: _original.title);
  late final _hashtag = TextEditingController(text: _original.hashtag);
  late final _description = TextEditingController(text: _original.description);
  late final _karma = TextEditingController(
    text: _original.karma?.toString() ?? '',
  );
  late final _usage = TextEditingController(
    text: _original.usageCount.toString(),
  );
  late String _ig = _original.interestGroupId ?? _none;
  late String? _type = _original.typeId;
  late String _level = _original.levelId ?? _none;
  late bool _variableKarma = _original.variableKarma;
  Map<String, List<String>> _errors = const {};
  bool _busy = false;

  @override
  void dispose() {
    _title.dispose();
    _hashtag.dispose();
    _description.dispose();
    _karma.dispose();
    _usage.dispose();
    super.dispose();
  }

  String? _error(String field) => _errors[field]?.firstOrNull;

  String? _checkTitle(String? value) =>
      (value ?? '').trim().isEmpty ? 'Add a title.' : null;

  String? _checkHashtag(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return 'Add a hashtag.';
    // Only a changed hashtag is held to the dashboard's rule.
    if (text != _original.hashtag.trim() && !text.startsWith('#')) {
      return 'Start the hashtag with #.';
    }
    return null;
  }

  String? _checkKarma(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) {
      return _original.karma == null ? null : 'Add the karma.';
    }
    final karma = int.tryParse(text);
    if (karma == null) return 'Use whole numbers.';
    // Only a changed amount is held to the dashboard's range.
    if (karma != _original.karma && (karma < _karmaMin || karma > _karmaMax)) {
      return 'Use $_karmaMin to 9,999.';
    }
    return null;
  }

  String? _checkUsage(String? value) {
    final count = int.tryParse((value ?? '').trim());
    if (count == null) return 'Add the usage count.';
    if (count != _original.usageCount && count < 1) return 'Use 1 or more.';
    return null;
  }

  Future<void> _save() async {
    setState(() => _errors = const {});
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final changes = TaskChanges.diff(
      _original,
      title: _title.text,
      hashtag: _hashtag.text,
      description: _description.text,
      karma: int.tryParse(_karma.text.trim()),
      variableKarma: _variableKarma,
      usageCount: int.parse(_usage.text.trim()),
      interestGroupId: _ig == _none ? null : _ig,
      typeId: _type,
      levelId: _level == _none ? null : _level,
    );
    if (changes.isEmpty) {
      Navigator.of(context).pop();
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() => _busy = true);
    try {
      await ref
          .read(adminTaskActionsProvider.notifier)
          .save(_original.id, changes);
      if (!mounted) return;
      MuToast.show(context, message: 'Task saved', type: MuToastType.success);
      Navigator.of(context).pop();
    } on Object catch (e) {
      if (!mounted) return;
      final fields = e is ApiException
          ? e.fieldErrors
          : const <String, List<String>>{};
      setState(() => _errors = fields);
      // Errors on a field show under it; anything else is a toast.
      if (!fields.keys.any(_fields.contains)) {
        MuToast.show(
          context,
          message: ApiException.messageFor(e),
          type: MuToastType.error,
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final choices = widget.choices;
    final content = Form(
      key: _formKey,
      child: MuFormSheet(
        title: 'Edit task',
        lead:
            'The Discord link, channel, organisation, event, bonus karma and '
            'skills are edited on the web.',
        action: MuButton(
          label: 'Save',
          block: true,
          loading: _busy,
          onPressed: _busy ? null : () => unawaited(_save()),
        ),
        children: [
          MuTextField(
            label: 'Title',
            controller: _title,
            maxLength: _titleMax,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.next,
            error: _error('title'),
            validator: _checkTitle,
          ),
          MuTextField(
            label: 'Hashtag',
            controller: _hashtag,
            hint: '#intro-to-git',
            maxLength: _hashtagMax,
            textInputAction: TextInputAction.next,
            error: _error('hashtag'),
            validator: _checkHashtag,
          ),
          MuTextField(
            label: 'Description (optional)',
            controller: _description,
            minLines: 3,
            maxLines: 8,
            textCapitalization: TextCapitalization.sentences,
            error: _error('description'),
          ),
          MuSelectField(
            label: 'Interest group',
            options: [
              const MuOption(_none, 'No interest group'),
              for (final ig in choices.interestGroups) MuOption(ig.id, ig.name),
            ],
            value: _ig,
            error: _error('ig'),
            onChanged: (v) => setState(() => _ig = v ?? _none),
          ),
          MuSelectField(
            label: 'Type',
            options: [
              for (final type in choices.types) MuOption(type.id, type.name),
            ],
            value: _type,
            hint: 'Pick a type',
            error: _error('type'),
            validator: (_) => _type == null ? 'Pick a type.' : null,
            onChanged: (v) => setState(() => _type = v),
          ),
          MuSelectField(
            label: 'Level',
            options: [
              const MuOption(_none, 'No level'),
              for (final level in choices.levels)
                MuOption(level.id, level.name),
            ],
            value: _level,
            error: _error('level'),
            onChanged: (v) => setState(() => _level = v ?? _none),
          ),
          const MuFormSection('Karma'),
          MuTextField(
            label: 'Karma',
            controller: _karma,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textInputAction: TextInputAction.next,
            error: _error('karma'),
            validator: _checkKarma,
          ),
          MuSwitchTile(
            label: 'Variable karma',
            value: _variableKarma,
            onChanged: _busy ? null : (v) => setState(() => _variableKarma = v),
          ),
          MuTextField(
            label: 'Usage count',
            controller: _usage,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            error: _error('usage_count'),
            validator: _checkUsage,
          ),
        ],
      ),
    );
    return MuDiscardGuard(
      controllers: [_title, _hashtag, _description, _karma, _usage],
      dirty:
          _ig != (_original.interestGroupId ?? _none) ||
          _type != _original.typeId ||
          _level != (_original.levelId ?? _none) ||
          _variableKarma != _original.variableKarma,
      saving: _busy,
      child: content,
    );
  }
}
