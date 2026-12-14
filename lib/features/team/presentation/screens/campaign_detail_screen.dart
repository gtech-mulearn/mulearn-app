import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/push_admin/presentation/providers/push_admin_providers.dart';
import 'package:mulearn_app/features/team/domain/entities/push_campaign.dart';
import 'package:mulearn_app/features/team/presentation/campaign_labels.dart';
import 'package:mulearn_app/features/team/presentation/campaign_links.dart';
import 'package:mulearn_app/features/team/presentation/providers/campaigns_controller.dart';
import 'package:mulearn_app/features/team/presentation/quiet_hours.dart';
import 'package:mulearn_app/features/team/presentation/widgets/campaign_status_pill.dart';
import 'package:mulearn_app/features/team/presentation/widgets/fact_row.dart';

/// One push campaign in full, with Send now and Cancel where they apply. It
/// reads the campaign from the loaded list, which updates on pull-to-refresh
/// and after the user's own send or cancel. The list holds only the newest
/// 100 campaigns, so one that isn't there (an older one, opened from Sent
/// history) is fetched by id; only one the backend doesn't have reads as
/// not found.
class CampaignDetailScreen extends ConsumerStatefulWidget {
  const CampaignDetailScreen({required this.campaignId, super.key});

  final String campaignId;

  @override
  ConsumerState<CampaignDetailScreen> createState() =>
      _CampaignDetailScreenState();
}

