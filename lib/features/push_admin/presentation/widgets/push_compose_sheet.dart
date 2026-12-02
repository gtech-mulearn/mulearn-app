import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';
import 'package:mulearn_app/features/push_admin/presentation/providers/push_admin_providers.dart';

const _noneRoute = '__none__';
const _customRoute = '__custom__';

const _routeOptions = [
  MuOption(_noneRoute, 'Just open the app'),
  MuOption(RoutePaths.tasks, 'Tasks'),
  MuOption(RoutePaths.events, 'Events'),
  MuOption(RoutePaths.learningCircles, 'Learning circles'),
  MuOption(RoutePaths.interestGroups, 'Interest groups'),
  MuOption(RoutePaths.weeklyTwitches, 'Weekly Twitches'),
  MuOption(RoutePaths.opportunities, 'Jobs & internships'),
  MuOption(RoutePaths.projects, 'Projects'),
  MuOption(RoutePaths.problemStatements, 'Problem statements'),
  MuOption(RoutePaths.leaderboard, 'Leaderboard'),
  MuOption(_customRoute, 'Another app path…'),
];

const _audienceOptions = [
  MuOption('all', 'Everyone with the app'),
  MuOption('roles', 'People with a role'),
  MuOption('igs', 'Interest group members'),
  MuOption('colleges', 'Members of a college'),
  MuOption('muids', 'Specific people (muids)'),
];

String _audienceHint(PushAudienceType type) => switch (type) {
  PushAudienceType.all => '',
  PushAudienceType.roles =>
    'Comma-separated role titles, e.g. Student, Mentor, Campus Lead',
  PushAudienceType.igs => 'Comma-separated interest group IDs',
  PushAudienceType.colleges => 'Comma-separated college (organization) IDs',
  PushAudienceType.muids =>
    'Comma-separated muids (up to 5,000), e.g. for a pilot group',
};

/// Opens the composer bottom sheet for test pushes, drafts, and scheduled
/// campaigns.
Future<void> showPushComposeSheet(BuildContext context) =>
    showMuSheet<void>(context, builder: (_) => const _PushComposeSheet());

class _PushComposeSheet extends ConsumerStatefulWidget {
  const _PushComposeSheet();

  @override
  ConsumerState<_PushComposeSheet> createState() => _PushComposeSheetState();
}

