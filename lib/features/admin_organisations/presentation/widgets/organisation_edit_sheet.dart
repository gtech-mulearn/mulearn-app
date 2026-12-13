import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/admin_organisations/domain/entities/admin_organisation.dart';
import 'package:mulearn_app/features/admin_organisations/presentation/providers/admin_organisations_providers.dart';

enum _Field { title, affiliation, location }

/// Edits an organisation's name, location and, for a college, affiliation
/// (`institutes/edit/<code>/` PUT). The backend replaces every field, so
/// the code, the type and the current district and affiliation go back
/// unchanged unless picked anew; nothing is blanked.
class OrganisationEditSheet extends ConsumerStatefulWidget {
  const OrganisationEditSheet({
    required this.organisation,
    required this.type,
    super.key,
  });

  final AdminOrganisation organisation;
  final AdminOrgType type;

  static Future<void> show(
    BuildContext context, {
    required AdminOrganisation organisation,
    required AdminOrgType type,
  }) => showMuSheet<void>(
    context,
    builder: (_) =>
        OrganisationEditSheet(organisation: organisation, type: type),
  );

  @override
  ConsumerState<OrganisationEditSheet> createState() =>
      _OrganisationEditSheetState();
}

class _OrganisationEditSheetState extends ConsumerState<OrganisationEditSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.organisation.title);
  late String? _affiliationId = widget.organisation.affiliationId;
  late String? _districtId = widget.organisation.districtId;
  late String? _districtLabel = widget.organisation.location;
  Map<_Field, String> _errors = const {};
  bool _busy = false;

  bool get _college => widget.type == AdminOrgType.college;

  /// The backend's field errors, by the field they belong to. A college
  /// without a valid affiliation is refused under `org_type`.
  static const _backendFields = {
    'title': _Field.title,
    'district': _Field.location,
    'affiliation': _Field.affiliation,
    'org_type': _Field.affiliation,
  };

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  void _clear(_Field field) => _errors = {..._errors}..remove(field);

  Future<void> _save() async {
    final districtId = _districtId;
    if (!(_formKey.currentState?.validate() ?? false) || districtId == null) {
      return;
    }
    setState(() {
      _busy = true;
      _errors = const {};
    });
    try {
      await ref
          .read(adminOrganisationActionsProvider.notifier)
          .update(
            code: widget.organisation.code,
            type: widget.type,
            title: _title.text,
            districtId: districtId,
            affiliationId: _college ? _affiliationId : null,
          );
      if (!mounted) return;
      MuToast.show(
        context,
        message: 'Organisation updated',
        type: MuToastType.success,
      );
      Navigator.of(context).pop();
    } on Object catch (e) {
      if (!mounted) return;
      final fields = e is ApiException
          ? e.fieldErrors
          : const <String, List<String>>{};
      setState(() {
        _busy = false;
        _errors = {
          for (final f in fields.entries)
            if (_backendFields[f.key] case final field?
                when field != _Field.affiliation || _college)
              field: f.value.firstOrNull ?? '',
        };
      });
      MuToast.show(
        context,
        message: ApiException.messageFor(e),
        type: MuToastType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.organisation;
    final affiliations = _college ? ref.watch(adminAffiliationsProvider) : null;
    final content = Form(
      key: _formKey,
      child: MuFormSheet(
        title: 'Edit ${widget.type.value.toLowerCase()}',
        lead: 'Its code, ${o.code}, stays the same.',
        action: MuButton(
          label: 'Save changes',
          block: true,
          loading: _busy,
          onPressed: _busy ? null : _save,
        ),
        children: [
          MuTextField(
            label: 'Name',
            controller: _title,
            maxLength: 100,
            textCapitalization: TextCapitalization.words,
            enabled: !_busy,
            error: _errors[_Field.title],
            onChanged: (_) {
              if (_errors.containsKey(_Field.title)) {
                setState(() => _clear(_Field.title));
              }
            },
            validator: (v) =>
                (v ?? '').trim().isEmpty ? 'Enter the name.' : null,
          ),
          if (affiliations != null) ...[
            MuSelectField(
              label: 'Affiliation',
              hint: 'Pick the university',
              loading: affiliations.isLoading,
              enabled: !_busy,
              error:
                  _errors[_Field.affiliation] ??
                  (affiliations.hasError && !affiliations.hasValue
                      ? "The affiliations couldn't load."
                      : null),
              options: [
                for (final a in affiliations.value ?? const <OrgChoice>[])
                  MuOption(a.id, a.label),
              ],
              value: _affiliationId,
              selectedLabel: o.affiliationName,
              onChanged: (v) => setState(() {
                _affiliationId = v;
                _clear(_Field.affiliation);
              }),
              validator: (_) =>
                  _affiliationId == null ? 'Pick the affiliation.' : null,
            ),
            if (affiliations.hasError && !affiliations.hasValue)
              Align(
                alignment: Alignment.centerLeft,
                child: MuButton(
                  label: 'Retry',
                  variant: MuButtonVariant.ghost,
                  size: MuButtonSize.small,
                  onPressed: () => ref.invalidate(adminAffiliationsProvider),
                ),
              ),
          ],
          MuSelectField(
            label: 'Location',
            hint: 'Search for the district',
            options: const [],
            enabled: !_busy,
            error: _errors[_Field.location],
            search: (query) async => [
              for (final l in await ref.read(
                adminLocationSearchProvider(query).future,
              ))
                MuOption(l.id, l.label),
            ],
            value: _districtId,
            selectedLabel: _districtLabel,
            onChanged: (v) => setState(() => _districtId = v),
            onPicked: (picked) => setState(() {
              _districtLabel = picked.label;
              _clear(_Field.location);
            }),
            validator: (_) => _districtId == null ? 'Pick the district.' : null,
          ),
        ],
      ),
    );
    return MuDiscardGuard(
      controllers: [_title],
      dirty:
          _affiliationId != widget.organisation.affiliationId ||
          _districtId != widget.organisation.districtId,
      saving: _busy,
      child: content,
    );
  }
}