class _CampaignDetailScreenState extends ConsumerState<CampaignDetailScreen> {
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    // The list may have loaded a while ago (or been changed by someone
    // else): refresh once on open, so Send now and Cancel reflect the
    // campaign as it is now. A first load needs no extra request.
    if (ref.read(campaignsControllerProvider).hasValue) {
      unawaited(
        ref
            .read(campaignsControllerProvider.notifier)
            .refresh()
            .catchError((Object _) {}),
      );
    }
  }

  Future<void> _run(PushCampaign c, CampaignAction action, String done) async {
    setState(() => _busy = true);
    try {
      await ref.read(campaignsControllerProvider.notifier).act(c.id, action);
      if (mounted) {
        MuToast.show(context, message: done, type: MuToastType.success);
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
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _send(PushCampaign c) async {
    final replaces = c.status == CampaignStatus.scheduled
        ? ' It replaces the schedule.'
        : '';
    final global = ref.read(pushSettingsControllerProvider).value?.global;
    // Paused, nobody gets it, so quiet hours don't come into it.
    final caveat = global == null
        ? ''
        : global.killSwitch
        ? ' All pushes are paused, so it reaches no one and is not sent '
              'again later.'
        : c.respectQuietHours &&
              inDefaultQuietHours(ref.read(clockProvider)(), global)
        ? " It's the default quiet hours now "
              '(${defaultQuietHoursLabel(global)}): people on them are '
              'skipped.'
        : '';
    final confirmed = await showMuConfirm(
      context,
      title: 'Send now?',
      body:
          'This goes to about '
          '${countOf(c.targetCount, 'person', 'people')}.$replaces$caveat',
      confirmLabel: 'Send',
    );
    if (!confirmed || !mounted) return;
    await _run(c, CampaignAction.send, 'Sending started');
  }

  Future<void> _cancel(PushCampaign c) async {
    final confirmed = await showMuConfirm(
      context,
      destructive: true,
      title: 'Cancel this campaign?',
      body: c.status == CampaignStatus.sending
          ? 'People who already got it keep it. The rest will not.'
          : 'It will not be sent.',
      confirmLabel: 'Yes, cancel it',
      cancelLabel: 'Keep it',
    );
    if (!confirmed || !mounted) return;
    await _run(c, CampaignAction.cancel, 'Campaign cancelled');
  }

  static const _title = 'Push campaign';

  Widget _loading() => const MuWorkspacePage(
    title: _title,
    body: Center(child: MuDotsLoader(label: 'Loading the campaign…')),
  );

  Widget _failed(Object error, VoidCallback onRetry) => MuWorkspacePage(
    title: _title,
    body: ErrorRetryView(error: error, onRetry: onRetry),
  );

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(campaignsControllerProvider);
    // Loaded for the paused notice and Send now's confirm (paused, the
    // default quiet hours).
    ref.watch(pushSettingsControllerProvider);
    return async.when(
      skipError: true,
      loading: _loading,
      error: (error, _) =>
          _failed(error, () => ref.invalidate(campaignsControllerProvider)),
      data: (campaigns) {
        final listed = campaigns
            .where((c) => c.id == widget.campaignId)
            .firstOrNull;
        if (listed != null) {
          return _page(
            listed,
            onRefresh: ref.read(campaignsControllerProvider.notifier).refresh,
          );
        }
        // Older than the newest 100 the list holds: fetch it on its own.
        final byId = campaignByIdProvider(widget.campaignId);
        return ref
            .watch(byId)
            .when(
              skipError: true,
              loading: _loading,
              error: (error, _) => _failed(error, () => ref.invalidate(byId)),
              data: (campaign) => campaign == null
                  ? const MuWorkspacePage(
                      title: _title,
                      body: Center(
                        child: SingleChildScrollView(
                          child: MuStateDisplay(
                            variant: MuStateVariant.notFound,
                            title: 'Campaign not found',
                            description: 'It may have been removed.',
                          ),
                        ),
                      ),
                    )
                  : _page(campaign, onRefresh: () => ref.refresh(byId.future)),
            );
      },
    );
  }

  Widget _page(PushCampaign c, {required Future<void> Function() onRefresh}) {
    final now = ref.watch(clockProvider)().toLocal();
    final canSend =
        c.status == CampaignStatus.draft ||
        c.status == CampaignStatus.scheduled;
    final canCancel = canSend || c.status == CampaignStatus.sending;
    return MuWorkspacePage(
      title: _title,
      body: MuRefresh(
        onRefresh: onRefresh,
        child: _Body(
          campaign: c,
          now: now,
          paused:
              ref
                  .watch(pushSettingsControllerProvider)
                  .value
                  ?.global
                  .killSwitch ??
              false,
        ),
      ),
      bottom: canCancel
          ? Row(
              children: [
                Expanded(
                  child: MuButton(
                    label: 'Cancel campaign',
                    variant: MuButtonVariant.danger,
                    onPressed: _busy ? null : () => unawaited(_cancel(c)),
                  ),
                ),
                if (canSend) ...[
                  const SizedBox(width: MuSpacing.space3),
                  Expanded(
                    child: MuButton(
                      label: 'Send now',
                      loading: _busy,
                      onPressed: _busy ? null : () => unawaited(_send(c)),
                    ),
                  ),
                ],
              ],
            )
          : null,
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({
    required this.campaign,
    required this.now,
    required this.paused,
  });

  final PushCampaign campaign;
  final DateTime now;

  /// Every push is paused: one that goes out now reaches no one.
  final bool paused;

  String _audience() {
    final c = campaign;
    return switch (c.audienceType) {
      AudienceType.roles => rolesLabel(c.audienceIds),
      _ => campaignAudienceLabel(c),
    };
  }

  String _when() {
    final c = campaign;
    final sent = c.sentAt;
    final scheduled = c.scheduledAt;
    if (sent != null) return 'Sent ${formatAgo(sent.toLocal(), now)}';
    if (scheduled != null) {
      final local = scheduled.toLocal();
      return local.isAfter(now)
          ? campaignScheduledLabel(local, now)
          : formatDayTime(local);
    }
    return 'Not scheduled';
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final k = campaign;
    final stillToGo =
        k.status == CampaignStatus.draft ||
        k.status == CampaignStatus.scheduled ||
        k.status == CampaignStatus.sending;
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: muListPadding,
      children: [
        if (paused && stillToGo) ...[
          const MuNudge(
            icon: LucideIcons.pauseCircle,
            message: kPushesPausedNotice,
          ),
          const SizedBox(height: MuSpacing.space4),
        ],
        Semantics(header: true, child: Text(k.title, style: mu.text.title2)),
        const SizedBox(height: MuSpacing.space2),
        Align(
          alignment: Alignment.centerLeft,
          child: CampaignStatusPill(k.status),
        ),
        const SizedBox(height: MuSpacing.space3),
        Text(k.body, style: mu.text.body.copyWith(color: c.ink2)),
        const SizedBox(height: MuSpacing.space6),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: MuSpacing.space4,
            vertical: MuSpacing.space2,
          ),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(MuRadii.card),
          ),
          child: Column(
            children: [
              FactRow('Audience', _audience()),
              FactRow('Opens', campaignLinkLabel(k.route)),
              FactRow('When', _when()),
              FactRow(
                'Quiet hours',
                k.respectQuietHours ? 'Respected' : 'Ignored',
              ),
              FactRow('People', formatCount(k.targetCount)),
              FactRow('Sent to', formatCount(k.sentCount)),
              FactRow('Skipped', formatCount(k.skippedCount)),
              FactRow('Failed', formatCount(k.failedCount)),
              FactRow('Created by', k.createdBy ?? '—', last: true),
            ],
          ),
        ),
        if (k.status == CampaignStatus.sending) ...[
          const SizedBox(height: MuSpacing.space4),
          Text(
            'Sending now. Pull down for the latest numbers.',
            style: mu.text.body.copyWith(color: c.ink2),
          ),
        ],
      ],
    );
  }
}