class _PushComposeSheetState extends ConsumerState<_PushComposeSheet> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _body = TextEditingController();
  final _customRouteCtrl = TextEditingController();
  final _idsCtrl = TextEditingController();

  String _selectedLink = _noneRoute;
  PushAudienceType _audience = PushAudienceType.all;
  bool _respectQuiet = true;
  DateTime? _scheduledAt;
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    _customRouteCtrl.dispose();
    _idsCtrl.dispose();
    super.dispose();
  }

  String? get _resolvedRoute => switch (_selectedLink) {
    _noneRoute => null,
    _customRoute => _customRouteCtrl.text.trim(),
    final v => v,
  };

  List<String> _parseIds() => {
    for (final s in _idsCtrl.text.split(RegExp('[,\n]')))
      if (s.trim().isNotEmpty) s.trim(),
  }.toList();

  Future<void> _pickSchedule() async {
    final now = DateTime.now();
    final initial = _scheduledAt ?? now.add(const Duration(hours: 1));
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: now,
      lastDate: now.add(const Duration(days: 90)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null || !mounted) return;
    setState(() {
      _scheduledAt = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
      _error = null;
    });
  }

  Future<void> _sendTest() async {
    final title = _title.text.trim();
    final body = _body.text.trim();
    if (title.isEmpty || body.isEmpty) {
      setState(() => _error = 'Add a title and a message to test them.');
      return;
    }
    final route = _resolvedRoute;
    if (route != null && !route.startsWith('/')) {
      setState(() => _error = 'An app path starts with /, e.g. /events.');
      return;
    }
    setState(() => _error = null);
    final res = await ref
        .read(pushAdminActionsProvider.notifier)
        .sendTestPush(PushTestInput(title: title, body: body, route: route));
    if (!mounted) return;
    final actionState = ref.read(pushAdminActionsProvider);
    if (actionState.hasError) {
      MuToast.show(
        context,
        message: ApiException.messageFor(actionState.error!),
        type: MuToastType.error,
      );
      return;
    }
    if (res != null && res.sent > 0) {
      MuToast.show(
        context,
        message: 'Test push sent to ${res.sent} device(s).',
        type: MuToastType.success,
      );
    }
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final route = _resolvedRoute;
    if (route != null && !route.startsWith('/')) {
      setState(() => _error = 'An app path starts with /, e.g. /events.');
      return;
    }
    final ids = _parseIds();
    if (_audience != PushAudienceType.all && ids.isEmpty) {
      setState(() => _error = 'Add at least one value for this audience.');
      return;
    }
    if (_scheduledAt != null && _scheduledAt!.isBefore(DateTime.now())) {
      setState(
        () => _error =
            'Pick a time in the future, or clear schedule to save a draft.',
      );
      return;
    }
    setState(() => _error = null);

    final created = await ref
        .read(pushAdminActionsProvider.notifier)
        .createCampaign(
          PushCampaignInput(
            title: _title.text.trim(),
            body: _body.text.trim(),
            route: route,
            audience: PushAudience(type: _audience, ids: ids),
            scheduledAt: _scheduledAt,
            respectQuietHours: _respectQuiet,
          ),
        );
    if (!mounted) return;
    final actionState = ref.read(pushAdminActionsProvider);
    if (actionState.hasError) {
      MuToast.show(
        context,
        message: ApiException.messageFor(actionState.error!),
        type: MuToastType.error,
      );
      return;
    }
    if (created != null) {
      Navigator.of(context).pop();
      MuToast.show(
        context,
        message: _scheduledAt != null ? 'Campaign scheduled' : 'Draft saved',
        type: MuToastType.success,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final busy = ref.watch(pushAdminActionsProvider).isLoading;

    return Form(
      key: _formKey,
      child: MuFormSheet(
        title: 'New push campaign',
        lead:
            'Sent in batches, at most once per person, respecting quiet hours unless turned off.',
        action: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MuButton(
              label: _scheduledAt != null ? 'Schedule campaign' : 'Save draft',
              block: true,
              loading: busy,
              loadingLabel: 'Saving',
              onPressed: _submit,
            ),
            const SizedBox(height: MuSpacing.space2),
            MuButton(
              label: 'Send test to me',
              icon: LucideIcons.send,
              variant: MuButtonVariant.outline,
              block: true,
              onPressed: busy ? null : _sendTest,
            ),
          ],
        ),
        children: [
          MuTextField(
            label: 'Title',
            controller: _title,
            hint: 'Hackathon registrations close tonight',
            maxLength: 100,
            textCapitalization: TextCapitalization.sentences,
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Add a title.' : null,
          ),
          MuTextField(
            label: 'Message',
            controller: _body,
            hint: 'Teams of 2–4. Register in the app before 11:59 PM.',
            maxLength: 240,
            minLines: 2,
            maxLines: 4,
            textCapitalization: TextCapitalization.sentences,
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Add a message.' : null,
          ),
          MuSelectField(
            label: 'Opens',
            options: _routeOptions,
            value: _selectedLink,
            onChanged: (v) => setState(() {
              _selectedLink = v ?? _noneRoute;
              _error = null;
            }),
          ),
          if (_selectedLink == _customRoute)
            MuTextField(
              label: 'App path',
              controller: _customRouteCtrl,
              hint: '/events/<event id>',
              validator: (v) {
                if (_selectedLink != _customRoute) return null;
                final text = v?.trim() ?? '';
                if (!text.startsWith('/')) {
                  return 'An app path starts with /, e.g. /events.';
                }
                return null;
              },
            ),
          MuSelectField(
            label: 'Send to',
            options: _audienceOptions,
            value: _audience.name,
            onChanged: (v) => setState(() {
              _audience = PushAudienceType.values.firstWhere(
                (t) => t.name == v,
                orElse: () => PushAudienceType.all,
              );
              _error = null;
            }),
          ),
          if (_audience != PushAudienceType.all)
            MuTextField(
              label: 'Audience values',
              controller: _idsCtrl,
              minLines: 2,
              maxLines: 3,
              help: _audienceHint(_audience),
            ),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Send at (optional)', style: mu.text.bodyStrong),
                    const SizedBox(height: 2),
                    Text(
                      _scheduledAt == null
                          ? 'Leave empty to save as a draft.'
                          : formatDayTime(_scheduledAt!),
                      style: mu.text.caption.copyWith(color: c.ink2),
                    ),
                  ],
                ),
              ),
              if (_scheduledAt != null)
                MuButton(
                  label: 'Clear',
                  variant: MuButtonVariant.ghost,
                  size: MuButtonSize.small,
                  onPressed: () => setState(() => _scheduledAt = null),
                ),
              MuButton(
                label: _scheduledAt == null ? 'Pick time' : 'Change',
                variant: MuButtonVariant.outline,
                size: MuButtonSize.small,
                onPressed: _pickSchedule,
              ),
            ],
          ),
          MuSwitchTile(
            label: 'Respect quiet hours',
            subtitle: 'People in their quiet hours are skipped.',
            value: _respectQuiet,
            onChanged: (v) => setState(() => _respectQuiet = v),
          ),
          if (_error != null)
            Text(
              _error!,
              style: mu.text.body.copyWith(color: c.danger, fontSize: 13),
            ),
        ],
      ),
    );
  }
}
