import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/models/location_option.dart';
import 'package:mulearn_app/core/models/reference_option.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/profile/domain/entities/editable_profile.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_profile.dart';
import 'package:mulearn_app/features/profile/presentation/providers/college_change_controller.dart';
import 'package:mulearn_app/features/profile/presentation/providers/editable_profile_controller.dart';

const _months = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

/// Personal info plus an optional college change: two backend calls
/// (`PATCH .../profile/` and `PATCH .../college/change-college/`) behind one
/// Save, matching the reference dashboard's single modal. A form sheet.
///
/// Someone who signed up at a school, company or community has no college
/// yet and can add one here; change-college links it when there is none.
/// The college and department save together: Save asks for the missing half
/// instead of dropping the other, and a button clears the pick so the rest
/// of the form can save without it. If the details save but the college
/// doesn't, the sheet says whether it was refused or may have landed, and
/// closes so the details aren't sent twice.
class EditProfileSheet extends ConsumerStatefulWidget {
  const EditProfileSheet({required this.profile, super.key});

  final UserProfile profile;

  /// Opens the sheet over [context].
  static Future<void> show(BuildContext context, UserProfile profile) =>
      showMuSheet<void>(
        context,
        builder: (_) => EditProfileSheet(profile: profile),
      );

  @override
  ConsumerState<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends ConsumerState<EditProfileSheet> {
  final _fullName = TextEditingController();
  final _email = TextEditingController();
  final _mobile = TextEditingController();
  String _dob = '';
  String? _gender;
  Set<String> _communities = {};
  bool _prefilled = false;
  bool _saving = false;

  String? _countryId;
  String? _stateId;
  String? _districtId;
  String? _orgId;
  String? _departmentId;

  /// Set when Save finds only one of the college and department picked.
  bool _collegeIncomplete = false;

  /// What's missing when only one of the college and department is picked.
  String? get _collegeGap => switch ((_orgId, _departmentId)) {
    (null, null) || (String(), String()) => null,
    (null, _) => 'Pick the college for this department.',
    (_, null) => 'Pick your department to save the college.',
  };

  /// The college on the profile now, if any.
  String? get _collegeCode {
    final code = widget.profile.collegeCode;
    return (code ?? '').isEmpty ? null : code;
  }

  @override
  void dispose() {
    _fullName.dispose();
    _email.dispose();
    _mobile.dispose();
    super.dispose();
  }

  static const _genderOptions = [
    'Male',
    'Female',
    'Other',
    'Prefer not to say',
  ];

  /// The backend doesn't guarantee returning gender in the casing it was
  /// saved with (`"male"` for `"Male"`). Mirrors the reference dashboard's
  /// `normalizeGenderValue`: anything unrecognized maps to `null`.
  static String? _normalizeGender(String? value) {
    final raw = (value ?? '').trim().toLowerCase();
    if (raw.isEmpty) return null;
    for (final option in _genderOptions) {
      if (option.toLowerCase() == raw) return option;
    }
    return null;
  }

  void _prefill(EditableProfile editable) {
    if (_prefilled) return;
    _prefilled = true;
    _fullName.text = editable.fullName.isNotEmpty
        ? editable.fullName
        : widget.profile.fullName;
    _email.text = editable.email;
    _mobile.text = editable.mobile;
    _gender = _normalizeGender(
      editable.gender.isNotEmpty ? editable.gender : widget.profile.gender,
    );
    _dob = editable.dob;
    _communities = editable.communities.toSet();
    _districtId = editable.district?.id;
    _stateId = editable.district?.state.id;
    _countryId = editable.district?.state.country.id;
    _start = (
      gender: _gender,
      dob: _dob,
      communities: {..._communities},
      countryId: _countryId,
      stateId: _stateId,
      districtId: _districtId,
      orgId: _orgId,
      departmentId: _departmentId,
    );
  }

  /// The choices once prefilled, to tell when the sheet has changes.
  ({
    String? gender,
    String dob,
    Set<String> communities,
    String? countryId,
    String? stateId,
    String? districtId,
    String? orgId,
    String? departmentId,
  })?
  _start;

  bool get _changedChoices {
    final s = _start;
    if (s == null) return false;
    return _gender != s.gender ||
        _dob != s.dob ||
        !setEquals(_communities, s.communities) ||
        _countryId != s.countryId ||
        _stateId != s.stateId ||
        _districtId != s.districtId ||
        _orgId != s.orgId ||
        _departmentId != s.departmentId;
  }

  Future<void> _pickDob() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.tryParse(_dob) ?? DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked == null) return;
    setState(
      () => _dob =
          '${picked.year.toString().padLeft(4, '0')}-'
          '${picked.month.toString().padLeft(2, '0')}-'
          '${picked.day.toString().padLeft(2, '0')}',
    );
  }

  Future<void> _save() async {
    final gap = _collegeGap;
    if (gap != null) {
      setState(() => _collegeIncomplete = true);
      MuToast.show(context, message: gap, type: MuToastType.error);
      return;
    }
    // Send the pair just checked. The pickers are locked while saving, and
    // this keeps the college change to what was picked when Save was tapped.
    final (orgId, departmentId) = (_orgId, _departmentId);
    setState(() => _saving = true);
    // Set once the personal details are in, so a refused college says so.
    var detailsSaved = false;
    try {
      // The backend rejects an empty `dob` ("Date has wrong format"), unlike
      // mobile/gender which accept "" — so an unset DOB is omitted, not blank.
      final dob = _dob.trim();
      await ref
          .read(editableProfileControllerProvider.notifier)
          .save(
            fullName: _fullName.text.trim(),
            email: _email.text.trim(),
            mobile: _mobile.text.trim(),
            gender: _gender,
            dob: dob.isEmpty ? null : dob,
            communities: _communities.toList(),
          );
      detailsSaved = true;

      if (orgId != null && departmentId != null) {
        await ref
            .read(changeCollegeControllerProvider.notifier)
            .submit(orgId: orgId, departmentId: departmentId);
      }

      if (mounted) {
        MuToast.show(
          context,
          message: 'Profile saved',
          type: MuToastType.success,
        );
        Navigator.of(context).pop();
      }
    } on Object catch (e) {
      if (mounted) {
        if (detailsSaved) {
          _collegeFailed(e);
        } else {
          MuToast.show(
            context,
            message: ApiException.messageFor(e),
            type: MuToastType.error,
          );
        }
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  /// The details saved, but the college didn't come back saved. Closes as a
  /// full save would: staying open would send the details again on the next
  /// Save. Only a refusal from the backend means the college wasn't saved;
  /// after a timeout it may have been, and the refreshed profile shows which.
  void _collegeFailed(Object error) {
    final college = _collegeCode == null ? 'added' : 'changed';
    MuToast.show(
      context,
      message: _refused(error)
          ? "Your details are saved, but the college wasn't $college: "
                '${ApiException.messageFor(error)}'
          : 'Your details are saved, but the college may not have been '
                '$college. Check your profile before trying again.',
      type: MuToastType.error,
    );
    Navigator.of(context).pop();
  }

  /// Whether the backend answered and turned the request down. A timeout, a
  /// dropped connection or a server error leaves the outcome unknown.
  static bool _refused(Object error) =>
      error is ApiException &&
      switch (error.kind) {
        ApiErrorKind.validation ||
        ApiErrorKind.forbidden ||
        ApiErrorKind.notFound ||
        ApiErrorKind.unauthorized => true,
        ApiErrorKind.network ||
        ApiErrorKind.timeout ||
        ApiErrorKind.server ||
        ApiErrorKind.unknown => false,
      };

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final editableState = ref.watch(editableProfileControllerProvider)
      ..whenData(_prefill);
    final department = editableState.value?.department?.title;
    final collegeCode = _collegeCode;
    final dob = DateTime.tryParse(_dob);

    if (editableState.isLoading && !_prefilled) {
      return const SizedBox(
        height: 280,
        child: Center(child: MuDotsLoader(label: 'Loading your details…')),
      );
    }

    final content = MuFormSheet(
      title: 'Edit profile',
      lead: 'Your name shows on your profile, leaderboards and certificates.',
      action: MuButton(
        label: 'Save',
        block: true,
        loading: _saving,
        onPressed: _saving ? null : _save,
      ),
      children: [
        MuTextField(
          label: 'Full name',
          controller: _fullName,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
        ),
        MuTextField(
          label: 'Email',
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.email],
        ),
        MuTextField(
          label: 'Mobile',
          controller: _mobile,
          keyboardType: TextInputType.phone,
          autofillHints: const [AutofillHints.telephoneNumber],
        ),
        MuSelectField(
          label: 'Gender',
          value: _gender,
          options: [for (final o in _genderOptions) MuOption(o, o)],
          onChanged: (value) => setState(() => _gender = value),
        ),
        MuPickField(
          label: 'Date of birth',
          value: dob == null ? null : _long(dob),
          placeholder: 'Add your birthday',
          icon: LucideIcons.calendar,
          onTap: _pickDob,
        ),
        if (collegeCode == null) ...[
          const MuFormSection('College', note: 'Not added'),
          Text(
            'Studying at a college, or studied at one? Add it with your department, or leave these empty.',
            style: mu.text.caption.copyWith(color: c.ink2),
          ),
        ] else ...[
          MuFormSection(
            'College',
            note: [
              'Now: $collegeCode',
              if (department != null) department,
            ].join(' · '),
          ),
          Text(
            'Moved? Pick your new college and department. Leave these alone to keep the current one.',
            style: mu.text.caption.copyWith(color: c.ink2),
          ),
        ],
        ..._collegeFields(),
      ],
    );
    return MuDiscardGuard(
      controllers: [_fullName, _email, _mobile],
      dirty: _changedChoices,
      saving: _saving,
      child: content,
    );
  }

  static String _long(DateTime d) =>
      '${d.day} ${_months[d.month - 1]} ${d.year}';

  List<Widget> _collegeFields() {
    final countries = ref.watch(profileCountriesProvider);
    final states = _countryId == null
        ? null
        : ref.watch(profileStatesProvider(_countryId!));
    final districts = _stateId == null
        ? null
        : ref.watch(profileDistrictsProvider(_stateId!));
    final orgs = _districtId == null
        ? null
        : ref.watch(organizationsAndDepartmentsProvider(_districtId!));
    // Shown once Save has been tried, until the pair is whole (or empty).
    final gap = _collegeIncomplete ? _collegeGap : null;

    List<MuOption> places(List<LocationOption>? list) => [
      for (final o in list ?? const <LocationOption>[]) MuOption(o.id, o.name),
    ];
    List<MuOption> refs(List<ReferenceOption>? list) => [
      for (final o in list ?? const <ReferenceOption>[])
        MuOption(o.id, o.title),
    ];

    // Locked while saving, so what's on screen is what's being saved.
    final open = !_saving;

    return [
      MuSelectField(
        label: 'Country',
        value: _countryId,
        enabled: open,
        loading: countries.isLoading,
        options: places(countries.value),
        onChanged: (id) => setState(() {
          _countryId = id;
          _stateId = _districtId = _orgId = _departmentId = null;
        }),
      ),
      MuSelectField(
        label: 'State',
        value: _stateId,
        enabled: open && _countryId != null,
        loading: states?.isLoading ?? false,
        options: places(states?.value),
        onChanged: (id) => setState(() {
          _stateId = id;
          _districtId = _orgId = _departmentId = null;
        }),
      ),
      MuSelectField(
        label: 'District',
        value: _districtId,
        enabled: open && _stateId != null,
        loading: districts?.isLoading ?? false,
        options: places(districts?.value),
        onChanged: (id) => setState(() {
          _districtId = id;
          _orgId = _departmentId = null;
        }),
      ),
      MuSelectField(
        label: 'College',
        value: _orgId,
        enabled: open && _districtId != null,
        loading: orgs?.isLoading ?? false,
        options: refs(orgs?.value?.organizations),
        error: gap != null && _orgId == null ? gap : null,
        onChanged: (id) => setState(() => _orgId = id),
      ),
      MuSelectField(
        label: 'Department',
        value: _departmentId,
        enabled: open && _districtId != null,
        loading: orgs?.isLoading ?? false,
        options: refs(orgs?.value?.departments),
        error: gap != null && _departmentId == null ? gap : null,
        onChanged: (id) => setState(() => _departmentId = id),
      ),
      // The pickers can't be emptied one by one, so this drops the pick and
      // lets the rest of the form save on its own.
      if (_orgId != null || _departmentId != null)
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: MuButton(
            label: _collegeCode == null
                ? "Don't add a college"
                : 'Keep my current college',
            variant: MuButtonVariant.ghost,
            size: MuButtonSize.small,
            onPressed: open
                ? () => setState(() {
                    _orgId = _departmentId = null;
                    _collegeIncomplete = false;
                  })
                : null,
          ),
        ),
    ];
  }
}
