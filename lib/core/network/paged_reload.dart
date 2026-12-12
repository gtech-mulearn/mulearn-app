import 'package:mulearn_app/core/network/paging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// For a paged list's `build`, called before it first waits.
///
/// A reload drops a page that was on its way when it started: the page
/// belongs to the rows from before, so it is let go of when it lands. The
/// rows [shown] while the list reloads stop waiting for it here. Otherwise
/// a reload that failed would keep them waiting for good, and the list
/// could never load more. This way the failed reload keeps them with its
/// error, which a screen can still show.
///
/// [AsyncLoading] keeps the rows it is [set] over, so they go in first.
/// Both land before `build` waits: the list's listeners hear only that it
/// reloads, and its `future` waits for the reload.
void stopWaitingForDroppedPage<T>(
  AsyncValue<({PagedState<T> paged, int count})> shown,
  void Function(AsyncValue<({PagedState<T> paged, int count})> state) set,
) {
  if (shown.value case final rows? when rows.paged.isLoadingMore) {
    set(
      AsyncData((
        paged: rows.paged.copyWith(isLoadingMore: false),
        count: rows.count,
      )),
    );
    set(const AsyncLoading());
  }
}
