import 'package:flutter/foundation.dart' show protected;
import 'package:mulearn_app/core/network/paged_reload.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/single_flight.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// One page of a list, as a repository returns it: its rows, whether more
/// follow, and how many rows there are in all.
typedef PageOf<T> = ({List<T> items, bool hasNext, int count});

/// What a paged list shows: the rows loaded so far, and how many there are
/// in all.
typedef PagedRows<T> = ({PagedState<T> paged, int count});

/// A list that loads page by page: its `build` watches its repository and
/// returns [loadFirst], and the end of the list calls [loadMore].
///
/// A reload starts at the first page again and drops a page that was still
/// on its way. A page that fails keeps the rows, with the error in
/// [PagedState.loadMoreError] for a retry.
mixin PagedRowsNotifier<T>
    on AnyNotifier<AsyncValue<PagedRows<T>>, PagedRows<T>> {
  int _pageIndex = 1;
  final _inFlight = SingleFlight();

  /// Bumped by every load from page 1, so a page asked for before it can't
  /// land on the fresh list.
  int _generation = 0;

  /// Asks for one page; the first is 1.
  @protected
  Future<PageOf<T>> fetchPage(int pageIndex);

  /// What tells two rows apart. A row that a new one pushed onto the next
  /// page is shown once.
  @protected
  Object idOf(T row);

  @protected
  Future<PagedRows<T>> loadFirst() async {
    _pageIndex = 1;
    _inFlight.reset();
    _generation++;
    stopWaitingForDroppedPage(state, (rows) => state = rows);
    final page = await fetchPage(1);
    return (
      paged: PagedState(items: page.items, hasMore: page.hasNext),
      count: page.count,
    );
  }

  Future<void> loadMore() => _inFlight.run(_loadNextPage);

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
      final page = await fetchPage(next);
      if (!ref.mounted || generation != _generation) return;
      _pageIndex = next;
      // As they are now: one may have been replaced meanwhile.
      final rows = state.value ?? current;
      state = AsyncData((
        paged: PagedState(
          items: mergeUniqueBy(rows.paged.items, page.items, idOf),
          hasMore: page.hasNext,
        ),
        count: page.count,
      ));
    } on Object catch (e, st) {
      appLogger.w('$runtimeType: no next page', error: e, stackTrace: st);
      if (!ref.mounted || generation != _generation) return;
      final rows = state.value ?? current;
      state = AsyncData((
        paged: rows.paged.copyWith(isLoadingMore: false, loadMoreError: e),
        count: rows.count,
      ));
    }
  }

  /// Puts [row] in the place of the one with its id, for a row whose own
  /// page loaded or changed it since the list did.
  void replaceRow(T row) =>
      _edit(idOf(row), (rows, at) => [...rows]..[at] = row);

  /// Takes the row with [id] out: it no longer exists. Load the list again,
  /// too, if it has more pages: they all moved up by one.
  void removeRow(Object id) => _edit(id, (rows, at) => [...rows]..removeAt(at));

  /// Changes the rows where the one with [id] is, if it is there. A list that
  /// is loading again goes on doing so.
  void _edit(Object id, List<T> Function(List<T> rows, int at) change) {
    final current = state.value;
    if (current == null) return;
    final rows = current.paged.items;
    final at = rows.indexWhere((row) => idOf(row) == id);
    if (at < 0) return;
    final changed = change(rows, at);
    final reloads = state.isLoading;
    state = AsyncData((
      paged: current.paged.copyWith(items: changed),
      count: current.count - rows.length + changed.length,
    ));
    // Keeps the rows it is set over.
    if (reloads) state = const AsyncLoading();
  }
}
