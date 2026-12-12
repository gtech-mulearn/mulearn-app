import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/level_label.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/region/domain/region.dart';
import 'package:mulearn_app/features/region/presentation/providers/region_providers.dart';

/// A region list's frame: title, search, order chips, then the rows.
class _ListFrame<S extends Enum> extends StatelessWidget {
  const _ListFrame({
    required this.title,
    required this.hint,
    required this.search,
    required this.onSearch,
    required this.sorts,
    required this.sort,
    required this.sortLabel,
    required this.onSort,
    required this.body,
  });

  final String title;
  final String hint;
  final TextEditingController search;
  final ValueChanged<String> onSearch;
  final List<S> sorts;
  final S sort;
  final String Function(S) sortLabel;
  final ValueChanged<S> onSort;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    return MuWorkspacePage(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space5,
              MuSpacing.space2,
              MuSpacing.space5,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: mu.text.display.copyWith(fontSize: 32),
                  ),
                ),
                const SizedBox(height: MuSpacing.space4),
                MuSearchField(
                  controller: search,
                  hint: hint,
                  onChanged: onSearch,
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: MuSpacing.space5,
              vertical: MuSpacing.space3,
            ),
            child: Row(
              children: [
                for (final s in sorts) ...[
                  MuFilterChip(
                    label: sortLabel(s),
                    selected: sort == s,
                    onTap: () => onSort(s),
                  ),
                  const SizedBox(width: MuSpacing.space2),
                ],
              ],
            ),
          ),
          Expanded(child: body),
        ],
      ),
    );
  }
}

Widget _list<T>({
  required BuildContext context,
  required AsyncValue<RegionListView<T>> state,
  required Future<void> Function() refresh,
  required VoidCallback retry,
  required Future<void> Function() loadMore,
  required String noun,
  required Widget Function(T item, int index, int length) row,
}) {
  final mu = context.mu;
  return state.when(
    skipError: true,
    skipLoadingOnReload: true,
    loading: () => const Center(child: MuDotsLoader()),
    error: (e, _) => ErrorRetryView(error: e, onRetry: retry),
    data: (view) {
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
              view.count == 1 ? '1 $noun' : '${view.count} ${noun}s',
              style: mu.text.caption,
            ),
          ),
        ],
        onLoadMore: loadMore,
        itemBuilder: (_, item, i) => row(item, i, items.length),
      );
    },
  );
}

/// The region's students, ranked by karma; each opens their profile.
class RegionStudentsScreen extends ConsumerStatefulWidget {
  const RegionStudentsScreen({required this.kind, super.key});

  final RegionKind kind;

  @override
  ConsumerState<RegionStudentsScreen> createState() =>
      _RegionStudentsScreenState();
}

class _RegionStudentsScreenState extends ConsumerState<RegionStudentsScreen> {
  final _search = TextEditingController();
  late final _debouncer = SearchDebouncer((q) {
    if (mounted) setState(() => _query = q);
  });
  String _query = '';
  RegionStudentSort _sort = RegionStudentSort.karma;

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = regionStudentsProvider((
      kind: widget.kind,
      search: _query,
      sort: _sort,
    ));
    final state = ref.watch(provider);
    return _ListFrame<RegionStudentSort>(
      title: 'Students',
      // The backend searches names and levels, not muIDs.
      hint: 'Search by name',
      search: _search,
      onSearch: _debouncer.onChanged,
      sorts: RegionStudentSort.values,
      sort: _sort,
      sortLabel: (s) => s.label,
      onSort: (s) => setState(() => _sort = s),
      body: _list<RegionStudent>(
        context: context,
        state: state,
        refresh: () => ref.refresh(provider.future),
        retry: () => ref.invalidate(provider),
        loadMore: ref.read(provider.notifier).loadMore,
        noun: 'student',
        row: (s, i, length) => MuFeedRow(
          leading: MuRankDisc(s.rank),
          leadingLabel: s.rank == null ? null : 'Rank ${s.rank}',
          subject: s.fullName.isEmpty ? s.muid : s.fullName,
          time: [
            s.muid,
            if (s.level.isNotEmpty) levelLabel(s.level),
          ].join(' · '),
          trailing: MuFeedAmount(muGrouped(s.karma)),
          divider: i < length - 1,
          onTap: s.muid.isEmpty
              ? null
              : () => context.push(RoutePaths.publicProfilePath(s.muid)),
        ),
      ),
    );
  }
}

/// The region's colleges with their level and Campus Lead; each opens the
/// college's page.
class RegionCollegesScreen extends ConsumerStatefulWidget {
  const RegionCollegesScreen({required this.kind, super.key});

  final RegionKind kind;

  @override
  ConsumerState<RegionCollegesScreen> createState() =>
      _RegionCollegesScreenState();
}

class _RegionCollegesScreenState extends ConsumerState<RegionCollegesScreen> {
  final _search = TextEditingController();
  late final _debouncer = SearchDebouncer((q) {
    if (mounted) setState(() => _query = q);
  });
  String _query = '';
  RegionCollegeSort _sort = RegionCollegeSort.name;

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = regionCollegesProvider((
      kind: widget.kind,
      search: _query,
      sort: _sort,
    ));
    final state = ref.watch(provider);
    return _ListFrame<RegionCollegeSort>(
      title: 'Colleges',
      hint: 'Search by name or code',
      search: _search,
      onSearch: _debouncer.onChanged,
      sorts: RegionCollegeSort.values,
      sort: _sort,
      sortLabel: (s) => s.label,
      onSort: (s) => setState(() => _sort = s),
      body: _list<RegionCollege>(
        context: context,
        state: state,
        refresh: () => ref.refresh(provider.future),
        retry: () => ref.invalidate(provider),
        loadMore: ref.read(provider.notifier).loadMore,
        noun: 'college',
        row: (c, i, length) => MuFeedRow(
          leading: MuCampusSeal(code: c.code, size: MuSizes.avatarMd),
          subject: c.title,
          time: [
            if (c.code.isNotEmpty) c.code,
            if (c.level != null) 'Level ${c.level}',
            if (c.lead == null) 'No Campus Lead' else 'Lead: ${c.lead}',
          ].join(' · '),
          divider: i < length - 1,
          onTap: c.id.isEmpty
              ? null
              : () => context.push(RoutePaths.publicCampusPath(c.id)),
        ),
      ),
    );
  }
}
