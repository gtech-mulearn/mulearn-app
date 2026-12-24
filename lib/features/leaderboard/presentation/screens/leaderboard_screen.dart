import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/auth/current_user_claims.dart';
import 'package:mulearn_app/core/auth/current_user_college.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/leaderboard/domain/entities/college_leaderboard_entry.dart';
import 'package:mulearn_app/core/leaderboard/domain/entities/student_leaderboard_entry.dart';
import 'package:mulearn_app/core/leaderboard/leaderboard_providers.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/campus_name.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';

enum _Board { students, colleges }

/// Students and colleges, all time or this month (artifact: Leaderboard,
/// Screen patterns → Leaderboards): the top three on podium blocks, everyone
/// else as rows with a karma bar scaled to #1, page after page down the
/// whole board. A search finds anyone on the board at their real rank,
/// under the board and period already chosen.
class LeaderboardScreen extends ConsumerStatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  ConsumerState<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends ConsumerState<LeaderboardScreen> {
  bool _monthly = false;
  _Board _board = _Board.students;
  final _search = TextEditingController();
  String _query = '';
  late final _debouncer = SearchDebouncer((q) {
    if (mounted) setState(() => _query = q);
  });

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  /// A student's name finds no college, so the other board starts without
  /// the search; the period keeps it.
  void _showBoard(_Board board) {
    if (board == _board) return;
    _debouncer.reset();
    _search.clear();
    setState(() {
      _board = board;
      _query = '';
    });
  }

