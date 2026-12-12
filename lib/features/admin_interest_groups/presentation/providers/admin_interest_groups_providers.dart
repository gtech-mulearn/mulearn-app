import 'package:mulearn_app/core/network/paged_reload.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/admin_interest_groups/data/admin_interest_groups_repository_provider.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/entities/admin_interest_group.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/entities/interest_group_changes.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/repositories/admin_interest_groups_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'admin_interest_groups_providers.g.dart';

/// The Interest Groups matching a search, page by page, with the total the
/// backend reports.
typedef AdminIgListView = ({PagedState<AdminInterestGroup> paged, int count});

@Riverpod(retry: noRetry)
class AdminInterestGroupsController extends _$AdminInterestGroupsController {
  int _pageIndex = 1;
  Future<void>? _inFlight;

  /// Bumped by every load from page 1, so a page asked for before it can't
  /// land on the fresh list.
  int _generation = 0;

  @override
  Future<AdminIgListView> build(String search) async {
    ref.keepRecent();
    _pageIndex = 1;
    _inFlight = null;
    _generation++;
    final page = await ref
        .watch(adminInterestGroupsRepositoryProvider)
        .list(pageIndex: 1, search: search);
    return (
      paged: PagedState(items: page.items, hasMore: page.hasNext),
      count: page.count,
    );
  }

  Future<void> loadMore() =>
      _inFlight ??= _loadNextPage().whenComplete(() => _inFlight = null);

  /// A reload dropped the page on its way: see [rowsAfterDroppedPage].
  Future<void> _afterDroppedPage() async {
    final rows = await rowsAfterDroppedPage(
      future,
      () => ref.mounted ? state : null,
    );
    if (rows != null && ref.mounted) state = AsyncData(rows);
  }

  Future<void> _loadNextPage() async {
    final current = state.value;
    // Not while page 1 (re)loads: the rows held are about to be replaced.
    if (state.isLoading || current == null || !current.paged.hasMore) {
      return;
    }
    final generation = _generation;
    state = AsyncData((
      paged: current.paged.copyWith(isLoadingMore: true, loadMoreError: null),
      count: current.count,
    ));
    final next = _pageIndex + 1;
    try {
      final page = await ref
          .read(adminInterestGroupsRepositoryProvider)
          .list(pageIndex: next, search: search);
      if (!ref.mounted) return;
      if (generation != _generation) return await _afterDroppedPage();
      _pageIndex = next;
      state = AsyncData((
        paged: PagedState(
          items: mergeUniqueBy(current.paged.items, page.items, (g) => g.id),
          hasMore: page.hasNext,
        ),
        count: page.count,
      ));
    } on Object catch (e, st) {
      appLogger.w(
        'Loading more interest groups failed',
        error: e,
        stackTrace: st,
      );
      if (!ref.mounted) return;
      if (generation != _generation) return _afterDroppedPage();
      state = AsyncData((
        paged: current.paged.copyWith(isLoadingMore: false, loadMoreError: e),
        count: current.count,
      ));
    }
  }
}

/// One Interest Group, fresh from the backend.
@Riverpod(retry: noRetry)
Future<AdminInterestGroup> adminInterestGroup(Ref ref, String id) =>
    ref.watch(adminInterestGroupsRepositoryProvider).get(id);

/// Saving, activating and deactivating. Each reloads the group's page and
/// the list afterwards, after a refusal too: the usual cause is that
/// someone else changed it first.
@riverpod
class AdminInterestGroupActions extends _$AdminInterestGroupActions {
  @override
  void build() {}

  Future<void> save(String id, InterestGroupChanges changes) =>
      _run(id, (r) => r.update(id, changes));

  Future<String> activate(String id) => _run(id, (r) => r.activate(id));

  Future<String> deactivate(String id) => _run(id, (r) => r.deactivate(id));

  Future<T> _run<T>(
    String id,
    Future<T> Function(AdminInterestGroupsRepository r) action,
  ) async {
    final link = ref.keepAlive();
    try {
      return await action(ref.read(adminInterestGroupsRepositoryProvider));
    } finally {
      ref
        ..invalidate(adminInterestGroupProvider(id))
        ..invalidate(adminInterestGroupsControllerProvider);
      link.close();
    }
  }
}
