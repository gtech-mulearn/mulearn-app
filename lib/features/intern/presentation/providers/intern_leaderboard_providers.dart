import 'package:mulearn_app/core/network/paged_rows.dart';
import 'package:mulearn_app/core/session/session_providers.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/or_null.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/intern/data/intern_repositories.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_rank.dart';
import 'package:mulearn_app/features/intern/domain/entities/ranked_intern.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'intern_leaderboard_providers.g.dart';

/// The board of all interns, page by page, the most karma first.
@Riverpod(retry: noRetry)
class InternLeaderboardController extends _$InternLeaderboardController
    with PagedRowsNotifier<RankedIntern> {
  @override
  Future<PagedRows<RankedIntern>> build() {
    ref
      ..keepRecent()
      ..watch(internLeaderboardRepositoryProvider);
    return loadRows();
  }

  @override
  Future<InternPage<RankedIntern>> fetchPage(int pageIndex) =>
      ref.read(internLeaderboardRepositoryProvider).board(pageIndex: pageIndex);

  @override
  Object idOf(RankedIntern row) => row.muid;
}

/// Where the signed-in intern is on the board; null when they aren't on it.
@Riverpod(retry: noRetry)
Future<InternRank?> internRank(Ref ref) {
  ref.keepRecent();
  return ref.watch(internLeaderboardRepositoryProvider).ownRank();
}

/// The first three of the board, and below them the signed-in intern when
/// their place is further down. Fails only without the board.
@Riverpod(retry: noRetry)
Future<List<RankedIntern>> topInterns(Ref ref) async {
  ref.keepRecent();
  // All watched before the first wait, so a change to any of them counts.
  final board = ref.watch(internLeaderboardControllerProvider.future);
  final place = ref.watch(internRankProvider.future).orNull();
  final me = ref.watch(currentUserProvider.future).orNull();
  final overview = ref.watch(internOverviewProvider.future).orNull();
  final top = (await board).paged.items.take(3).toList();
  final (rank, user) = (await place, await me);
  if (rank == null || user == null) return top;
  if (top.any((intern) => intern.muid == user.muid)) return top;
  return [
    ...top,
    RankedIntern(
      rank: rank.rank,
      muid: user.muid,
      name: user.fullName,
      karma: rank.karma,
      photoUrl: user.profilePic,
      team: (await overview)?.team,
    ),
  ];
}
