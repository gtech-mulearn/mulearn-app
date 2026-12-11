import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';
import 'package:mulearn_app/features/push_admin/presentation/providers/push_admin_providers.dart';
import 'package:mulearn_app/features/push_admin/presentation/widgets/push_compose_sheet.dart';

enum _PushTab { campaigns, activity, settings }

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

const _skipLabels = <String, String>{
  'skipped_pref': 'turned off',
  'skipped_quiet': 'quiet hours',
  'skipped_cap': 'daily limit',
  'skipped_cooldown': 'cooldown',
  'skipped_disabled': 'paused',
  'no_device': 'no phone',
};

/// Admin & delegated operator screen for mobile push notifications:
/// campaigns, test sends, delivery stats, and engine settings.
class PushAdminScreen extends ConsumerStatefulWidget {
  const PushAdminScreen({super.key});

  @override
  ConsumerState<PushAdminScreen> createState() => _PushAdminScreenState();
}

class _PushAdminScreenState extends ConsumerState<PushAdminScreen> {
  _PushTab _tab = _PushTab.campaigns;
  int _statsDays = 14;

  @override
  Widget build(BuildContext context) {
    final canEditSettings =
        ref
            .watch(workspaceAccessProvider)
            .value
            ?.tool(AdminTool.pushSettings) ==
        WorkspaceState.open;

    return MuWorkspacePage(
      title: 'Push notifications',
      action: MuIconButton(
        icon: LucideIcons.plus,
        tooltip: 'New push campaign',
        onPressed: () => showPushComposeSheet(context),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space5,
              MuSpacing.space2,
              MuSpacing.space5,
              MuSpacing.space3,
            ),
            child: MuSegmented<_PushTab>(
              values: _PushTab.values,
              selected: _tab,
              label: (t) => switch (t) {
                _PushTab.campaigns => 'Campaigns',
                _PushTab.activity => 'Activity',
                _PushTab.settings => 'Settings',
              },
              onChanged: (t) => setState(() => _tab = t),
            ),
          ),
          Expanded(
            child: switch (_tab) {
              _PushTab.campaigns => const _CampaignsTab(),
              _PushTab.activity => _ActivityTab(
                days: _statsDays,
                onDaysChanged: (d) => setState(() => _statsDays = d),
              ),
              _PushTab.settings => _SettingsTab(canEdit: canEditSettings),
            },
          ),
        ],
      ),
    );
  }
}

// ── Campaigns tab ─────────────────────────────────────────────────────────────

class _CampaignsTab extends ConsumerWidget {
  const _CampaignsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final campaignsAsync = ref.watch(pushCampaignsProvider);

    return MuRefresh(
      onRefresh: () => ref.refresh(pushCampaignsProvider.future),
      child: campaignsAsync.when(
        skipError: true,
        loading: () => const Center(child: MuDotsLoader()),
        error: (err, _) => ErrorRetryView(
          error: err,
          onRetry: () => ref.invalidate(pushCampaignsProvider),
        ),
        data: (campaigns) {
          if (campaigns.isEmpty) {
            return ListView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              padding: muListPadding,
              children: [
                MuStateDisplay(
                  variant: MuStateVariant.noResults,
                  title: 'No push campaigns yet',
                  description:
                      'Create a campaign or send yourself a test push.',
                  action: MuButton(
                    label: 'New push',
                    icon: LucideIcons.bellRing,
                    onPressed: () => showPushComposeSheet(context),
                  ),
                ),
              ],
            );
          }

          return ListView.separated(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            padding: muListPadding,
            itemCount: campaigns.length,
            separatorBuilder: (_, __) =>
                const SizedBox(height: MuSpacing.space3),
            itemBuilder: (_, i) => _CampaignCard(campaign: campaigns[i]),
          );
        },
      ),
    );
  }
}

class _CampaignCard extends ConsumerWidget {
  const _CampaignCard({required this.campaign});

  final PushCampaign campaign;

  String _audienceSummary() {
    final a = campaign.audience;
    if (a.type == PushAudienceType.all) return 'Everyone';
    if (a.type == PushAudienceType.custom) return 'Another audience';
    final noun = switch (a.type) {
      PushAudienceType.roles => 'role',
      PushAudienceType.igs => 'interest group',
      PushAudienceType.colleges => 'college',
      PushAudienceType.muids => 'person',
      PushAudienceType.all || PushAudienceType.custom => '',
    };
    final count = a.ids.length;
    final plural = count == 1
        ? noun
        : (noun == 'person' ? 'people' : '${noun}s');
    return '$count $plural';
  }

