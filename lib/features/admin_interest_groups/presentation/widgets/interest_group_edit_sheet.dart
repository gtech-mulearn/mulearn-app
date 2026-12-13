import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/entities/admin_interest_group.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/entities/interest_group_changes.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/ig_labels.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/providers/admin_interest_groups_providers.dart';

/// Edits an Interest Group's details: the ones a phone is good for (no
/// images, people pickers or lists of links). Saves only what changed.
class InterestGroupEditSheet extends ConsumerStatefulWidget {
  const InterestGroupEditSheet({required this.group, super.key});

  final AdminInterestGroup group;

  static Future<void> show(BuildContext context, AdminInterestGroup group) =>
      showMuSheet<void>(
        context,
        builder: (_) => InterestGroupEditSheet(group: group),
      );

  @override
  ConsumerState<InterestGroupEditSheet> createState() =>
      _InterestGroupEditSheetState();
}

class _InterestGroupEditSheetState
    extends ConsumerState<InterestGroupEditSheet> {
  /// `InterestGroup` column widths on the backend.
  static const _nameMax = 75;
  static const _codeMax = 10;
  static const _hoursMax = 200;

  /// Backend field names this form shows errors for.
  static const _fields = {
    'name',
    'code',
    'category',
    'about',
    'resource',
    'office_hours',
  };

  final _formKey = GlobalKey<FormState>();
  late final AdminInterestGroup _original = widget.group;
  late final _name = TextEditingController(text: _original.name);
  late final _code = TextEditingController(text: _original.code);
  late String _category = _original.category;
  late final _about = TextEditingController(text: _original.about);
  late final _resource = TextEditingController(text: _original.resource);
  late final _hours = TextEditingController(text: _original.officeHours);
  Map<String, List<String>> _errors = const {};
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _code.dispose();
    _about.dispose();
    _resource.dispose();
    _hours.dispose();
    super.dispose();
  }

  String? _error(String field) => _errors[field]?.firstOrNull;

  String? _required(String? value, String what) =>
      (value ?? '').trim().isEmpty ? 'Add $what.' : null;

  Future<void> _save() async {
    setState(() => _errors = const {});
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final changes = InterestGroupChanges.diff(
      _original,
      name: _name.text,
      code: _code.text,
      category: _category,
      about: _about.text,
      resource: _resource.text,
      officeHours: _hours.text,
    );
    if (changes.isEmpty) {
      Navigator.of(context).pop();
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() => _busy = true);
    try {
      await ref
          .read(adminInterestGroupActionsProvider.notifier)
          .save(_original.id, changes);
      if (!mounted) return;
      MuToast.show(
        context,
        message: 'Interest group saved',
        type: MuToastType.success,
      );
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
    final content = Form(
      key: _formKey,
      child: MuFormSheet(
        title: 'Edit ${_original.name}',
        lead: 'Members see these details on the group’s page.',
        action: MuButton(
          label: 'Save',
          block: true,
          loading: _busy,
          onPressed: _busy ? null : () => unawaited(_save()),
        ),
        children: [
          MuTextField(
            label: 'Name',
            controller: _name,
            maxLength: _nameMax,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            error: _error('name'),
            validator: (v) => _required(v, 'a name'),
          ),
          MuTextField(
            label: 'Code',
            controller: _code,
            maxLength: _codeMax,
            textCapitalization: TextCapitalization.characters,
            textInputAction: TextInputAction.next,
            help: 'Changing the name or code renames the group’s roles too.',
            error: _error('code'),
            validator: (v) => _required(v, 'a code'),
          ),
          MuSelectField(
            label: 'Category',
            options: [
              for (final category in igCategories)
                MuOption(category, igCategoryLabel(category)),
            ],
            value: _category,
            error: _error('category'),
            onChanged: (v) {
              if (v != null) setState(() => _category = v);
            },
          ),
          MuTextField(
            label: 'About (optional)',
            controller: _about,
            minLines: 3,
            maxLines: 6,
            textCapitalization: TextCapitalization.sentences,
            error: _error('about'),
          ),
          MuTextField(
            label: 'Resource link (optional)',
            controller: _resource,
            hint: 'https://…',
            keyboardType: TextInputType.url,
            error: _error('resource'),
          ),
          MuTextField(
            label: 'Office hours (optional)',
            controller: _hours,
            hint: 'Mon–Fri, 6 PM to 8 PM',
            maxLength: _hoursMax,
            error: _error('office_hours'),
          ),
        ],
      ),
    );
    return MuDiscardGuard(
      controllers: [_name, _code, _about, _resource, _hours],
      dirty: _category != _original.category,
      saving: _busy,
      child: content,
    );
  }
}
