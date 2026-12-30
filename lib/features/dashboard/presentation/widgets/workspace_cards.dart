import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/admin/approvals_count.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/features/dashboard/presentation/providers/workspace_cards_providers.dart';

/// Home's doors into the role workspaces (spec §8.2 item 5: inside Home,
/// not new tabs; artifact Home: workspace doors close the page). One door
/// per open workspace, decided per role; nothing when none is open.
class WorkspaceCards extends ConsumerWidget {
  const WorkspaceCards({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(workspaceAccessProvider).value;
    if (access == null) return const SizedBox.shrink();
    final mentor = access.mentor == WorkspaceState.open;
    final campus = access.campus == WorkspaceState.open;
    final zone = access.zonal == WorkspaceState.open;
    final district = access.district == WorkspaceState.open;
    final intern = access.intern == WorkspaceState.open;
    final admin = access.admin == WorkspaceState.open;
    final cards = [
      if (mentor) const _MentorCard(),
      if (campus) const _CampusCard(),
      if (intern) const _InternCard(),
      if (admin)
        _AdminCard(approvals: access.adminTools.contains(AdminTool.approvals)),
      if (zone)
        MuDoorCard(
          icon: LucideIcons.map,
          tone: IgCategory.manager,
          title: 'Zone',
          subtitle: 'Your zone: students, colleges and rank',
          onTap: () => context.push(RoutePaths.zone),
        ),
      if (district)
        MuDoorCard(
          icon: LucideIcons.mapPin,
          tone: IgCategory.manager,
          title: 'District',
          subtitle: 'Your district: students, colleges and rank',
          onTap: () => context.push(RoutePaths.district),
        ),
    ];
    if (cards.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: MuSpacing.space10),
        const MuSectionTitle('Your workspaces'),
        for (var i = 0; i < cards.length; i++) ...[
          if (i > 0) const SizedBox(height: MuSpacing.space3),
          cards[i],
        ],
      ],
    );
  }
}

/// The Admin workspace door. With Approvals it says how many requests wait
/// (the same count as the Admin home's Approvals row); otherwise, or while
/// that count is unknown, what the workspace holds.
class _AdminCard extends ConsumerWidget {
  const _AdminCard({required this.approvals});

  /// Whether the user can use Approvals, so the count is theirs to see.
  final bool approvals;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = approvals ? ref.watch(approvalsWaitingProvider).value : null;
    final subtitle = switch (count) {
      null => 'Admin tools for your role',
      0 => 'Nothing waiting for approval',
      final n => '${formatCount(n)} waiting for approval',
    };
    return MuDoorCard(
      icon: LucideIcons.shield,
      tone: IgCategory.manager,
      title: 'Admin workspace',
      subtitle: subtitle,
      onTap: () => context.push(RoutePaths.admin),
    );
  }
}

class _MentorCard extends ConsumerWidget {
  const _MentorCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(mentorUpcomingCountProvider).value;
    final subtitle = switch (count) {
      null => 'Sessions, requests and availability',
      1 => '1 upcoming session',
      final n => '$n upcoming sessions',
    };
    return MuDoorCard(
      icon: LucideIcons.graduationCap,
      tone: IgCategory.creative,
      title: 'Mentor workspace',
      subtitle: subtitle,
      onTap: () => context.push(RoutePaths.mentor),
    );
  }
}

class _InternCard extends ConsumerWidget {
  const _InternCard();

  /// The workspace may have shown a newer line than Home's.
  Future<void> _open(BuildContext context, WidgetRef ref) async {
    await context.push<void>(RoutePaths.intern);
    if (context.mounted) ref.invalidate(internHeadlineProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final h = ref.watch(internHeadlineProvider).value;
    final subtitle = h == null
        ? 'Tasks, timesheets and leave'
        // The card cuts what doesn't fit: better a long name than the karma.
        : [
            '${formatCount(h.karma)} karma',
            if (h.team.isNotEmpty) h.team,
          ].join(' · ');
    return MuDoorCard(
      icon: LucideIcons.briefcase,
      tone: IgCategory.maker,
      title: 'Intern workspace',
      subtitle: subtitle,
      onTap: () => unawaited(_open(context, ref)),
    );
  }
}

class _CampusCard extends ConsumerWidget {
  const _CampusCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final h = ref.watch(campusHeadlineProvider).value;
    final subtitle = h == null
        ? 'Students, circles and approvals'
        : [
            if (h.code.isNotEmpty) h.code else h.college,
            if (h.statLabel != null && h.statValue != null)
              '${h.statLabel} ${h.statValue}',
          ].join(' · ');
    return MuDoorCard(
      icon: LucideIcons.school,
      title: 'Campus workspace',
      subtitle: subtitle,
      onTap: () => context.push(RoutePaths.campus),
    );
  }
}
