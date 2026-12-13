import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/admin_approvals/data/admin_approvals_repository_provider.dart';
import 'package:mulearn_app/features/admin_approvals/domain/entities/approval_request.dart';

/// One decision a request offers: its button and what it does.
typedef ApprovalChoice = ({
  String label,
  MuButtonVariant variant,
  Future<void> Function() run,
});

/// A request in full: what the row has no room for (a task's description, a
/// mentor's reason, contact details), with the row's decisions. A decision
/// closes the sheet first; its own question or confirmation follows.
class RequestDetailsSheet extends StatelessWidget {
  const RequestDetailsSheet({
    required this.title,
    required this.facts,
    required this.choices,
    this.lead,
    this.note,
    super.key,
  });

  final String title;
  final String? lead;
  final List<(String, String)> facts;
  final List<ApprovalChoice> choices;

  /// Said above the choices: why there are none, on an admin's own request.
  final String? note;

  @override
  Widget build(BuildContext context) {
    final note = this.note;
    return MuFormSheet(
      title: title,
      lead: lead,
      action: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (note != null)
            Text(
              note,
              style: context.mu.text.caption,
              textAlign: TextAlign.center,
            ),
          for (var i = 0; i < choices.length; i++) ...[
            if (i > 0) const SizedBox(height: MuSpacing.space2),
            MuButton(
              label: choices[i].label,
              variant: choices[i].variant,
              block: true,
              onPressed: () {
                Navigator.pop(context);
                unawaited(choices[i].run());
              },
            ),
          ],
        ],
      ),
      children: [
        for (final (label, value) in facts) _Fact(label: label, value: value),
      ],
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    return Semantics(
      label: '$label: $value',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: mu.text.caption),
          const SizedBox(height: 2),
          Text(value, style: mu.text.body),
        ],
      ),
    );
  }
}

/// Asks why, before a rejection or a request for changes. Pops the trimmed
/// text; nothing is sent while it is empty.
class ReasonSheet extends StatefulWidget {
  const ReasonSheet({
    required this.title,
    required this.lead,
    required this.field,
    required this.action,
    required this.missing,
    this.danger = true,
    super.key,
  });

  final String title;

  /// Who reads it.
  final String lead;

  /// The field's label.
  final String field;

  /// The button's label.
  final String action;

  /// What to say when the field is empty.
  final String missing;

  /// A red button (a rejection) rather than a blue one.
  final bool danger;

  @override
  State<ReasonSheet> createState() => _ReasonSheetState();
}

class _ReasonSheetState extends State<ReasonSheet> {
  final _reason = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final content = MuFormSheet(
      title: widget.title,
      lead: widget.lead,
      action: MuButton(
        label: widget.action,
        variant: widget.danger
            ? MuButtonVariant.danger
            : MuButtonVariant.cobalt,
        block: true,
        onPressed: () {
          final text = _reason.text.trim();
          if (text.isEmpty) {
            setState(() => _error = widget.missing);
            return;
          }
          Navigator.pop(context, text);
        },
      ),
      children: [
        MuTextField(
          label: widget.field,
          controller: _reason,
          error: _error,
          autofocus: true,
          minLines: 2,
          maxLines: 5,
          maxLength: 500,
          textCapitalization: TextCapitalization.sentences,
          onChanged: (_) {
            if (_error != null) setState(() => _error = null);
          },
        ),
      ],
    );
    return MuDiscardGuard(controllers: [_reason], child: content);
  }
}

/// Approving an organisation a member added means mapping it to the
/// matching one in the directory (the backend requires it): the member is
/// then linked to that one. Pops the chosen organisation's id.
class MapOrganisationSheet extends ConsumerStatefulWidget {
  const MapOrganisationSheet({required this.request, super.key});

  final OrganisationRequest request;

  @override
  ConsumerState<MapOrganisationSheet> createState() =>
      _MapOrganisationSheetState();
}

class _MapOrganisationSheetState extends ConsumerState<MapOrganisationSheet> {
  String? _picked;
  String? _pickedLabel;
  String? _error;

  Future<List<MuOption>> _search(String query) async {
    final r = widget.request;
    final found = await ref
        .read(adminApprovalsRepositoryProvider)
        .searchOrganisations(r.orgType, query);
    return [
      for (final o in found)
        MuOption(o.id, o.place == null ? o.title : '${o.title} · ${o.place}'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.request;
    final type = r.orgType.isEmpty ? 'organisation' : r.orgType.toLowerCase();
    final content = MuFormSheet(
      title: 'Approve “${r.title}”?',
      lead: [
        'Pick the $type in the directory it matches.',
        if (r.requester != null) '${r.requester} is linked to that one.',
      ].join(' '),
      action: MuButton(
        label: 'Approve',
        block: true,
        onPressed: () {
          if (_picked == null) {
            setState(() => _error = 'Pick the $type to map it to.');
            return;
          }
          Navigator.pop(context, _picked);
        },
      ),
      children: [
        MuSelectField(
          label:
              '${type[0].toUpperCase()}${type.substring(1)} in the directory',
          hint: 'Search by name',
          options: const [],
          search: _search,
          value: _picked,
          selectedLabel: _pickedLabel,
          error: _error,
          onChanged: (id) => setState(() {
            _picked = id;
            _error = null;
          }),
          onPicked: (o) => setState(() => _pickedLabel = o.label),
        ),
      ],
    );
    return MuDiscardGuard(dirty: _picked != null, child: content);
  }
}
