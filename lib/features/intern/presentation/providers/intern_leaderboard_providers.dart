import 'package:mulearn_app/core/network/paged_rows.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/intern/data/intern_repositories.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_rank.dart';
import 'package:mulearn_app/features/intern/domain/entities/ranked_intern.dart';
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
