import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/models/reference_option.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/push_admin/presentation/providers/push_admin_providers.dart';
import 'package:mulearn_app/features/team/domain/entities/campaign_draft.dart';
import 'package:mulearn_app/features/team/domain/entities/push_campaign.dart';
import 'package:mulearn_app/features/team/presentation/campaign_labels.dart';
import 'package:mulearn_app/features/team/presentation/campaign_links.dart';
import 'package:mulearn_app/features/team/presentation/providers/campaigns_controller.dart';
import 'package:mulearn_app/features/team/presentation/quiet_hours.dart';
import 'package:mulearn_app/features/team/presentation/text_limits.dart';
import 'package:mulearn_app/features/team/presentation/widgets/audience_picker.dart';

/// The one push composer: the text, where it opens, who gets it, when, and
/// quiet hours. Send test to me pushes the title, message and link to the
/// writer's own phones (the app's only test push); Save draft or Schedule
/// campaign creates the campaign and opens it, where Send now lives.
class CampaignFormScreen extends ConsumerStatefulWidget {
  const CampaignFormScreen({super.key});

  @override
  ConsumerState<CampaignFormScreen> createState() => _CampaignFormScreenState();
}

class _CampaignFormScreenState extends ConsumerState<CampaignFormScreen> {
  static const _titleMax = 100;
  static const _messageMax = 240;

  static const _audienceLabels = <AudienceType, String>{
    AudienceType.all: 'Everyone',
    AudienceType.roles: 'Roles',
    AudienceType.igs: 'Interest groups',
    AudienceType.colleges: 'Colleges',
    AudienceType.muids: 'μIDs',
  };

  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _message = TextEditingController();
  final _path = TextEditingController();

  String _link = kCampaignNoLink;
  AudienceType _type = AudienceType.all;
  List<ReferenceOption> _selected = const [];
  String? _audienceError;
  bool _schedule = false;
  DateTime? _when;
  bool _quietHours = true;
  bool _saving = false;
  bool _testing = false;

  /// While a save or a test push is on its way nothing opens a picker, so
  /// the page change after a save never lands under an open picker.
  bool get _busy => _saving || _testing;

  /// Choices away from a new campaign's, for the discard guard.
  bool get _changedChoices =>
      _link != kCampaignNoLink ||
      _type != AudienceType.all ||
      _selected.isNotEmpty ||
      _schedule ||
      _when != null ||
      !_quietHours;

  @override
  void dispose() {
    _title.dispose();
    _message.dispose();
    _path.dispose();
    super.dispose();
  }

  String? _required(String? value, String what) =>
      (value ?? '').trim().isEmpty ? 'Add $what.' : null;

  String? _pathError(String? value) {
    final path = (value ?? '').trim();
    if (path.isEmpty) return 'Add the app path, like /events.';
    if (!path.startsWith('/') || path.startsWith('//')) {
      return 'Start the path with a single /, like /events.';
    }
    return null;
  }

  /// The app path the push opens, or null to just open the app.
  String? get _route => switch (_link) {
    kCampaignNoLink => null,
    kCampaignCustomLink => _path.text.trim(),
    final path => path,
  };

  void _toast(String message, MuToastType type) {
    if (mounted) MuToast.show(context, message: message, type: type);
  }

  void _setType(AudienceType type) {
    if (type == _type) return;
    setState(() {
      _type = type;
      _selected = const [];
      _audienceError = null;
    });
  }

  void _setSchedule(bool on) {
    setState(() {
      _schedule = on;
      _when = on
          ? (_when ??
                ref
                    .read(clockProvider)()
                    .toLocal()
                    .add(const Duration(hours: 1)))
          : null;
    });
  }

