import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';
import 'package:mulearn_app/features/push_admin/presentation/providers/push_admin_providers.dart';

/// The engagement rules the backend knows (`api/push/config.py`), by key.
const _ruleMeta = <String, ({String name, String about})>{
  'MEETING_SOON': (
    name: 'Circle meeting soon',
    about: '1–2 hours before a meeting of the person’s circle.',
  ),
  'EVENT_SOON': (
    name: 'Event coming up',
    about: 'Within a day of an event they marked interested.',
  ),
  'STREAK_RESCUE': (
    name: 'Keep the streak',
    about: 'Evening, when a 2+ day karma streak would break today.',
  ),
  'COMEBACK': (
    name: 'Come back',
    about: 'After 3, 7, 14 and 30 days away, with new tasks in their groups.',
  ),
};

/// Push settings (verified Admins): the push engine's settings only. Pause
/// every push, the limits, sending speed and quiet hours (read-only here),
/// and which reminders and activity pushes go out. Campaigns, delivery
/// stats and the test push are in Push campaigns.
class PushSettingsScreen extends ConsumerStatefulWidget {
  const PushSettingsScreen({super.key});

  @override
  ConsumerState<PushSettingsScreen> createState() => _PushSettingsScreenState();
}

class _PushSettingsScreenState extends ConsumerState<PushSettingsScreen> {
  bool _saving = false;

  Future<void> _save(Map<String, Object?> patch) async {
    setState(() => _saving = true);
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
    } finally {
      if (mounted) setState(() => _saving = false);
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
            saving: _saving,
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

  /// "10:00 PM" for 22; 24 (a window's end) is midnight.
  /// "10:00 PM", held together so a range wraps at its dash, never between
  /// a time and its AM or PM.
  static String _hour(int h) =>
      formatTime(DateTime(2000, 1, 1, h)).replaceAll(' ', ' ');

  /// A notification type in words: "LC_JOIN_REQUEST" is "Circle join
  /// request".
  static String _typeLabel(String code) {
    final words = [
      for (final w in code.split('_'))
        if (w == 'LC') 'circle' else if (w.isNotEmpty) w.toLowerCase(),
    ];
    if (words.isEmpty) return code;
    final text = words.join(' ');
    return '${text[0].toUpperCase()}${text.substring(1)}';
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mu.colors;
    final g = config.global;
    final types = [
      for (final e in config.types.entries) (e.key, _typeLabel(e.key), e.value),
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
              ),
              _LimitRow(
                label: 'Reminders per person a day',
                value: formatCount(g.engagementDailyCap),
              ),
              _LimitRow(
                label: 'Sending speed',
                value: '${formatCount(g.maxPerMinute)} a minute',
              ),
              _LimitRow(
                label: 'Default quiet hours',
                value:
                    '${_hour(g.defaultQuietStart)} – '
                    '${_hour(g.defaultQuietEnd)}',
              ),
              _LimitRow(
                label: 'Reminder window',
                value:
                    '${_hour(g.nudgeWindowStart)} – '
                    '${_hour(g.nudgeWindowEnd)}',
                last: true,
              ),
            ],
          ),
        ),
        if (config.rules.isNotEmpty) ...[
          const MuSectionEyebrow('Reminders'),
          for (final rule in config.rules) ...[
            MuSurfaceCard(
              child: MuSwitchTile(
                label: _ruleMeta[rule.key]?.name ?? _typeLabel(rule.key),
                subtitle: _ruleMeta[rule.key]?.about,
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

class _LimitRow extends StatelessWidget {
  const _LimitRow({
    required this.label,
    required this.value,
    this.last = false,
  });

  final String label;
  final String value;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: MuSpacing.space2),
      decoration: last
          ? null
          : BoxDecoration(
              border: Border(bottom: BorderSide(color: c.line)),
            ),
      // Both sides wrap, so a long value can't squeeze the label away.
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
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
        ],
      ),
    );
  }
}
