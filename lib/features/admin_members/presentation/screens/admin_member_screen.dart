import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/my_profile_payload.dart';
import 'package:mulearn_app/core/session/session_providers.dart';
import 'package:mulearn_app/core/utils/level_label.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/features/admin_members/domain/entities/admin_member.dart';
import 'package:mulearn_app/features/admin_members/domain/member_sort.dart';
import 'package:mulearn_app/features/admin_members/presentation/providers/admin_members_providers.dart';
import 'package:mulearn_app/features/admin_members/presentation/widgets/add_role_sheet.dart';

/// One member for an Admin: who they are, their karma and level, their
/// roles (verified or waiting for approval), their organisations and
/// interest groups, and their public profile one tap away. An Admin adds or
/// removes roles one at a time, but never their own.
///
/// The row tapped in the list arrives as [row] (route `extra`) and shows at
/// once while the member loads; a page opened from a link loads by id.
///
/// There is no karma history here: the backend has none an Admin can read
/// for someone else (`profile/user-log/<muid>/` refuses private profiles).
/// The public profile shows it when the profile is public.
class AdminMemberScreen extends ConsumerWidget {
  const AdminMemberScreen({required this.userId, this.row, super.key});

  final String userId;
  final AdminMemberRow? row;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final member = ref.watch(adminMemberProvider(userId));
    final muid = member.value?.muid ?? row?.muid;
    return MuWorkspacePage(
      action: muid == null || muid.isEmpty
          ? null
          : MuIconButton(
              icon: LucideIcons.user,
              tooltip: 'Public profile',
              onPressed: () =>
                  unawaited(context.push(RoutePaths.publicProfilePath(muid))),
            ),
      body: member.when(
        skipError: true,
        skipLoadingOnReload: true,
        loading: () => ListView(
          padding: muListPadding,
          children: [
            if (row case final r?) ...[
              _Header(name: r.displayName, muid: r.muid),
              const SizedBox(height: MuSpacing.space6),
            ],
            const Center(child: MuDotsLoader(label: 'Loading member…')),
          ],
        ),
        error: (e, _) => ErrorRetryView(
          error: e,
          onRetry: () => ref.invalidate(adminMemberProvider(userId)),
        ),
        data: (m) => _MemberBody(member: m),
      ),
    );
  }
}

/// Whether [member] is the signed-in Admin, by user id (the session's own
/// profile) or by muID. Null while neither is known, which hides the role
/// controls.
bool? _isYou(WidgetRef ref, AdminMember member) {
  bool same(String a, String b) => a.toLowerCase() == b.toLowerCase();
  final myId = ref.watch(myProfilePayloadProvider).value?['id'];
  final myMuid = ref.watch(currentUserProvider).value?.muid;
  final memberMuid = member.muid;
  final byId = myId is String && myId.isNotEmpty ? same(myId, member.id) : null;
  final byMuid = myMuid != null && memberMuid != null
      ? same(myMuid, memberMuid)
      : null;
  if ((byId ?? false) || (byMuid ?? false)) return true;
  if (byId != null || byMuid != null) return false;
  return null;
}

class _MemberBody extends ConsumerWidget {
  const _MemberBody({required this.member});

  final AdminMember member;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final m = member;
    final muid = m.muid;
    final karma = m.karma;
    Future<void> refresh() => Future.wait([
      ref.refresh(adminMemberProvider(m.id).future),
      ref.refresh(adminRolesProvider.future),
      if (muid != null)
        ref.refresh(adminMemberLinksProvider(userId: m.id, muid: muid).future),
    ]);
    return MuRefresh(
      onRefresh: refresh,
      child: ListView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        padding: muListPadding,
        children: [
          _Header(name: m.displayName, muid: muid, email: m.email),
          const SizedBox(height: MuSpacing.space5),
          MuStatGrid(
            tiles: [
              MuStatTile(
                label: 'Karma',
                value: karma == null ? '—' : muGrouped(karma),
              ),
              MuStatTile(
                label: 'Level',
                value: m.level == null ? '—' : levelLabel(m.level),
              ),
            ],
          ),
          _RolesSection(member: m, you: _isYou(ref, m)),
          _LinksSection(member: m),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.name, this.muid, this.email});

