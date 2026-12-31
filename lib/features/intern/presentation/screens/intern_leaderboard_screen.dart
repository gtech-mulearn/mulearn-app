import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/auth/current_user_claims.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/reload_in_workspace.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/showing_retry.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_rank.dart';
import 'package:mulearn_app/features/intern/domain/entities/ranked_intern.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_leaderboard_providers.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/rank_entry.dart';

/// The board of all interns: where the intern stands, the first three on a
/// podium, and everyone else below. A place opens the person's profile.
class InternLeaderboardScreen extends ConsumerWidget {
  const InternLeaderboardScreen({super.key});

  Future<void> _reload(WidgetRef ref) => reloadInWorkspace(
    ref,
    () => Future.wait([
      ref.refresh(internLeaderboardControllerProvider.future),
      ref.refresh(internRankProvider.future),
    ]),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(currentUserMuidProvider).value;
    void open(RankedIntern intern) => unawaited(
      context.push<void>(RoutePaths.publicProfilePath(intern.muid)),
    );
    return MuWorkspacePage(
      title: 'Leaderboard',
      body: ref
          .watch(internLeaderboardControllerProvider)
          .showingRetry
          .when(
            skipError: true,
            skipLoadingOnReload: true,
            loading: () =>
                const Center(child: MuDotsLoader(label: 'Loading the board…')),
            error: (error, _) => ErrorRetryView(
              error: error,
              onRetry: () => _reload(ref).ignore(),
            ),
            data: (view) {
              final all = view.paged.items;
              // Only for the real first three: one of them can be missing if
              // the app couldn't read them.
              final onPodium = all.length >= 3 && all[2].rank == 3 ? 3 : 0;
              final mine = all.where((intern) => intern.muid == me).firstOrNull;
              final top = [
                for (final each in all.take(onPodium)) rankEntryOf(each),
              ];
              return MuPagedListView<RankedIntern>(
                state: view.paged.copyWith(items: all.sublist(onPodium)),
                grouped: true,
                onRefresh: () => _reload(ref),
                onLoadMore: () => ref
                    .read(internLeaderboardControllerProvider.notifier)
                    .loadMore(),
                header: [
                  _OwnPlace(
                    ref.watch(internRankProvider),
                    onRetry: () => _reload(ref).ignore(),
                  ),
                  const SizedBox(height: MuSpacing.space4),
                  if (top.isNotEmpty) ...[
                    MuPodium(
                      top: top,
                      myRank: mine?.rank,
                      onOpen: (entry) => open(all[top.indexOf(entry)]),
                    ),
                    const SizedBox(height: MuSpacing.space3),
                  ],
                ],
                empty: all.isEmpty
                    ? const MuStateDisplay(
                        variant: MuStateVariant.noResults,
                        size: MuStateSize.sm,
                        title: 'No one is on the board yet',
                        description:
                            'Interns show up here once their internship has '
                            'started.',
                      )
                    : null,
                itemBuilder: (context, intern, _) => MuRankRow(
                  rank: intern.rank,
                  entry: rankEntryOf(intern),
                  maxKarma: all.first.karma,
                  isMe: intern.muid == me,
                  onTap: () => open(intern),
                ),
              );
            },
          ),
    );
  }
}

/// Where the intern stands, wherever on the board that is.
class _OwnPlace extends StatelessWidget {
  const _OwnPlace(this.rank, {required this.onRetry});

  final AsyncValue<InternRank?> rank;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => rank.showingRetry.when(
    skipError: true,
    skipLoadingOnReload: true,
    loading: () => const MuSkeletonBox(height: 22),
    error: (error, _) =>
        MuRetryLine(ApiException.messageFor(error), onRetry: onRetry),
    data: (rank) => Text(
      rank == null
          ? 'You’re not on the board. It has everyone whose internship is '
                'running.'
          : 'You’re #${formatCount(rank.rank)} with '
                '${formatCount(rank.karma)} karma.',
      style: context.mu.text.bodyStrong,
    ),
  );
}
