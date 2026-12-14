import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';
import 'package:mulearn_app/features/push_admin/presentation/providers/push_admin_providers.dart';
import 'package:mulearn_app/features/push_admin/presentation/push_rule_labels.dart';

/// Push settings (verified Admins): the push engine's settings only. Pause
/// every push, the limits, sending speed, default quiet hours and reminder
/// window (each edited in a sheet, within the range the backend accepts),
/// and which reminders and activity pushes go out. Reminder timing and copy
/// versions are edited on the web. Campaigns, delivery stats and the test
/// push are in Push campaigns.
class PushSettingsScreen extends ConsumerStatefulWidget {
  const PushSettingsScreen({super.key});

  @override
  ConsumerState<PushSettingsScreen> createState() => _PushSettingsScreenState();
}

class _PushSettingsScreenState extends ConsumerState<PushSettingsScreen> {
  Future<void> _save(Map<String, Object?> patch) async {
    try {
      await ref.read(pushSettingsControllerProvider.notifier).save(patch);
      if (mounted) {
        MuToast.show(
          context,
          message: 'Settings updated',
          type: MuToastType.success,
        );
      }
    } on Object catch (e) {
      if (mounted) {
        MuToast.show(
          context,
          message: ApiException.messageFor(e),
          type: MuToastType.error,
        );
      }
    }
  }

  /// Pausing stops every push for everyone, so it asks first; resuming
  /// doesn't.
  Future<void> _setPaused(bool pause) async {
    if (pause) {
      final confirmed = await showMuConfirm(
        context,
        destructive: true,
        title: 'Pause all pushes?',
        body:
            'No one gets a push until you turn this off. In-app '
            'notifications still arrive.',
        confirmLabel: 'Pause pushes',
      );
      if (!confirmed || !mounted) return;
    }
    await _save({
      'global': {'kill_switch': pause},
    });
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(pushSettingsControllerProvider);
    final saving = ref.watch(pushSettingsSavesProvider) > 0;
    return MuWorkspacePage(
      title: 'Push settings',
      body: async.when(
        skipError: true,
        loading: () => const Center(child: MuDotsLoader()),
        error: (error, _) => ErrorRetryView(
          error: error,
          onRetry: () => ref.invalidate(pushSettingsControllerProvider),
        ),
        data: (config) => MuRefresh(
          onRefresh: ref.read(pushSettingsControllerProvider.notifier).refresh,
          child: _Settings(
            config: config,
            saving: saving,
            onPause: (on) => unawaited(_setPaused(on)),
            onSave: (patch) => unawaited(_save(patch)),
          ),
        ),
      ),
    );
  }
}

class _Settings extends StatelessWidget {
  const _Settings({
    required this.config,
    required this.saving,
    required this.onPause,
    required this.onSave,
  });

  final PushAdminConfig config;

  /// A save is on its way: every switch waits for it.
  final bool saving;
  final ValueChanged<bool> onPause;
  final ValueChanged<Map<String, Object?>> onSave;