  (String, MuPillTone, IconData?) _statusBadge() => switch (campaign.status) {
    PushCampaignStatus.draft => ('Draft', MuPillTone.neutral, null),
    PushCampaignStatus.scheduled => (
      'Scheduled',
      MuPillTone.cobalt,
      LucideIcons.clock,
    ),
    PushCampaignStatus.sending => (
      'Sending',
      MuPillTone.warning,
      LucideIcons.send,
    ),
    PushCampaignStatus.sent => ('Sent', MuPillTone.success, LucideIcons.check),
    PushCampaignStatus.cancelled => ('Cancelled', MuPillTone.neutral, null),
    PushCampaignStatus.failed => (
      'Failed',
      MuPillTone.danger,
      LucideIcons.alertTriangle,
    ),
  };

  Future<void> _confirmAndRun(
    BuildContext context,
    WidgetRef ref, {
    required bool send,
  }) async {
    final confirmed = await showMuSheet<bool>(
      context,
      builder: (sheetCtx) => MuSheetBody(
        eyebrow: send ? 'Send campaign' : 'Cancel campaign',
        title: send
            ? 'Send "${campaign.title}" now?'
            : 'Cancel "${campaign.title}"?',
        body: send
            ? 'This queues pushes to ~${campaign.targetCount} active phone(s).'
            : 'Pending sends for this campaign will stop.',
        actions: [
          MuButton(
            label: send ? 'Send now' : 'Cancel campaign',
            variant: send ? MuButtonVariant.cobalt : MuButtonVariant.danger,
            block: true,
            onPressed: () => Navigator.of(sheetCtx).pop(true),
          ),
          MuButton(
            label: 'Keep as is',
            variant: MuButtonVariant.ghost,
            block: true,
            onPressed: () => Navigator.of(sheetCtx).pop(false),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final notifier = ref.read(pushAdminActionsProvider.notifier);
    final ok = send
        ? await notifier.sendCampaign(campaign.id)
        : await notifier.cancelCampaign(campaign.id);
    if (!context.mounted) return;
    if (ok) {
      MuToast.show(
        context,
        message: send ? 'Sending started' : 'Campaign cancelled',
        type: MuToastType.success,
      );
    } else {
      final err = ref.read(pushAdminActionsProvider).error;
      if (err != null) {
        MuToast.show(
          context,
          message: ApiException.messageFor(err),
          type: MuToastType.error,
        );
      }
    }
  }

  /// When it was sent; when it goes out, while that is still ahead (a
  /// future time would otherwise read "Just now"); else how long ago it was
  /// scheduled or created. As the Team campaign list shows it.
  String _timeLabel(DateTime now) {
    final sent = campaign.sentAt?.toLocal();
    if (sent != null) return formatAgo(sent, now);
    final scheduled = campaign.scheduledAt?.toLocal();
    if (scheduled != null && scheduled.isAfter(now)) {
      return 'Scheduled ${formatDayHeading(scheduled, now)} · '
          '${formatTime(scheduled)}';
    }
    return formatAgo(scheduled ?? campaign.createdAt.toLocal(), now);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final c = mu.colors;
    final busy = ref.watch(pushAdminActionsProvider).isLoading;
    final (label, tone, icon) = _statusBadge();
    final when = _timeLabel(ref.watch(clockProvider)().toLocal());
    final canSend =
        campaign.status == PushCampaignStatus.draft ||
        campaign.status == PushCampaignStatus.scheduled;
    final canCancel = canSend || campaign.status == PushCampaignStatus.sending;

    return MuSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(campaign.title, style: mu.text.title3)),
              const SizedBox(width: MuSpacing.space2),
              MuPill(label, tone: tone, icon: icon),
            ],
          ),
          const SizedBox(height: MuSpacing.space1),
          Text(
            campaign.body,
            style: mu.text.body.copyWith(color: c.ink2, fontSize: 14),
          ),
          const SizedBox(height: MuSpacing.space3),
          Wrap(
            spacing: MuSpacing.space3,
            runSpacing: MuSpacing.space1,
            children: [
              Text(
                '${_audienceSummary()} · ~${campaign.targetCount} phones',
                style: mu.text.caption,
              ),
              Text(when, style: mu.text.caption),
              if (campaign.route != null)
                Text(campaign.route!, style: mu.text.code),
            ],
          ),
          if (campaign.sentCount > 0 ||
              campaign.skippedCount > 0 ||
              campaign.failedCount > 0) ...[
            const SizedBox(height: MuSpacing.space2),
            Text(
              '${campaign.sentCount} sent · ${campaign.skippedCount} skipped'
              '${campaign.failedCount > 0 ? ' · ${campaign.failedCount} failed' : ''}',
              style: mu.text.caption.copyWith(color: c.ink2),
            ),
          ],
          if (canSend || canCancel) ...[
            const SizedBox(height: MuSpacing.space3),
            Row(
              children: [
                if (canSend) ...[
                  MuButton(
                    label: 'Send now',
                    size: MuButtonSize.small,
                    onPressed: busy
                        ? null
                        : () => _confirmAndRun(context, ref, send: true),
                  ),
                  const SizedBox(width: MuSpacing.space2),
                ],
                if (canCancel)
                  MuButton(
                    label: 'Cancel',
                    variant: MuButtonVariant.outline,
                    size: MuButtonSize.small,
                    onPressed: busy
                        ? null
                        : () => _confirmAndRun(context, ref, send: false),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// ── Activity / Stats tab ──────────────────────────────────────────────────────

class _ActivityTab extends ConsumerWidget {
  const _ActivityTab({required this.days, required this.onDaysChanged});

  final int days;
  final ValueChanged<int> onDaysChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final c = mu.colors;
    final statsAsync = ref.watch(pushAdminStatsProvider(days));

    return MuRefresh(
      onRefresh: () => ref.refresh(pushAdminStatsProvider(days).future),
      child: statsAsync.when(
        skipError: true,
        loading: () => const Center(child: MuDotsLoader()),
        error: (err, _) => ErrorRetryView(
          error: err,
          onRetry: () => ref.invalidate(pushAdminStatsProvider(days)),
        ),
        data: (stats) {
          final lines = stats.groupedLines();
          return ListView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            padding: muListPadding,
            children: [
              Row(
                children: [
                  for (final d in const [7, 14, 30]) ...[
                    if (d != 7) const SizedBox(width: MuSpacing.space2),
                    MuFilterChip(
                      label: '${d}d',
                      selected: days == d,
                      onTap: () => onDaysChanged(d),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: MuSpacing.space4),
              MuStatGrid(
                tiles: [
                  MuStatTile(label: 'Reachable users', value: '${stats.users}'),
                  MuStatTile(label: 'Active phones', value: '${stats.devices}'),
                ],
              ),
              const MuSectionEyebrow('Delivery breakdown'),
              if (lines.isEmpty)
                const MuEmptyLine('No pushes recorded in this period yet.')
              else
                for (final line in lines) ...[
                  MuSurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(line.kind, style: mu.text.title3),
                            ),
                            MuPill(line.source, tone: MuPillTone.cobalt),
                          ],
                        ),
                        const SizedBox(height: MuSpacing.space2),
                        Text(
                          '${line.sent} sent · '
                          '${line.sent > 0 ? '${((100 * line.opened) / line.sent).round()}% opened' : '0% opened'}'
                          '${line.failed > 0 ? ' · ${line.failed} failed' : ''}',
                          style: mu.text.bodyStrong,
                        ),
                        if (line.skipped.isNotEmpty) ...[
                          const SizedBox(height: MuSpacing.space1),
                          Text(
                            [
                              for (final e in line.skipped.entries)
                                '${e.value} ${_skipLabels[e.key] ?? e.key}',
                            ].join(' · '),
                            style: mu.text.caption.copyWith(color: c.ink2),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: MuSpacing.space3),
                ],
            ],
          );
        },
      ),
    );
  }
}

// ── Settings tab ──────────────────────────────────────────────────────────────

class _SettingsTab extends ConsumerWidget {
  const _SettingsTab({required this.canEdit});

  final bool canEdit;

  Future<void> _patch(
    BuildContext context,
    WidgetRef ref,
    Map<String, Object?> patch,
  ) async {
    final ok = await ref
        .read(pushAdminActionsProvider.notifier)
        .updateConfig(patch);
    if (!context.mounted) return;
    if (ok) {
      MuToast.show(
        context,
        message: 'Settings updated',
        type: MuToastType.success,
      );
    } else {
      final err = ref.read(pushAdminActionsProvider).error;
      if (err != null) {
        MuToast.show(
          context,
          message: ApiException.messageFor(err),
          type: MuToastType.error,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final c = mu.colors;
    final configAsync = ref.watch(pushAdminConfigProvider);
    final busy = ref.watch(pushAdminActionsProvider).isLoading;

    return MuRefresh(
      onRefresh: () => ref.refresh(pushAdminConfigProvider.future),
      child: configAsync.when(
        skipError: true,
        loading: () => const Center(child: MuDotsLoader()),
        error: (err, _) => ErrorRetryView(
          error: err,
          onRetry: () => ref.invalidate(pushAdminConfigProvider),
        ),
        data: (cfg) {
          final sortedTypes = cfg.types.entries.toList()
            ..sort((a, b) => a.key.compareTo(b.key));
          return ListView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            padding: muListPadding,
            children: [
              if (!cfg.configured) ...[
                const MuNudge(
                  icon: LucideIcons.alertTriangle,
                  message:
                      'FIREBASE_CREDENTIALS is not set on the backend; pushes are paused.',
                ),
                const SizedBox(height: MuSpacing.space3),
              ],
              if (!canEdit) ...[
                const MuNudge(
                  icon: LucideIcons.lock,
                  message:
                      'Only Admins can edit platform push settings. You can still send campaigns and tests.',
                ),
                const SizedBox(height: MuSpacing.space3),
              ],
              MuSurfaceCard(
                child: MuSwitchTile(
                  label: 'Pause all pushes',
                  subtitle:
                      'Stops every push at once while keeping in-app notifications.',
                  value: cfg.global.killSwitch,
                  onChanged: !canEdit || busy
                      ? null
                      : (on) => _patch(context, ref, {
                          'global': {'kill_switch': on},
                        }),
                ),
              ),
              const MuSectionEyebrow('Limits'),
              MuSurfaceCard(
                child: Column(
                  children: [
                    _LimitRow(
                      label: 'Pushes per person / day',
                      value: '${cfg.global.dailyCap}',
                    ),
                    _LimitRow(
                      label: 'Reminders per person / day',
                      value: '${cfg.global.engagementDailyCap}',
                    ),
                    _LimitRow(
                      label: 'Sending speed / minute',
                      value: '${cfg.global.maxPerMinute}',
                    ),
                    _LimitRow(
                      label: 'Default quiet hours',
                      value:
                          '${cfg.global.defaultQuietStart}:00 – ${cfg.global.defaultQuietEnd}:00',
                    ),
                    _LimitRow(
                      label: 'Reminder window',
                      value:
                          '${cfg.global.nudgeWindowStart}:00 – ${cfg.global.nudgeWindowEnd}:00',
                      last: true,
                    ),
                  ],
                ),
              ),
              const MuSectionEyebrow('Reminders'),
              for (final rule in cfg.rules) ...[
                MuSurfaceCard(
                  child: MuSwitchTile(
                    label: _ruleMeta[rule.key]?.name ?? rule.key,
                    subtitle: _ruleMeta[rule.key]?.about,
                    value: rule.enabled,
                    onChanged: !canEdit || busy
                        ? null
                        : (on) => _patch(context, ref, {
                            'rules': {
                              rule.key: {'enabled': on},
                            },
                          }),
                  ),
                ),
                const SizedBox(height: MuSpacing.space2),
              ],
              const MuSectionEyebrow('Activity pushes'),
              MuSurfaceCard(
                child: Column(
                  children: [
                    for (var i = 0; i < sortedTypes.length; i++) ...[
                      if (i > 0) Divider(height: 1, color: c.line),
                      MuSwitchTile(
                        label: sortedTypes[i].key,
                        value: sortedTypes[i].value,
                        onChanged: !canEdit || busy
                            ? null
                            : (on) => _patch(context, ref, {
                                'types': {sortedTypes[i].key: on},
                              }),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: MuSpacing.space2),
              Text(
                'Access to this screen is managed by Admins in the dashboard under Notifications → Access.',
                style: mu.text.caption.copyWith(color: c.ink3),
              ),
            ],
          );
        },
      ),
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
      child: Row(
        children: [
          Expanded(child: Text(label, style: mu.text.body)),
          Text(value, style: mu.text.bodyStrong),
        ],
      ),
    );
  }
}
