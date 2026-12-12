import 'package:mulearn_app/core/network/paging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// For a paged list that reloaded while one of its pages was on its way:
/// that page is dropped when it lands, as it belongs to the rows from
/// before. A reload that fails keeps those rows on screen, still waiting
/// for the dropped page, so the list could never load more.
///
/// Waits for [reload] (the list's `future`) and, if it failed, returns the
/// rows [shown] then holds, no longer waiting, for the list to set as data
/// (as loading more after a failed reload does). The failure has reached
/// whoever reloaded already; setting it again would report it twice. Null
/// when nothing needs changing.
Future<({PagedState<T> paged, int count})?> rowsAfterDroppedPage<T>(
  Future<Object?> reload,
  AsyncValue<({PagedState<T> paged, int count})>? Function() shown,
) async {
  try {
    await reload;
  } on Object {
    if (shown() case AsyncError(
      value: final rows?,
    ) when rows.paged.isLoadingMore) {
      return (
        paged: rows.paged.copyWith(isLoadingMore: false),
        count: rows.count,
      );
    }
  }
  return null;
}
