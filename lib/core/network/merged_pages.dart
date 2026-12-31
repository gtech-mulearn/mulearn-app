import 'package:flutter/foundation.dart' show mergeSort;
import 'package:mulearn_app/core/network/paging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// Several paged lists as one: its rows, and in `next` the place of the list
/// to load more of, null when all of them are complete.
///
/// `loaded` also has the rows that wait until `next` goes on. It is for a page
/// that shows the first few and never goes on.
typedef MergedPages<T> = ({PagedState<T> rows, List<T> loaded, int? next});

/// Puts [lists] together in the order of [compare]. Each of them is in that
/// order already, at least roughly.
///
/// What a list hasn't loaded yet belongs among the rows of the others. So
/// those after its last row wait until more of it is there, and the list
/// that ends first is the one to load more of.
MergedPages<T> mergePages<T>(List<PagedState<T>> lists, Comparator<T> compare) {
  final rows = [
    for (final (list, page) in lists.indexed)
      for (final item in page.items) (item: item, list: list),
  ];
  mergeSort(rows, compare: (a, b) => compare(a.item, b.item));

  int? next;
  var known = rows.length;
  for (final (list, page) in lists.indexed) {
    if (!page.hasMore) continue;
    // Without a row, it isn't known what can come before its first.
    final end = rows.lastIndexWhere((row) => row.list == list) + 1;
    if (next == null || end < known) (next, known) = (list, end);
  }
  final loaded = [for (final row in rows) row.item];
  final items = loaded.sublist(0, known);
  return (
    rows: next == null
        ? PagedState(items: items, hasMore: false)
        // It is loading, or couldn't, where that list is or couldn't.
        : lists[next].copyWith(items: items),
    loaded: loaded,
    next: next,
  );
}

/// For the end of a merged list.
extension HeldUpRows<T> on PagedState<T> {
  /// These rows while the lists they are from, together [lists], load again
  /// or couldn't. They can't go on without each of them, so if there are
  /// more, their end says so.
  PagedState<T> heldUpBy(AsyncValue<Object?> lists) => hasMore
      ? copyWith(
          isLoadingMore: isLoadingMore || lists.isLoading,
          loadMoreError: lists.error ?? loadMoreError,
        )
      : this;
}
