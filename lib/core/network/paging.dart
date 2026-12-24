import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'paging.freezed.dart';

/// What the backend says about the page it just returned.
@freezed
abstract class PageInfo with _$PageInfo {
  const factory PageInfo({
    required bool hasNext,
    required int totalPages,
    required int count,
  }) = _PageInfo;
}

/// The backend's main pagination convention, used by every endpoint built on
/// `CommonUtils.get_paginated_queryset` (`utils/utils.py:45-151`): the page is
/// chosen with `pageIndex` and `perPage` (a `page` parameter is ignored), and
/// the reply carries `{data, pagination: {count, totalPages, isNext, isPrev,
/// nextPage}}` under `response`.
abstract final class PageIndexPaging {
  const PageIndexPaging._();

  static const int defaultPerPage = 20;

  static Map<String, Object> query(
    int pageIndex, {
    int perPage = defaultPerPage,
  }) => {'pageIndex': pageIndex, 'perPage': perPage};

  static PageInfo parse(Map<String, dynamic>? pagination) => PageInfo(
    hasNext: pagination?['isNext'] as bool? ?? false,
    totalPages: pagination?['totalPages'] as int? ?? 1,
    count: pagination?['count'] as int? ?? 0,
  );
}

/// The notification feed's convention (`NotificationListView`,
/// `api/notification/notification_view.py`): `page` and `page_size` (default
/// 20, max 100) in, `{count, page, page_size, results}` under `response`
/// out. There is a next page while `page * page_size < count` (the
/// dashboard's rule in `use-notification.ts`).
abstract final class PagePaging {
  const PagePaging._();

  static const int defaultPageSize = 20;

  static Map<String, Object> query(
    int page, {
    int pageSize = defaultPageSize,
  }) => {'page': page, 'page_size': pageSize};

  static PageInfo parse(Map<String, dynamic> response) {
    final count = response['count'] as int? ?? 0;
    final page = response['page'] as int? ?? 1;
    final pageSize = response['page_size'] as int? ?? defaultPageSize;
    return PageInfo(
      hasNext: page * pageSize < count,
      totalPages: count == 0 ? 1 : (count / pageSize).ceil(),
      count: count,
    );
  }
}

/// A list built up page by page. A failed "load more" keeps [items] and
/// records [loadMoreError], so the screen can offer a retry instead of
/// replacing what the user already sees with an error.
@freezed
abstract class PagedState<T> with _$PagedState<T> {
  const factory PagedState({
    required List<T> items,
    required bool hasMore,
    @Default(false) bool isLoadingMore,
    Object? loadMoreError,
  }) = _PagedState<T>;
}

/// [current] followed by the items of [incoming] whose [key] isn't already
/// present. The first occurrence wins and order is preserved.
List<T> mergeUniqueBy<T, K>(
  List<T> current,
  List<T> incoming,
  K Function(T) key,
) {
  final seen = {for (final item in current) key(item)};
  return [
    ...current,
    for (final item in incoming)
      if (seen.add(key(item))) item,
  ];
}

/// What a paged list shows of [state]: the rows it holds and, once a reload
/// of its first page has failed, that failure where "load more" would be.
/// The rows kept from before stay. Null before anything has loaded.
///
/// Only for a controller whose `loadMore` loads the first page again after
/// such a failure (the learning circles list, the leaderboard boards):
/// with any other, the retry there would load a page counted from the rows
/// kept from before.
PagedState<T>? shownPaged<T>(AsyncValue<PagedState<T>> state) {
  final kept = state.value;
  if (kept == null || !state.hasError || state.isLoading) return kept;
  return kept.copyWith(isLoadingMore: false, loadMoreError: state.error);
}
