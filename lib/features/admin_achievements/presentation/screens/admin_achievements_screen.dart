import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/admin_achievements/domain/entities/admin_achievement.dart';
import 'package:mulearn_app/features/admin_achievements/domain/entities/issued_achievement.dart';
import 'package:mulearn_app/features/admin_achievements/presentation/providers/admin_achievements_providers.dart';
import 'package:mulearn_app/features/admin_achievements/presentation/widgets/achievement_sheet.dart';
import 'package:mulearn_app/features/admin_achievements/presentation/widgets/award_achievement_form.dart';
import 'package:mulearn_app/features/admin_achievements/presentation/widgets/issued_achievement_sheet.dart';
import 'package:mulearn_app/features/admin_achievements/presentation/widgets/revoke_reason_sheet.dart';

enum _Tab { catalogue, issued }

/// Achievements (Admins, or anyone granted Achievement Management): the
/// catalogue, where an achievement can be awarded to a member, and the log
/// of issued achievements, where one can be revoked with a reason. Rules,
/// simulation and bulk issue stay on the web dashboard.
class AdminAchievementsScreen extends ConsumerStatefulWidget {
  const AdminAchievementsScreen({super.key});

  @override
  ConsumerState<AdminAchievementsScreen> createState() =>
      _AdminAchievementsScreenState();
}

class _AdminAchievementsScreenState
    extends ConsumerState<AdminAchievementsScreen> {
  _Tab _tab = _Tab.catalogue;

  /// Awards [achievement] (or one picked in the form), then shows the log,
  /// where the new entry is first.
  Future<void> _award([AdminAchievement? achievement]) async {
    final awarded = await AwardAchievementForm.show(
      context,
      achievement: achievement,
    );
    if (awarded != true || !mounted) return;
    setState(() => _tab = _Tab.issued);
  }

  Future<void> _openAchievement(AdminAchievement achievement) async {
    final award = await AchievementSheet.show(context, achievement);
    if (award != true || !mounted) return;
    await _award(achievement);
  }

  Future<void> _openIssued(IssuedAchievement entry) async {
    final revoke = await IssuedAchievementSheet.show(context, entry);
    if (revoke != true || !mounted) return;
    final reason = await RevokeReasonSheet.show(context, entry.achievementName);
    if (reason == null || !mounted) return;
    final who = entry.memberName.isEmpty ? entry.muid : entry.memberName;
    final sure = await showMuConfirm(
      context,
      title: 'Revoke ${entry.achievementName}?',
      body:
          "It comes off $who's profile. You can award it again later from "
          'the catalogue.',
      confirmLabel: 'Revoke',
      destructive: true,
    );
    if (!sure || !mounted) return;
    try {
      await ref
          .read(achievementActionsProvider.notifier)
          .revoke(entry, reason: reason);
      if (!mounted) return;
      MuToast.show(
        context,
        message: 'Achievement revoked',
        type: MuToastType.success,
      );
    } on Object catch (e) {
      if (!mounted) return;
      MuToast.show(
        context,
        message: ApiException.messageFor(e),
        type: MuToastType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MuWorkspacePage(
      title: 'Achievements',
      action: MuIconButton(
        icon: LucideIcons.plus,
        tooltip: 'Award an achievement',
        onPressed: () => unawaited(_award()),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space5,
              MuSpacing.space2,
              MuSpacing.space5,
              MuSpacing.space3,
            ),
            child: MuSegmented<_Tab>(
              values: _Tab.values,
              selected: _tab,
              label: (t) => switch (t) {
                _Tab.catalogue => 'Catalogue',
                _Tab.issued => 'Issued',
              },
              onChanged: (t) => setState(() => _tab = t),
            ),
          ),
          Expanded(
            child: switch (_tab) {
              _Tab.catalogue => _CatalogueTab(
                onOpen: (a) => unawaited(_openAchievement(a)),
              ),
              _Tab.issued => _IssuedTab(
                onOpen: (e) => unawaited(_openIssued(e)),
              ),
            },
          ),
        ],
      ),
    );
  }
}

/// The catalogue, filtered on the phone as the person types.
class _CatalogueTab extends ConsumerStatefulWidget {
  const _CatalogueTab({required this.onOpen});

  final ValueChanged<AdminAchievement> onOpen;

  @override
  ConsumerState<_CatalogueTab> createState() => _CatalogueTabState();
}

