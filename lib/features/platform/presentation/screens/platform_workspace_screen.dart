import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';

/// Platform workspace: groups platform-wide services the signed-in user can
/// access (either as a verified Admin or via explicit capability grants),
/// including the team workspace.
class PlatformWorkspaceScreen extends ConsumerWidget {
  const PlatformWorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(workspaceAccessProvider).value;
    final mu = context.mu;
    final c = mu.colors;

    final items = [
      if (access?.pushAdmin == WorkspaceState.open)
        (
          icon: LucideIcons.bellRing,
          label: 'Notifications',
          onTap: () => context.push(RoutePaths.platformNotifications),
        ),
      // Announcements, push campaigns and the activity log live in the team
      // workspace; this row is the way in from Home and Profile.
      if (access?.team == WorkspaceState.open)
        (
          icon: LucideIcons.megaphone,
          label: 'Team: announcements, campaigns and activity',
          onTap: () => context.push(RoutePaths.team),
        ),
    ];

    return MuWorkspacePage(
      title: 'Platform',
      body: items.isEmpty
          ? const SingleChildScrollView(
              padding: muListPadding,
              child: MuStateDisplay(
                variant: MuStateVariant.noResults,
                title: 'No services assigned',
                description:
                    'Platform tools granted to your account will appear here.',
              ),
            )
          : ListView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              padding: muListPadding,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    MuSpacing.space1,
                    MuSpacing.space4,
                    MuSpacing.space1,
                    MuSpacing.space2,
                  ),
                  child: Semantics(
                    header: true,
                    child: Text(
                      'SERVICES',
                      style: mu.text.eyebrow.copyWith(color: c.ink3),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: MuSpacing.space4,
                  ),
                  decoration: BoxDecoration(
                    color: c.surface,
                    borderRadius: BorderRadius.circular(MuRadii.card),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      for (var i = 0; i < items.length; i++)
                        _PlatformRow(
                          icon: items[i].icon,
                          label: items[i].label,
                          onTap: items[i].onTap,
                          last: i == items.length - 1,
                        ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _PlatformRow extends StatelessWidget {
  const _PlatformRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.last = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      // The InkWell's tap is excluded above, so screen readers need it here.
      onTap: onTap,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          decoration: BoxDecoration(
            border: last ? null : Border(bottom: BorderSide(color: c.line)),
          ),
          child: Row(
            children: [
              Icon(icon, size: MuSizes.iconMd, color: c.ink2),
              const SizedBox(width: MuSpacing.space3),
              Expanded(
                child: Text(
                  label,
                  style: mu.text.bodyStrong.copyWith(color: c.ink),
                ),
              ),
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