  /// Opens an editor while no save is on its way, and saves the settings
  /// it changed.
  VoidCallback? _edit(Future<Map<String, Object?>?> Function() open) => saving
      ? null
      : () => unawaited(() async {
          final changed = await open();
          if (changed != null && changed.isNotEmpty) {
            onSave({'global': changed});
          }
        }());

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final g = config.global;
    final zone =
        'in each person’s notification time zone '
        '(${g.defaultTimezone} by default)';
    PushLimit limit(String key) => config.limits[key] ?? (min: 0, max: 1 << 31);
    VoidCallback? count(
      String key, {
      required String title,
      required String lead,
      required String field,
      required int value,
    }) => _edit(
      () => _CountSheet.show(
        context,
        settingKey: key,
        title: title,
        lead: lead,
        field: field,
        value: value,
        limit: limit(key),
      ),
    );
    final types = [
      for (final e in config.types.entries)
        (e.key, pushCodeWords(e.key), e.value),
    ]..sort((a, b) => a.$2.compareTo(b.$2));
    return ListView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: muListPadding,
      children: [
        if (!config.configured) ...[
          const MuNudge(
            icon: LucideIcons.alertTriangle,
            message:
                "Nothing is sent: FIREBASE_CREDENTIALS isn't set on the "
                'server.',
          ),
          const SizedBox(height: MuSpacing.space3),
        ],
        MuSurfaceCard(
          child: MuSwitchTile(
            label: 'Pause all pushes',
            subtitle:
                'Stops every push at once. In-app notifications still '
                'arrive.',
            value: g.killSwitch,
            onChanged: saving ? null : onPause,
          ),
        ),
        const MuSectionEyebrow('Limits'),
        MuSurfaceCard(
          child: Column(
            children: [
              _LimitRow(
                label: 'Pushes per person a day',
                value: formatCount(g.dailyCap),
                onTap: count(
                  'daily_cap',
                  title: 'Pushes per person a day',
                  lead:
                      'Activity pushes, reminders and campaigns together. '
                      'Test pushes don’t count.',
                  field: 'Pushes a day',
                  value: g.dailyCap,
                ),
              ),
              _LimitRow(
                label: 'Reminders per person a day',
                value: formatCount(g.engagementDailyCap),
                onTap: count(
                  'engagement_daily_cap',
                  title: 'Reminders per person a day',
                  lead:
                      'Every kind of reminder together, inside the pushes '
                      'per person a day.',
                  field: 'Reminders a day',
                  value: g.engagementDailyCap,
                ),
              ),
              _LimitRow(
                label: 'Sending speed',
                value: '${formatCount(g.maxPerMinute)} a minute',
                onTap: count(
                  'max_per_minute',
                  title: 'Sending speed',
                  lead:
                      'Phones reached a minute across μLearn. Bigger sends '
                      'wait their turn.',
                  field: 'Phones a minute',
                  value: g.maxPerMinute,
                ),
              ),
              _LimitRow(
                label: 'Default quiet hours',
                value:
                    '${pushHourLabel(g.defaultQuietStart)} – '
                    '${pushHourLabel(g.defaultQuietEnd)}',
                onTap: _edit(
                  () => _HoursSheet.show(
                    context,
                    title: 'Default quiet hours',
                    lead: 'For people who haven’t set their own, $zone.',
                    keys: ('default_quiet_start', 'default_quiet_end'),
                    hours: (g.defaultQuietStart, g.defaultQuietEnd),
                    limits: (
                      limit('default_quiet_start'),
                      limit('default_quiet_end'),
                    ),
                    check: (from, to) => from == to
                        ? 'Pick different start and end hours.'
                        : null,
                  ),
                ),
              ),
              _LimitRow(
                label: 'Reminder window',
                value:
                    '${pushHourLabel(g.nudgeWindowStart)} – '
                    '${pushHourLabel(g.nudgeWindowEnd)}',
                last: true,
                onTap: _edit(
                  () => _HoursSheet.show(
                    context,
                    title: 'Reminder window',
                    lead:
                        'When streak and come-back reminders may go out, '
                        '$zone. Meeting and event reminders go out when '
                        'they’re due.',
                    keys: ('nudge_window_start', 'nudge_window_end'),
                    hours: (g.nudgeWindowStart, g.nudgeWindowEnd),
                    limits: (
                      limit('nudge_window_start'),
                      limit('nudge_window_end'),
                    ),
                    check: (from, to) => to <= from
                        ? 'The reminder window must end after it starts.'
                        : null,
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: MuSpacing.space2),
          child: Text(
            'Quiet hours and the reminder window are $zone.',
            style: mu.text.caption.copyWith(color: c.ink3),
          ),
        ),
        if (config.rules.isNotEmpty) ...[
          const MuSectionEyebrow('Reminders'),
          for (final rule in config.rules) ...[
            MuSurfaceCard(
              child: MuSwitchTile(
                label: pushRuleName(rule.key),
                subtitle: pushRuleAbout(rule),
                value: rule.enabled,
                onChanged: saving
                    ? null
                    : (on) => onSave({
                        'rules': {
                          rule.key: {'enabled': on},
                        },
                      }),
              ),
            ),
            const SizedBox(height: MuSpacing.space2),
          ],
        ],
        if (types.isNotEmpty) ...[
          const MuSectionEyebrow('Activity pushes'),
          MuSurfaceCard(
            child: Column(
              children: [
                for (var i = 0; i < types.length; i++) ...[
                  if (i > 0) Divider(height: 1, color: c.line),
                  MuSwitchTile(
                    label: types[i].$2,
                    value: types[i].$3,
                    onChanged: saving
                        ? null
                        : (on) => onSave({
                            'types': {types[i].$1: on},
                          }),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// One limit and its value; tapping it opens its editor.
class _LimitRow extends StatelessWidget {
  const _LimitRow({
    required this.label,
    required this.value,
    required this.onTap,
    this.last = false,
  });

  final String label;
  final String value;

  /// Null while a save is on its way.
  final VoidCallback? onTap;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    return Semantics(
      button: true,
      enabled: onTap != null,
      child: MuPressable(
        onTap: onTap,
        pressedScale: 0.98,
        child: Container(
          constraints: const BoxConstraints(minHeight: MuSizes.touchMin),
          padding: const EdgeInsets.symmetric(vertical: MuSpacing.space2),
          decoration: last
              ? null
              : BoxDecoration(
                  border: Border(bottom: BorderSide(color: c.line)),
                ),
          // Both sides wrap, so a long value can't squeeze the label away.
          child: Row(
            children: [
              Expanded(flex: 3, child: Text(label, style: mu.text.body)),
              const SizedBox(width: MuSpacing.space3),
              Expanded(
                flex: 2,
                child: Text(
                  value,
                  style: mu.text.bodyStrong,
                  textAlign: TextAlign.end,
                ),
              ),
              const SizedBox(width: MuSpacing.space1),
              Icon(
                LucideIcons.chevronRight,
                size: MuSizes.iconSm,
                color: c.ink3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Edits one whole number of the engine's settings within [limit].
/// Resolves to `{settingKey: value}` when it changed, `{}` when saved
/// unchanged, null when closed.
class _CountSheet extends StatefulWidget {
  const _CountSheet({
    required this.settingKey,
    required this.title,
    required this.lead,
    required this.field,
    required this.value,
    required this.limit,
  });

  final String settingKey;
  final String title;
  final String lead;
  final String field;
  final int value;
  final PushLimit limit;

  static Future<Map<String, Object?>?> show(
    BuildContext context, {
    required String settingKey,
    required String title,
    required String lead,
    required String field,
    required int value,
    required PushLimit limit,
  }) => showMuSheet<Map<String, Object?>>(
    context,
    builder: (_) => _CountSheet(
      settingKey: settingKey,
      title: title,
      lead: lead,
      field: field,
      value: value,
      limit: limit,
    ),
  );

  @override
  State<_CountSheet> createState() => _CountSheetState();
}

class _CountSheetState extends State<_CountSheet> {
  late final _text = TextEditingController(text: '${widget.value}');
  String? _error;

  String get _range =>
      'from ${formatCount(widget.limit.min)} to '
      '${formatCount(widget.limit.max)}';

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _save() {
    final n = int.tryParse(_text.text.trim());
    if (n == null || n < widget.limit.min || n > widget.limit.max) {
      setState(() => _error = 'Use a whole number $_range.');
      return;
    }
    Navigator.of(
      context,
    ).pop(n == widget.value ? <String, Object?>{} : {widget.settingKey: n});
  }

  @override
  Widget build(BuildContext context) => MuDiscardGuard(
    controllers: [_text],
    child: MuFormSheet(
      title: widget.title,
      lead: widget.lead,
      action: MuButton(label: 'Save', block: true, onPressed: _save),
      children: [
        MuTextField(
          label: widget.field,
          controller: _text,
          help: 'A whole number $_range.',
          error: _error,
          autofocus: true,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onSubmitted: (_) => _save(),
          onChanged: (_) {
            if (_error != null) setState(() => _error = null);
          },
        ),
      ],
    ),
  );
}

/// Edits a pair of whole hours (from, until), each within its limit, and
/// refuses the pair when [check] says why. Resolves to the keys that
/// changed with their new hours, `{}` when saved unchanged, null when
/// closed.
class _HoursSheet extends StatefulWidget {
  const _HoursSheet({
    required this.title,
    required this.lead,
    required this.keys,
    required this.hours,
    required this.limits,
    required this.check,
  });

  final String title;
  final String lead;
  final (String, String) keys;
  final (int, int) hours;
  final (PushLimit, PushLimit) limits;
  final String? Function(int from, int to) check;

  static Future<Map<String, Object?>?> show(
    BuildContext context, {
    required String title,
    required String lead,
    required (String, String) keys,
    required (int, int) hours,
    required (PushLimit, PushLimit) limits,
    required String? Function(int from, int to) check,
  }) => showMuSheet<Map<String, Object?>>(
    context,
    builder: (_) => _HoursSheet(
      title: title,
      lead: lead,
      keys: keys,
      hours: hours,
      limits: limits,
      check: check,
    ),
  );

  @override
  State<_HoursSheet> createState() => _HoursSheetState();
}

class _HoursSheetState extends State<_HoursSheet> {
  late int _from = widget.hours.$1;
  late int _to = widget.hours.$2;
  String? _error;

  static List<MuOption> _options(PushLimit limit) => [
    for (var h = limit.min; h <= limit.max; h++)
      MuOption('$h', pushHourLabel(h)),
  ];

  void _save() {
    final error = widget.check(_from, _to);
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    Navigator.of(context).pop({
      if (_from != widget.hours.$1) widget.keys.$1: _from,
      if (_to != widget.hours.$2) widget.keys.$2: _to,
    });
  }

  void _pick(String? id, {required bool from}) {
    final hour = int.tryParse(id ?? '');
    if (hour == null) return;
    setState(() {
      if (from) {
        _from = hour;
      } else {
        _to = hour;
      }
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) => MuDiscardGuard(
    dirty: _from != widget.hours.$1 || _to != widget.hours.$2,
    child: MuFormSheet(
      title: widget.title,
      lead: widget.lead,
      action: MuButton(label: 'Save', block: true, onPressed: _save),
      children: [
        MuSelectField(
          label: 'From',
          options: _options(widget.limits.$1),
          value: '$_from',
          onChanged: (id) => _pick(id, from: true),
        ),
        MuSelectField(
          label: 'Until',
          options: _options(widget.limits.$2),
          value: '$_to',
          error: _error,
          onChanged: (id) => _pick(id, from: false),
        ),
      ],
    ),
  );
}
