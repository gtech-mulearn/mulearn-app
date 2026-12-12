import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/admin/approvals_count.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';

/// One tool of the Admin home, and where it opens.
typedef AdminRow = ({
  AdminTool tool,
  IconData icon,
  String label,
  String body,
  String route,
});

/// One heading of the Admin home and its tools. Each heading has its own
/// icon-well colour, so the page reads by colour before words, as the
/// design system asks of every board.
typedef AdminSection = ({String heading, IgCategory tone, List<AdminRow> rows});

/// Approvals: the Admin home's one slab, above the headings, because it is
/// the only tool with work waiting (docs/admin-workspace.md).
const AdminRow adminApprovals = (
  tool: AdminTool.approvals,
  icon: LucideIcons.inbox,
  label: 'Approvals',
  body: 'Roles, mentors, tasks, organisations and IG requests',
  route: RoutePaths.adminApprovals,
);

/// The Admin home's headings in order (docs/admin-workspace.md).
const List<AdminSection> adminSections = [
  (
    heading: 'Directory',
    tone: IgCategory.coder,
    rows: [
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
    heading: 'Learning',
    tone: IgCategory.maker,
    rows: [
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
    heading: 'Rewards',
    tone: IgCategory.manager,
    rows: [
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
    heading: 'Outreach',
    tone: IgCategory.creative,
    rows: [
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
    heading: 'System',
    tone: IgCategory.others,
    rows: [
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

/// The Admin workspace, built like Home: Approvals as the screen's one
/// slab, then a section title per heading with a door per tool the user can
/// use. A heading with no usable tools is left out. Which tools a user gets
/// is decided in `workspace_access.dart`; the backend still decides every
/// request.
class AdminWorkspaceScreen extends ConsumerWidget {
  const AdminWorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tools = ref.watch(workspaceAccessProvider).value?.adminTools ?? {};
    final approvals = tools.contains(adminApprovals.tool);
    final sections = <AdminSection>[
      for (final section in adminSections)
        if (section.rows.where((r) => tools.contains(r.tool)).toList()
            case final visible when visible.isNotEmpty)
          (heading: section.heading, tone: section.tone, rows: visible),
    ];

    return MuWorkspacePage(
      title: 'Admin',
      body: !approvals && sections.isEmpty
          ? const SingleChildScrollView(
              padding: muListPadding,
              child: MuStateDisplay(
                variant: MuStateVariant.noResults,
                title: 'No admin tools yet',
                description: 'Admin tools granted to your account show here.',
              ),
            )
          : MuRefresh(
              // Only the Approvals count is live; the tools follow the
              // account's roles.
              onRefresh: () => Future.wait([
                if (approvals) ref.refresh(approvalsWaitingProvider.future),
              ]),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: muListPadding,
                children: [
                  if (approvals) const _ApprovalsSlab(),
                  for (final (i, section) in sections.indexed) ...[
                    if (approvals || i > 0)
                      const SizedBox(height: MuSpacing.space10),
                    MuSectionTitle(section.heading),
                    const SizedBox(height: MuSpacing.space3),
                    for (final (j, row) in section.rows.indexed) ...[
                      if (j > 0) const SizedBox(height: MuSpacing.space3),
                      MuDoorCard(
                        icon: row.icon,
                        tone: section.tone,
                        title: row.label,
                        subtitle: row.body,
                        onTap: () => context.push(row.route),
                      ),
                    ],
                  ],
                ],
              ),
            ),
    );
  }
}

/// Approvals as the screen's one slab: how many requests wait (nothing
/// while that is unknown), what they are, and the way in.
class _ApprovalsSlab extends ConsumerWidget {
  const _ApprovalsSlab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Null while loading, after a failure, or when unknown.
    final count = ref.watch(approvalsWaitingProvider).value;
    final waiting = switch (count) {
      null => null,
      0 => 'None waiting',
      final n => '${formatCount(n)} waiting',
    };
    void open() => context.push(adminApprovals.route);
    return Semantics(
      container: true,
      button: true,
      label: waiting == null
          ? adminApprovals.label
          : '${adminApprovals.label}, $waiting',
      excludeSemantics: true,
      onTap: open,
      child: MuPressable(
        onTap: open,
        pressedScale: 0.98,
        child: MuSlab(
          title: adminApprovals.label,
          badge: waiting == null
              ? null
              : MuPill(
                  waiting,
                  tone: MuPillTone.paper,
                  icon: adminApprovals.icon,
                ),
          body: adminApprovals.body,
          seed: 'admin-approvals',
          footer: MuButton(
            label: (count ?? 0) > 0 ? 'Review requests' : 'Open approvals',
            variant: MuButtonVariant.ink,
            size: MuButtonSize.small,
            knob: true,
            onPressed: open,
          ),
        ),
      ),
    );
  }
}