  Future<void> _refresh() => switch (_board) {
    _Board.students =>
      ref
          .read(
            studentBoardProvider(monthly: _monthly, search: _query).notifier,
          )
          .refresh(),
    _Board.colleges =>
      ref
          .read(
            collegeBoardProvider(monthly: _monthly, search: _query).notifier,
          )
          .refresh(),
  };

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    return Scaffold(
      backgroundColor: mu.colors.chalk,
      body: SafeArea(
        bottom: false,
        child: MuRefresh(
          onRefresh: _refresh,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  MuSpacing.space5,
                  MuSpacing.space4,
                  MuSpacing.space5,
                  0,
                ),
                sliver: SliverList.list(
                  children: [
                    Semantics(
                      header: true,
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "Who's ",
                              style: mu.text.displayLight.copyWith(
                                fontSize: 34,
                              ),
                            ),
                            TextSpan(
                              text: 'leading',
                              style: mu.text.display.copyWith(fontSize: 34),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: MuSpacing.space4),
                    MuSegmented<_Board>(
                      values: _Board.values,
                      selected: _board,
                      label: (b) =>
                          b == _Board.students ? 'Students' : 'Colleges',
                      onChanged: _showBoard,
                    ),
                    const SizedBox(height: MuSpacing.space2),
                    Row(
                      children: [
                        MuFilterChip(
                          label: 'All time',
                          selected: !_monthly,
                          onTap: () => setState(() => _monthly = false),
                        ),
                        const SizedBox(width: MuSpacing.space2),
                        MuFilterChip(
                          label: 'This month',
                          selected: _monthly,
                          onTap: () => setState(() => _monthly = true),
                        ),
                      ],
                    ),
                    const SizedBox(height: MuSpacing.space3),
                    MuSearchField(
                      controller: _search,
                      hint: _board == _Board.students
                          ? 'Search name or μID'
                          : 'Search college name or code',
                      onChanged: _debouncer.onChanged,
                      onSubmitted: _debouncer.submit,
                    ),
                    const SizedBox(height: MuSpacing.space5),
                  ],
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  MuSpacing.space5,
                  0,
                  MuSpacing.space5,
                  MuSpacing.navClearance,
                ),
                sliver: switch (_board) {
                  _Board.students => _StudentBoard(
                    monthly: _monthly,
                    search: _query,
                  ),
                  _Board.colleges => _CollegeBoard(
                    monthly: _monthly,
                    search: _query,
                  ),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _loading(String label) => SliverFillRemaining(
  hasScrollBody: false,
  child: Center(child: MuDotsLoader(label: label)),
);

Widget _problem(Object error, VoidCallback onRetry) => SliverFillRemaining(
  hasScrollBody: false,
  child: ErrorRetryView(error: error, onRetry: onRetry),
);

/// An empty board, or a search that matched no one on it.
Widget _empty(String search, String noMatch) => SliverToBoxAdapter(
  child: search.isEmpty
      ? const MuStateDisplay(
          variant: MuStateVariant.noResults,
          size: MuStateSize.sm,
        )
      : MuEmptyLine(noMatch),
);

/// The karma the bars are scaled to: #1's. A search's rows don't hold #1,
/// so it comes from the board itself, or the best of the rows until that
/// has loaded.
int _barScale(num? first, Iterable<num> karma) =>
    (first ?? karma.fold<num>(0, math.max)).toInt();

class _StudentBoard extends ConsumerWidget {
  const _StudentBoard({required this.monthly, required this.search});

  final bool monthly;
  final String search;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final board = studentBoardProvider(monthly: monthly, search: search);
    return ref
        .watch(board)
        .when(
          skipError: true,
          loading: () => _loading(
            search.isEmpty ? 'Loading students…' : 'Searching students…',
          ),
          error: (error, _) => _problem(error, () => ref.invalidate(board)),
          data: (_) {
            // After a failed reload, its retry where "load more" would be.
            final paged = shownPaged(ref.watch(board))!;
            final rows = paged.items;
            // An empty board whose reload failed keeps its retry.
            if (rows.isEmpty && !paged.hasMore && paged.loadMoreError == null) {
              return _empty(
                search,
                'No student matches "$search". Try their μID.',
              );
            }
            final me = ref.watch(currentUserMuidProvider).value;
            final top = search.isEmpty
                ? rows.firstOrNull?.totalKarma
                : ref
                      .watch(studentBoardProvider(monthly: monthly))
                      .value
                      ?.items
                      .firstOrNull
                      ?.totalKarma;
            final max = _barScale(top, rows.map((e) => e.totalKarma));
            MuRankEntry entry(StudentLeaderboardEntry e) => MuRankEntry(
              name: e.fullName,
              karma: e.totalKarma.toInt(),
              subtitle: e.institution,
              photoUrl: e.profilePic,
            );
            VoidCallback? open(StudentLeaderboardEntry e) {
              final muid = e.muid;
              return muid == null
                  ? null
                  : () => context.push(RoutePaths.publicProfilePath(muid));
            }

            // The podium is the board's top three, so only on the board
            // itself, never over a search's rows.
            final podium = search.isEmpty && rows.length >= 3;
            final offset = podium ? 3 : 0;
            final placed = [for (final e in rows.take(offset)) entry(e)];
            return SliverMainAxisGroup(
              slivers: [
                if (podium) ...[
                  SliverToBoxAdapter(
                    child: MuPodium(
                      top: placed,
                      onOpen: (e) => open(rows[placed.indexOf(e)])?.call(),
                    ),
                  ),
                  const SliverToBoxAdapter(
                    child: SizedBox(height: MuSpacing.space3),
                  ),
                ],
                MuPagedSliverList<StudentLeaderboardEntry>(
                  state: paged.copyWith(items: rows.sublist(offset)),
                  grouped: true,
                  onLoadMore: () => ref.read(board.notifier).loadMore(),
                  itemBuilder: (context, e, i) => MuRankRow(
                    rank: e.rank ?? i + offset + 1,
                    entry: entry(e),
                    maxKarma: max,
                    isMe: me != null && e.muid == me,
                    onTap: open(e),
                  ),
                ),
              ],
            );
          },
        );
  }
}

class _CollegeBoard extends ConsumerWidget {
  const _CollegeBoard({required this.monthly, required this.search});

  final bool monthly;
  final String search;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final board = collegeBoardProvider(monthly: monthly, search: search);
    return ref
        .watch(board)
        .when(
          skipError: true,
          loading: () => _loading(
            search.isEmpty ? 'Loading colleges…' : 'Searching colleges…',
          ),
          error: (error, _) => _problem(error, () => ref.invalidate(board)),
          data: (_) {
            // After a failed reload, its retry where "load more" would be.
            final paged = shownPaged(ref.watch(board))!;
            final rows = paged.items;
            // An empty board whose reload failed keeps its retry.
            if (rows.isEmpty && !paged.hasMore && paged.loadMoreError == null) {
              return _empty(
                search,
                'No college matches "$search". Try its short code, like CET.',
              );
            }
            final mine = ref.watch(currentUserCollegeProvider).value?.id;
            final top = search.isEmpty
                ? rows.firstOrNull?.totalKarma
                : ref
                      .watch(collegeBoardProvider(monthly: monthly))
                      .value
                      ?.items
                      .firstOrNull
                      ?.totalKarma;
            final max = _barScale(top, rows.map((e) => e.totalKarma));
            String detail(int n) => monthly
                ? (n == 1
                      ? '1 active learner'
                      : '${muGrouped(n)} active learners')
                : (n == 1 ? '1 learner' : '${muGrouped(n)} learners');
            MuCampusRank rank(CollegeLeaderboardEntry e) => MuCampusRank(
              name: campusDisplayName(title: e.title, code: e.code),
              code: e.code,
              karma: e.totalKarma.toInt(),
              detail: detail(e.totalStudents),
              isMine: e.id != null && e.id == mine,
            );
            VoidCallback? open(CollegeLeaderboardEntry e) {
              final id = e.id;
              return id == null
                  ? null
                  : () => context.push(RoutePaths.publicCampusPath(id));
            }

            // The first three on cards, only on the board itself.
            final offset = search.isEmpty ? math.min(3, rows.length) : 0;
            final placed = rows.take(offset).toList();
            return SliverMainAxisGroup(
              slivers: [
                if (placed.isNotEmpty) ...[
                  SliverToBoxAdapter(
                    child: MuCampusPodium(
                      top: [for (final e in placed) rank(e)],
                      // Cards open only when every one of them can.
                      onOpen: placed.every((e) => e.id != null)
                          ? (i) => open(placed[i])?.call()
                          : null,
                    ),
                  ),
                  const SliverToBoxAdapter(
                    child: SizedBox(height: MuSpacing.space3),
                  ),
                ],
                MuPagedSliverList<CollegeLeaderboardEntry>(
                  state: paged.copyWith(items: rows.sublist(offset)),
                  grouped: true,
                  onLoadMore: () => ref.read(board.notifier).loadMore(),
                  itemBuilder: (context, e, i) => MuCampusRankRow(
                    rank: e.rank ?? i + offset + 1,
                    entry: rank(e),
                    maxKarma: max,
                    onTap: open(e),
                  ),
                ),
              ],
            );
          },
        );
  }
}
