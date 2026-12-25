import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/team/domain/entities/push_campaign.dart';
import 'package:mulearn_app/features/team/presentation/campaign_labels.dart';
import 'package:mulearn_app/features/team/presentation/providers/campaigns_controller.dart';
import 'package:mulearn_app/features/team/presentation/widgets/campaign_status_pill.dart';
import 'package:mulearn_app/features/team/presentation/widgets/delivery_stats_view.dart';

enum _View { campaigns, delivery }

/// Push campaigns: every campaign, newest first, with a way to start a new
/// one (a row opens the campaign), and Delivery, the reach and delivery
/// stats of every push. Numbers update on pull-to-refresh; nothing polls.
class CampaignsScreen extends StatefulWidget {
  const CampaignsScreen({super.key});

  @override
  State<CampaignsScreen> createState() => _CampaignsScreenState();
}

class _CampaignsScreenState extends State<CampaignsScreen> {
  _View _view = _View.campaigns;

  /// One of [kPushStatsPeriods]; kept while switching views.
  int _days = 14;

  @override
  Widget build(BuildContext context) => MuWorkspacePage(
    title: 'Push campaigns',
    action: MuIconButton(
      icon: LucideIcons.plus,
      tooltip: 'New push',
      onPressed: () => unawaited(context.push(RoutePaths.adminPushCampaignNew)),
    ),
    body: Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            MuSpacing.space5,
            MuSpacing.space2,
            MuSpacing.space5,
            MuSpacing.space1,
          ),
          child: MuSegmented<_View>(
            values: _View.values,
            selected: _view,
            label: (v) => switch (v) {
              _View.campaigns => 'Campaigns',
              _View.delivery => 'Delivery',
            },
            onChanged: (v) => setState(() => _view = v),
          ),
        ),
        Expanded(
          child: switch (_view) {
            _View.campaigns => const _CampaignList(),
            _View.delivery => DeliveryStatsView(
              days: _days,
              onDaysChanged: (d) => setState(() => _days = d),
            ),
          },
        ),
      ],
    ),
  );
}

class _CampaignList extends ConsumerWidget {
  const _CampaignList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(campaignsControllerProvider);
    final controller = ref.read(campaignsControllerProvider.notifier);
    final now = ref.watch(clockProvider)().toLocal();
    return async.when(
      skipError: true,
      loading: () =>
          const Center(child: MuDotsLoader(label: 'Loading push campaigns…')),
      error: (error, _) => ErrorRetryView(
        error: error,
        onRetry: () => ref.invalidate(campaignsControllerProvider),
      ),
      data: (campaigns) => MuPagedListView<PushCampaign>(
        state: PagedState(items: campaigns, hasMore: false),
        grouped: true,
        onLoadMore: () async {},
        onRefresh: controller.refresh,
        empty: const MuStateDisplay(
          variant: MuStateVariant.noResults,
          title: 'No push campaigns',
          description: "Pushes you send to learners' phones will show up here.",
        ),
        itemBuilder: (context, c, i) => MuFeedRow(
          leading: const MuFeedIcon(LucideIcons.bell, tone: MuFeedTone.event),
          subject: c.title,
          body:
              '${campaignAudienceLabel(c)} · '
              '~${countOf(c.targetCount, 'person', 'people')} · '
              "${c.createdBy ?? '—'}",
          time: campaignRowTime(c, now),
          trailing: CampaignStatusPill(c.status),
          divider: i < campaigns.length - 1,
          onTap: () =>
              unawaited(context.push(RoutePaths.adminPushCampaignPath(c.id))),
        ),
      ),
    );
  }
}
