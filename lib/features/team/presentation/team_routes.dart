import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/admin_route.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/features/team/domain/entities/activity_entry.dart';
import 'package:mulearn_app/features/team/presentation/screens/activity_log_screen.dart';
import 'package:mulearn_app/features/team/presentation/screens/announcement_detail_screen.dart';
import 'package:mulearn_app/features/team/presentation/screens/announcement_form_screen.dart';
import 'package:mulearn_app/features/team/presentation/screens/announcements_screen.dart';
import 'package:mulearn_app/features/team/presentation/screens/campaign_detail_screen.dart';
import 'package:mulearn_app/features/team/presentation/screens/campaign_form_screen.dart';
import 'package:mulearn_app/features/team/presentation/screens/campaigns_screen.dart';

/// The Admin workspace's Outreach tools served by this feature:
/// Announcements, Push campaigns and Sent history. A fixed path (`/new`)
/// comes before the `:id` path it would otherwise match.
List<RouteBase> teamRoutes() => [
  adminToolRoute(
    path: RoutePaths.adminAnnouncements,
    tool: AdminTool.announcements,
    build: (_) => const AnnouncementsScreen(),
  ),
  adminToolRoute(
    path: RoutePaths.adminAnnouncementNew,
    tool: AdminTool.announcements,
    build: (_) => const AnnouncementFormScreen(),
  ),
  adminToolRoute(
    path: RoutePaths.adminAnnouncement,
    tool: AdminTool.announcements,
    build: (state) =>
        AnnouncementDetailScreen(announcementId: state.pathParameters['id']!),
  ),
  adminToolRoute(
    path: RoutePaths.adminAnnouncementEdit,
    tool: AdminTool.announcements,
    build: (state) =>
        AnnouncementFormScreen(announcementId: state.pathParameters['id']),
  ),
  adminToolRoute(
    path: RoutePaths.adminPushCampaigns,
    tool: AdminTool.pushCampaigns,
    build: (_) => const CampaignsScreen(),
  ),
  adminToolRoute(
    path: RoutePaths.adminPushCampaignNew,
    tool: AdminTool.pushCampaigns,
    build: (_) => const CampaignFormScreen(),
  ),
  adminToolRoute(
    path: RoutePaths.adminPushCampaign,
    tool: AdminTool.pushCampaigns,
    build: campaignDetailPage,
  ),
  adminToolRoute(
    path: RoutePaths.adminSentHistory,
    tool: AdminTool.sentHistory,
    build: (_) => const ActivityLogScreen(),
  ),
];

/// A push campaign's page. Opened from Sent history, [GoRouterState.extra]
/// is the row it came from, shown if the campaign is too old to be listed.
Widget campaignDetailPage(GoRouterState state) => CampaignDetailScreen(
  campaignId: state.pathParameters['id']!,
  logged: switch (state.extra) {
    final ActivityEntry e => e,
    _ => null,
  },
);