  Future<void> _pickDay() async {
    final today = ref.read(clockProvider)().toLocal();
    final first = DateTime(today.year, today.month, today.day);
    final current = _when ?? today;
    final picked = await showDatePicker(
      context: context,
      initialDate: current.isBefore(first) ? first : current,
      firstDate: first,
      lastDate: first.add(const Duration(days: 365)),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _when = DateTime(
        picked.year,
        picked.month,
        picked.day,
        current.hour,
        current.minute,
      );
    });
  }

  Future<void> _pickTime() async {
    final current = _when ?? ref.read(clockProvider)().toLocal();
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current.hour, minute: current.minute),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _when = DateTime(
        current.year,
        current.month,
        current.day,
        picked.hour,
        picked.minute,
      );
    });
  }

  /// The audience ids to send, or null (with [_audienceError] set) when the
  /// audience isn't filled in. Each option's id is what the audience sends
  /// (a role's is its title).
  List<String>? _audienceIds() {
    String? error;
    List<String>? ids;
    switch (_type) {
      case AudienceType.all:
        ids = const [];
      case AudienceType.custom:
        error = 'Pick who gets it.';
      case AudienceType.roles:
        ids = [for (final o in _selected) o.id];
        error = ids.isEmpty ? 'Pick at least one role.' : null;
      case AudienceType.igs:
        ids = [for (final o in _selected) o.id];
        error = ids.isEmpty ? 'Pick at least one interest group.' : null;
      case AudienceType.colleges:
        ids = [for (final o in _selected) o.id];
        error = ids.isEmpty ? 'Add at least one college.' : null;
      case AudienceType.muids:
        ids = [for (final o in _selected) o.id];
        error = ids.isEmpty
            ? 'Pick at least one person.'
            : ids.length > kMaxAudienceMuids
            ? 'Up to $kMaxAudienceMuids people, you have ${ids.length}.'
            : null;
    }
    setState(() => _audienceError = error);
    return error == null ? ids : null;
  }

  /// Pushes the title, message and link to the user's own phones. Needs
  /// what a push shows (title, message, a valid path); not the audience.
  Future<void> _sendTest() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    setState(() => _testing = true);
    try {
      // The controller refreshes Sent history and the delivery stats, which
      // count every test push, even if this screen has closed by then.
      final result = await ref
          .read(campaignsControllerProvider.notifier)
          .sendTest(
            title: _title.text.trim(),
            body: _message.text.trim(),
            route: _route,
          );
      _toast(
        testPushLabel(result),
        result.sent > 0 ? MuToastType.success : MuToastType.error,
      );
    } on Object catch (e) {
      _toast(ApiException.messageFor(e), MuToastType.error);
    } finally {
      if (mounted) setState(() => _testing = false);
    }
  }

  Future<void> _submit() async {
    final valid = _formKey.currentState?.validate() ?? false;
    final ids = _audienceIds();
    if (!valid || ids == null) return;
    final when = _schedule ? _when : null;
    if (when != null && !when.isAfter(ref.read(clockProvider)().toLocal())) {
      _toast('Pick a time in the future.', MuToastType.error);
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() => _saving = true);
    try {
      final created = await ref
          .read(campaignsControllerProvider.notifier)
          .create(
            CampaignDraft(
              title: _title.text.trim(),
              body: _message.text.trim(),
              route: _route,
              audienceType: _type,
              audienceIds: ids,
              scheduledAt: when,
              respectQuietHours: _quietHours,
            ),
          );
      if (!mounted) return;
      _toast(
        when == null ? 'Draft saved' : 'Campaign scheduled',
        MuToastType.success,
      );
      context.pushReplacement(RoutePaths.adminPushCampaignPath(created.id));
    } on Object catch (e) {
      _toast(ApiException.messageFor(e), MuToastType.error);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final when = _when;
    // The push engine's settings, for the default quiet hours. Nothing
    // shows from them while they load or if they can't be read.
    final global = ref.watch(pushSettingsControllerProvider).value?.global;
    final scheduledInQuiet =
        global != null &&
        _quietHours &&
        _schedule &&
        when != null &&
        inDefaultQuietHours(when, global);
    final content = MuWorkspacePage(
      title: 'New push',
      bottom: Row(
        children: [
          Expanded(
            child: MuButton(
              label: 'Send test to me',
              variant: MuButtonVariant.outline,
              loading: _testing,
              loadingLabel: 'Sending',
              onPressed: _busy ? null : () => unawaited(_sendTest()),
            ),
          ),
          const SizedBox(width: MuSpacing.space3),
          Expanded(
            child: MuButton(
              label: _schedule ? 'Schedule campaign' : 'Save draft',
              loading: _saving,
              loadingLabel: 'Saving',
              onPressed: _busy ? null : () => unawaited(_submit()),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: muListPadding,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            if (global?.killSwitch ?? false) ...[
              const MuNudge(
                icon: LucideIcons.pauseCircle,
                message: kPushesPausedNotice,
              ),
              const SizedBox(height: MuSpacing.space4),
            ],
            MuTextField(
              label: 'Title',
              controller: _title,
              hint: 'Hackathon registrations close tonight',
              maxLength: _titleMax,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.next,
              validator: (v) =>
                  _required(v, 'a title') ?? tooLongError(v, _titleMax),
            ),
            const SizedBox(height: MuSpacing.space4),
            MuTextField(
              label: 'Message',
              controller: _message,
              hint: 'Teams of 2–4. Register in the app before 11:59 PM.',
              maxLength: _messageMax,
              maxLines: 4,
              minLines: 3,
              textCapitalization: TextCapitalization.sentences,
              validator: (v) =>
                  _required(v, 'a message') ?? tooLongError(v, _messageMax),
            ),
            const SizedBox(height: MuSpacing.space4),
            MuSelectField(
              label: 'Opens',
              value: _link,
              enabled: !_busy,
              options: [
                for (final (value, label) in kCampaignLinks)
                  MuOption(value, label),
              ],
              onChanged: (v) => setState(() => _link = v ?? kCampaignNoLink),
            ),
            if (_link == kCampaignCustomLink) ...[
              const SizedBox(height: MuSpacing.space4),
              MuTextField(
                label: 'App path',
                controller: _path,
                hint: '/events',
                keyboardType: TextInputType.url,
                validator: _pathError,
              ),
            ],
            const SizedBox(height: MuSpacing.space6),
            Text('Send to', style: mu.text.label.copyWith(color: c.ink2)),
            const SizedBox(height: MuSpacing.space2),
            Wrap(
              spacing: MuSpacing.space2,
              runSpacing: MuSpacing.space1,
              children: [
                for (final entry in _audienceLabels.entries)
                  MuFilterChip(
                    label: entry.value,
                    selected: _type == entry.key,
                    onTap: () => _setType(entry.key),
                  ),
              ],
            ),
            const SizedBox(height: MuSpacing.space3),
            AudiencePicker(
              type: _type,
              selected: _selected,
              enabled: !_busy,
              error: _audienceError,
              onChanged: (list) => setState(() {
                _selected = list;
                _audienceError = null;
              }),
            ),
            if (_audienceError != null && !AudiencePicker.picks(_type))
              Padding(
                padding: const EdgeInsets.only(top: MuSpacing.space2),
                child: Text(
                  _audienceError!,
                  style: mu.text.label.copyWith(color: c.danger),
                ),
              ),
            const SizedBox(height: MuSpacing.space5),
            MuSwitchTile(
              label: 'Schedule',
              subtitle: 'Send later instead of saving a draft.',
              value: _schedule,
              onChanged: _busy ? null : _setSchedule,
            ),
            if (_schedule && when != null)
              Padding(
                padding: const EdgeInsets.only(top: MuSpacing.space2),
                child: Row(
                  children: [
                    Expanded(
                      child: MuButton(
                        label: formatDay(when),
                        variant: MuButtonVariant.outline,
                        icon: LucideIcons.calendarDays,
                        onPressed: _busy ? null : () => unawaited(_pickDay()),
                      ),
                    ),
                    const SizedBox(width: MuSpacing.space3),
                    Expanded(
                      child: MuButton(
                        label: formatTime(when),
                        variant: MuButtonVariant.outline,
                        icon: LucideIcons.clock,
                        onPressed: _busy ? null : () => unawaited(_pickTime()),
                      ),
                    ),
                  ],
                ),
              ),
            MuSwitchTile(
              label: 'Respect quiet hours',
              // The backend skips them; nothing sends it to them later.
              subtitle:
                  "Skip people in their quiet hours. They don't get it "
                  'later.',
              value: _quietHours,
              onChanged: (v) => setState(() => _quietHours = v),
            ),
            if (scheduledInQuiet)
              Padding(
                padding: const EdgeInsets.only(top: MuSpacing.space2),
                child: Text(
                  'That time is in the default quiet hours '
                  '(${defaultQuietHoursLabel(global)}): people on them '
                  'will be skipped.',
                  style: mu.text.label.copyWith(color: c.warning),
                ),
              ),
          ],
        ),
      ),
    );
    return MuDiscardGuard(
      controllers: [_title, _message, _path],
      dirty: _changedChoices,
      saving: _saving,
      child: content,
    );
  }
}