  final String name;
  final String? muid;
  final String? email;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final muid = this.muid;
    final email = this.email;
    return Row(
      children: [
        MuAvatar(name: name, size: MuSizes.avatarLg * 0.75),
        const SizedBox(width: MuSpacing.space4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(header: true, child: Text(name, style: mu.text.title1)),
              if (muid != null && muid.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(muid, style: mu.text.caption),
              ],
              if (email != null && email.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  email,
                  style: mu.text.body.copyWith(color: mu.colors.ink2),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// A line saying what couldn't load, with Retry.
class _RetryLine extends StatelessWidget {
  const _RetryLine({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    return Row(
      children: [
        Expanded(
          child: Text(
            message,
            style: mu.text.body.copyWith(color: mu.colors.ink3),
          ),
        ),
        MuButton(
          label: 'Retry',
          variant: MuButtonVariant.ghost,
          size: MuButtonSize.small,
          onPressed: onRetry,
        ),
      ],
    );
  }
}

/// What removing a role does besides the role itself, from the backend's
/// clean-up for each (`UserRole.delete`).
String _removeNote(String title) => switch (title) {
  'Mentor' => 'Their approved mentor applications close too.',
  'Company' => 'Their company is deactivated too.',
  'Intern' =>
    'They leave their intern team, and lose Intern Lead if they have it.',
  'Intern Lead' => 'They stay on their intern team as an intern.',
  _ => 'They lose it straight away. You can add it back later.',
};

/// The member's roles, verified or waiting for approval. On someone else's
/// page an Admin adds roles (from the catalogue, less the ones that need
/// their own flow and the ones held) and removes them, each after a check.
class _RolesSection extends ConsumerWidget {
  const _RolesSection({required this.member, required this.you});

  final AdminMember member;

  /// Whether this is the signed-in Admin's own page; null while unknown.
  final bool? you;

  Future<void> _remove(
    BuildContext context,
    WidgetRef ref,
    MemberRole role,
    String title,
  ) async {
    final sure = await showMuConfirm(
      context,
      destructive: true,
      title: 'Remove $title from ${member.displayName}?',
      body: _removeNote(title),
      confirmLabel: 'Remove role',
    );
    if (!sure || !context.mounted) return;
    try {
      await ref
          .read(adminMemberRoleActionsProvider.notifier)
          .remove(userId: member.id, roleId: role.roleId);
      if (context.mounted) {
        MuToast.show(
          context,
          message: 'Role removed',
          type: MuToastType.success,
        );
      }
    } on Object catch (e) {
      if (context.mounted) {
        MuToast.show(
          context,
          message: ApiException.messageFor(e),
          type: MuToastType.error,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final catalogue = ref.watch(adminRolesProvider);
    final canChange = you == false;
    final all = catalogue.value;
    final held = {for (final r in member.roles) r.roleId};
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MuSectionEyebrow(
          'Roles',
          action: canChange && all != null ? 'Add role' : null,
          onAction: all == null
              ? null
              : () => unawaited(
                  AddRoleSheet.show(
                    context,
                    member: member,
                    options: [
                      for (final r in all)
                        if (offeredInAddRole(r.title) && !held.contains(r.id))
                          r,
                    ],
                  ),
                ),
        ),
        if (you ?? false)
          Padding(
            padding: const EdgeInsets.only(bottom: MuSpacing.space3),
            child: Text(
              "You can't change your own roles. Ask another admin.",
              style: mu.text.caption,
            ),
          ),
        // The catalogue names the roles and fills Add role, so without it
        // there is only a way to ask again.
        if (all == null && catalogue.hasError)
          _RetryLine(
            message: "The list of roles couldn't load.",
            onRetry: () => ref.invalidate(adminRolesProvider),
          )
        else if (member.roles.isEmpty)
          const MuEmptyLine('No roles yet.')
        else if (all == null)
          const MuDotsLoader(label: 'Loading roles…')
        else
          _roleRows(context, ref, all, canChange: canChange),
      ],
    );
  }

  Widget _roleRows(
    BuildContext context,
    WidgetRef ref,
    List<AdminRole> catalogue, {
    required bool canChange,
  }) {
    final titles = {for (final r in catalogue) r.id: r.title};
    String title(MemberRole r) => titles[r.roleId] ?? 'Unknown role';
    final roles = [
      ...member.roles,
    ]..sort((a, b) => title(a).toLowerCase().compareTo(title(b).toLowerCase()));
    return MuFeedGroup(
      children: [
        for (final (i, role) in roles.indexed)
          MuFeedRow(
            leading: role.verified
                ? const MuFeedIcon(
                    LucideIcons.shieldCheck,
                    tone: MuFeedTone.done,
                  )
                : const MuFeedIcon(
                    LucideIcons.hourglass,
                    tone: MuFeedTone.pending,
                  ),
            subject: title(role),
            time: role.verified ? 'Verified' : 'Waiting for approval',
            divider: i < roles.length - 1,
            actions: [
              if (canChange)
                MuButton(
                  label: 'Remove',
                  variant: MuButtonVariant.outline,
                  size: MuButtonSize.small,
                  onPressed: () =>
                      unawaited(_remove(context, ref, role, title(role))),
                ),
            ],
          ),
      ],
    );
  }
}

/// The member's organisations (each opens its Admin page) and interest
/// groups, from the user search.
class _LinksSection extends ConsumerWidget {
  const _LinksSection({required this.member});

  final AdminMember member;

  static IconData _icon(String? type) => switch (type) {
    'College' => LucideIcons.graduationCap,
    'School' => LucideIcons.school,
    'Company' => LucideIcons.briefcase,
    'Community' => LucideIcons.users,
    _ => LucideIcons.building2,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final muid = member.muid;
    if (muid == null) {
      return const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MuSectionEyebrow('Organisations'),
          MuEmptyLine("Couldn't load their organisations and interest groups."),
        ],
      );
    }
    final provider = adminMemberLinksProvider(userId: member.id, muid: muid);
    return ref
        .watch(provider)
        .when(
          skipError: true,
          skipLoadingOnReload: true,
          loading: () => const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MuSectionEyebrow('Organisations'),
              MuDotsLoader(label: 'Loading organisations…'),
            ],
          ),
          error: (e, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const MuSectionEyebrow('Organisations'),
              _RetryLine(
                message: ApiException.messageFor(e),
                onRetry: () => ref.invalidate(provider),
              ),
            ],
          ),
          data: (links) {
            final orgs = links?.organisations ?? const <MemberOrganisation>[];
            final igs = links?.interestGroups ?? const <String>[];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const MuSectionEyebrow('Organisations'),
                if (links == null)
                  const MuEmptyLine(
                    "Couldn't find their organisations and interest groups.",
                  )
                else if (orgs.isEmpty)
                  const MuEmptyLine('Not linked to any organisation.')
                else
                  MuFeedGroup(
                    children: [
                      for (final (i, o) in orgs.indexed)
                        MuFeedRow(
                          leading: MuFeedIcon(_icon(o.type)),
                          subject: o.title,
                          time: [?o.type, ?o.code].join(' · '),
                          divider: i < orgs.length - 1,
                          onTap: o.code == null
                              ? null
                              : () => unawaited(
                                  context.push(
                                    RoutePaths.adminOrganisationPath(o.code!),
                                  ),
                                ),
                        ),
                    ],
                  ),
                if (links != null) ...[
                  const MuSectionEyebrow('Interest groups'),
                  if (igs.isEmpty)
                    const MuEmptyLine('No interest groups yet.')
                  else
                    Wrap(
                      spacing: MuSpacing.space2,
                      runSpacing: MuSpacing.space2,
                      children: [for (final g in igs) MuPill(g)],
                    ),
                ],
              ],
            );
          },
        );
  }
}
