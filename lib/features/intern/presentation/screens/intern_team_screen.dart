import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/missing_item.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/reload_in_workspace.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/utils/showing_retry.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';
import 'package:mulearn_app/features/intern/domain/entities/team_member.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_team_providers.dart';

/// The team the intern works in: its name, a search, and everyone in it, the
/// Leads marked. A row opens the person's profile.
class InternTeamScreen extends ConsumerStatefulWidget {
  const InternTeamScreen({super.key});

  @override
  ConsumerState<InternTeamScreen> createState() => _InternTeamScreenState();
}

class _InternTeamScreenState extends ConsumerState<InternTeamScreen> {
  final _search = TextEditingController();
  late final _debouncer = SearchDebouncer((query) {
    if (mounted) setState(() => _query = query);
  });
  String _query = '';

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  Future<void> _reload() => reloadInWorkspace(ref, () {
    // It has the team's name.
    ref.invalidate(internOverviewProvider);
    return ref.refresh(internTeamControllerProvider(_query).future);
  });

  @override
  Widget build(BuildContext context) {
    final provider = internTeamControllerProvider(_query);
    final members = ref.watch(provider);
    final team = ref.watch(internOverviewProvider).value?.team;
    return MuWorkspacePage(
      title: 'Team',
      body: members.isMissing
          ? _NoTeam(members.error!, onRefresh: _reload)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    MuSpacing.space5,
                    MuSpacing.space2,
                    MuSpacing.space5,
                    MuSpacing.space2,
                  ),
                  child: MuSearchField(
                    controller: _search,
                    hint: 'Search name or μID',
                    onChanged: _debouncer.onChanged,
                    onSubmitted: _debouncer.submit,
                  ),
                ),
                Expanded(
                  child: members.showingRetry.when(
                    skipError: true,
                    skipLoadingOnReload: true,
                    loading: () => const Center(
                      child: MuDotsLoader(label: 'Loading the team…'),
                    ),
                    error: (error, _) => ErrorRetryView(
                      error: error,
                      onRetry: () => _reload().ignore(),
                    ),
                    data: (view) => MuPagedListView<TeamMember>(
                      // Another list starts at its top.
                      key: ValueKey(_query),
                      state: view.paged,
                      grouped: true,
                      onRefresh: _reload,
                      onLoadMore: () => ref.read(provider.notifier).loadMore(),
                      header: [
                        if (team != null) _TeamName(team),
                        Padding(
                          padding: const EdgeInsets.only(
                            bottom: MuSpacing.space3,
                          ),
                          child: Text(
                            _query.isEmpty
                                ? countOf(view.count, 'member')
                                : '${countOf(view.count, 'member')} found',
                            style: context.mu.text.caption,
                          ),
                        ),
                      ],
                      empty: const MuStateDisplay(
                        variant: MuStateVariant.noResults,
                        size: MuStateSize.sm,
                        title: 'No one matches',
                        description: 'Try another name or μID.',
                      ),
                      itemBuilder: (context, member, i) => _MemberRow(
                        member,
                        divider: i < view.paged.items.length - 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

/// The team's name, and the short one its tasks and lists go by.
class _TeamName extends StatelessWidget {
  const _TeamName(this.team);

  final InternTeam team;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: MuSpacing.space2,
    runSpacing: MuSpacing.space1,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      Text(team.name, style: context.mu.text.title3),
      if (team.code.isNotEmpty) MuPill(team.code, mono: true),
    ],
  );
}

class _MemberRow extends StatelessWidget {
  const _MemberRow(this.member, {required this.divider});

  final TeamMember member;
  final bool divider;

  @override
  Widget build(BuildContext context) => MuFeedRow(
    leading: MuAvatar(
      name: member.name,
      url: member.photoUrl,
      size: MuSizes.avatarMd,
      ring: false,
    ),
    subject: member.name,
    time: member.muid,
    trailing: member.isLead
        ? const MuPill('Lead', tone: MuPillTone.volt)
        : null,
    trailingLabel: member.isLead ? 'Lead' : null,
    divider: divider,
    onTap: () => unawaited(
      context.push<void>(RoutePaths.publicProfilePath(member.muid)),
    ),
  );
}

/// For someone who isn't working in a team now, with the backend's reason:
/// their internship starts later, or it is over.
class _NoTeam extends StatelessWidget {
  const _NoTeam(this.reason, {required this.onRefresh});

  final Object reason;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) => MuRefresh(
    onRefresh: onRefresh,
    child: ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: muListPadding,
      children: [
        MuStateDisplay(
          variant: MuStateVariant.noResults,
          size: MuStateSize.sm,
          title: 'No team right now',
          description: ApiException.messageFor(reason),
        ),
      ],
    ),
  );
}
