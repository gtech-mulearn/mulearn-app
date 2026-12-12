import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/admin/approvals_count.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';

/// One row of the Admin home: a tool, and where it opens.
typedef AdminRow = ({
  AdminTool tool,
  IconData icon,
  String label,
  String body,
  String route,
});

/// The Admin home's sections in order (docs/admin-workspace.md): a heading
/// and its rows. Approvals has no heading; it sits on top with its count.
const List<(String?, List<AdminRow>)> adminSections = [
  (
    null,
    [
      (
        tool: AdminTool.approvals,
        icon: LucideIcons.inbox,
        label: 'Approvals',
        body: 'Roles, mentors, tasks, organisations and IG requests',
        route: RoutePaths.adminApprovals,
      ),
    ],
  ),
  (
    'Directory',
    [
      (
        tool: AdminTool.members,
        icon: LucideIcons.users,
        label: 'Members',
        body: 'Find a member, change their roles',
        route: RoutePaths.adminMembers,
      ),
      (
        tool: AdminTool.organisations,
        icon: LucideIcons.building2,
        label: 'Organisations',
        body: 'Colleges, companies and communities',
        route: RoutePaths.adminOrganisations,
      ),
    ],
  ),
  (
    'Learning',
    [
      (
        tool: AdminTool.interestGroups,
        icon: LucideIcons.layers,
        label: 'Interest groups',
        body: 'Edit, activate or deactivate',
        route: RoutePaths.adminInterestGroups,
      ),
      (
        tool: AdminTool.tasks,
        icon: LucideIcons.listChecks,
        label: 'Tasks',
        body: 'Edit, activate or deactivate',
        route: RoutePaths.adminTasks,
      ),
    ],
  ),
  (
    'Rewards',
    [
      (
        tool: AdminTool.karmaVouchers,
        icon: LucideIcons.ticket,
        label: 'Karma vouchers',
        body: 'Give karma by hand',
        route: RoutePaths.adminKarmaVouchers,
      ),
      (
        tool: AdminTool.achievements,
        icon: LucideIcons.award,
        label: 'Achievements',
        body: 'Award or revoke badges',
        route: RoutePaths.adminAchievements,
      ),
    ],
  ),
  (
    'Outreach',
    [
      (
        tool: AdminTool.announcements,
        icon: LucideIcons.megaphone,
        label: 'Announcements',
        body: 'In-app announcements',
        route: RoutePaths.adminAnnouncements,
      ),
      (
        tool: AdminTool.pushCampaigns,
        icon: LucideIcons.bellRing,
        label: 'Push campaigns',
        body: 'Send and schedule pushes',
        route: RoutePaths.adminPushCampaigns,
      ),
      (
        tool: AdminTool.shortLinks,
        icon: LucideIcons.link,
        label: 'Short links',
        body: 'mulearn.org/r links and their clicks',
        route: RoutePaths.adminShortLinks,
      ),
      (
        tool: AdminTool.sentHistory,
        icon: LucideIcons.history,
        label: 'Sent history',
        body: 'Who sent which announcement or push',
        route: RoutePaths.adminSentHistory,
      ),
    ],
  ),
  (
    'System',
    [
      (
        tool: AdminTool.pushSettings,
        icon: LucideIcons.slidersHorizontal,
        label: 'Push settings',
        body: 'Limits, quiet hours and pausing pushes',
        route: RoutePaths.adminPushSettings,
      ),
      (
        tool: AdminTool.errorLog,
        icon: LucideIcons.bug,
        label: 'Error log',
        body: 'Recent backend errors',
        route: RoutePaths.adminErrorLog,
      ),
    ],
  ),
];

/// The Admin workspace: one list of every admin tool the user can use,
/// grouped under headings; each row opens its tool. A heading with no
/// usable rows is left out. Which tools a user gets is decided in
/// `workspace_access.dart`; the backend still decides every request.
class AdminWorkspaceScreen extends ConsumerWidget {
  const AdminWorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tools = ref.watch(workspaceAccessProvider).value?.adminTools ?? {};
    final sections = [
      for (final (heading, rows) in adminSections)
        if (rows.where((r) => tools.contains(r.tool)).toList()
            case final visible when visible.isNotEmpty)
          (heading, visible),
    ];

    return MuWorkspacePage(
      title: 'Admin',
      body: sections.isEmpty
          ? const SingleChildScrollView(
              padding: muListPadding,
              child: MuStateDisplay(
                variant: MuStateVariant.noResults,
                title: 'No admin tools yet',
                description: 'Admin tools granted to your account show here.',
              ),
            )
          : MuRefresh(
              // Only the Approvals count is live; the rows follow the
              // account's roles.
              onRefresh: () => Future.wait([
                if (tools.contains(AdminTool.approvals))
                  ref.refresh(approvalsWaitingProvider.future),
              ]),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: muListPadding,
                children: [
                  for (final (i, (heading, rows)) in sections.indexed) ...[
                    if (heading != null)
                      MuSectionEyebrow(
                        heading,
                        top: i == 0 ? MuSpacing.space4 : MuSpacing.space8,
                      )
                    else
                      const SizedBox(height: MuSpacing.space4),
                    MuFeedGroup(
                      children: [
                        for (final (j, row) in rows.indexed)
                          _AdminToolRow(row: row, divider: j < rows.length - 1),
                      ],
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}

class _AdminToolRow extends ConsumerWidget {
  const _AdminToolRow({required this.row, required this.divider});

  final AdminRow row;
  final bool divider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Only the Approvals row carries a count: null while loading, after a
    // failure, or when unknown, and then nothing is shown.
    final count = row.tool == AdminTool.approvals
        ? ref.watch(approvalsWaitingProvider).value
        : null;
    final waiting = (count ?? 0) > 0;
    return MuFeedRow(
      leading: MuFeedIcon(
        row.icon,
        tone: waiting ? MuFeedTone.pending : MuFeedTone.neutral,
      ),
      subject: row.label,
      time: row.body,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (count != null && waiting)
            MuPill(
              '$count waiting',
              tone: MuPillTone.warning,
              icon: LucideIcons.bell,
            )
          else if (count != null)
            Text('None waiting', style: context.mu.text.caption),
          const SizedBox(width: MuSpacing.space1),
          Icon(
            LucideIcons.chevronRight,
            size: MuSizes.iconSm + 2,
            color: context.mu.colors.ink3,
          ),
        ],
      ),
      trailingLabel: count == null
          ? null
          : waiting
          ? '$count waiting'
          : 'None waiting',
      divider: divider,
      onTap: () => context.push(row.route),
    );
  }
}