class _CatalogueTabState extends ConsumerState<_CatalogueTab> {
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  bool _matches(AdminAchievement a) {
    if (_query.isEmpty) return true;
    return [
      a.name,
      a.type,
      ...a.tags,
    ].any((text) => text.toLowerCase().contains(_query));
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final state = ref.watch(achievementCatalogueProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            MuSpacing.space5,
            0,
            MuSpacing.space5,
            MuSpacing.space3,
          ),
          child: MuSearchField(
            controller: _search,
            hint: 'Search name, type or tag',
            onChanged: (q) => setState(() => _query = q.trim().toLowerCase()),
          ),
        ),
        Expanded(
          child: state.when(
            skipError: true,
            skipLoadingOnReload: true,
            loading: () => const Center(
              child: MuDotsLoader(label: 'Loading achievements…'),
            ),
            error: (e, _) => ErrorRetryView(
              error: e,
              onRetry: () => ref.invalidate(achievementCatalogueProvider),
            ),
            data: (all) {
              Future<void> refresh() =>
                  ref.refresh(achievementCatalogueProvider.future);
              final shown = all.where(_matches).toList();
              return MuPagedListView(
                state: PagedState(items: shown, hasMore: false),
                onRefresh: refresh,
                onLoadMore: () async {},
                grouped: true,
                padding: const EdgeInsets.fromLTRB(
                  MuSpacing.space5,
                  0,
                  MuSpacing.space5,
                  MuSpacing.space8,
                ),
                header: [
                  if (shown.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: MuSpacing.space2),
                      child: Text(
                        countOf(shown.length, 'achievement'),
                        style: mu.text.caption,
                      ),
                    ),
                ],
                empty: MuStateDisplay(
                  variant: MuStateVariant.noResults,
                  size: MuStateSize.sm,
                  title: all.isEmpty
                      ? 'No achievements yet'
                      : 'No matching achievements',
                  description: all.isEmpty
                      ? 'Achievements are created on the web dashboard.'
                      : null,
                ),
                itemBuilder: (_, a, i) => _AchievementRow(
                  achievement: a,
                  divider: i < shown.length - 1,
                  onTap: () => widget.onOpen(a),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _AchievementRow extends StatelessWidget {
  const _AchievementRow({
    required this.achievement,
    required this.divider,
    required this.onTap,
  });

  final AdminAchievement achievement;
  final bool divider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final a = achievement;
    final about = [
      if (a.type.isNotEmpty) a.type,
      if (a.hasVc) 'Verifiable credential',
    ];
    return MuFeedRow(
      leading: const MuFeedIcon(LucideIcons.award, tone: MuFeedTone.event),
      subject: a.name,
      time: about.isEmpty ? null : about.join(' · '),
      divider: divider,
      onTap: onTap,
    );
  }
}

/// Issued achievements, newest first, page by page.
///
/// No search box: the backend's issued-log search also filters on
/// `user_id__first_name`, a column the user table doesn't have, so every
/// search fails (mulearnbackend#3515). Add one once that is fixed.
class _IssuedTab extends ConsumerWidget {
  const _IssuedTab({required this.onOpen});

  final ValueChanged<IssuedAchievement> onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final state = ref.watch(issuedAchievementsControllerProvider);
    final now = ref.watch(clockProvider)().toLocal();
    return state.when(
      skipError: true,
      skipLoadingOnReload: true,
      loading: () => const Center(
        child: MuDotsLoader(label: 'Loading issued achievements…'),
      ),
      error: (e, _) => ErrorRetryView(
        error: e,
        onRetry: () => ref.invalidate(issuedAchievementsControllerProvider),
      ),
      data: (view) {
        Future<void> refresh() =>
            ref.refresh(issuedAchievementsControllerProvider.future);
        final items = view.paged.items;
        if (items.isEmpty) {
          return MuRefresh(
            onRefresh: refresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: const [
                MuStateDisplay(
                  variant: MuStateVariant.noResults,
                  size: MuStateSize.sm,
                  title: 'Nothing issued yet',
                  description:
                      'Achievements members earn or are awarded appear here.',
                ),
              ],
            ),
          );
        }
        return MuPagedListView(
          state: view.paged,
          onRefresh: refresh,
          grouped: true,
          padding: const EdgeInsets.fromLTRB(
            MuSpacing.space5,
            0,
            MuSpacing.space5,
            MuSpacing.space8,
          ),
          header: [
            Padding(
              padding: const EdgeInsets.only(bottom: MuSpacing.space2),
              child: Text(
                '${formatCount(view.count)} issued',
                style: mu.text.caption,
              ),
            ),
          ],
          onLoadMore: ref
              .read(issuedAchievementsControllerProvider.notifier)
              .loadMore,
          itemBuilder: (_, entry, i) => _IssuedRow(
            entry: entry,
            now: now,
            divider: i < items.length - 1,
            onTap: () => onOpen(entry),
          ),
        );
      },
    );
  }
}

/// "Level 6 Badge — Learner 1 · 3h ago".
class _IssuedRow extends StatelessWidget {
  const _IssuedRow({
    required this.entry,
    required this.now,
    required this.divider,
    required this.onTap,
  });

  final IssuedAchievement entry;
  final DateTime now;
  final bool divider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final e = entry;
    final at = e.issuedAt?.toLocal();
    return MuFeedRow(
      leading: MuFeedIcon(
        LucideIcons.award,
        tone: e.issued ? MuFeedTone.done : MuFeedTone.pending,
      ),
      subject: e.achievementName,
      time: [
        if (e.memberName.isNotEmpty) e.memberName else e.muid,
        if (!e.issued) 'Not issued yet',
        if (at != null) formatAgo(at, now),
      ].join(' · '),
      divider: divider,
      onTap: onTap,
    );
  }
}
