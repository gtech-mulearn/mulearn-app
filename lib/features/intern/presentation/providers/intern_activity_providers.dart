import 'dart:async';

import 'package:mulearn_app/core/network/merged_pages.dart';
import 'package:mulearn_app/core/network/paged_rows.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/intern/domain/entities/activity_kind.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_activity.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_tasks_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reviews_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheets_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'intern_activity_providers.g.dart';

/// One of the lists that the activity is put together from: the rows it has,
/// null before there are any, whether those are its latest, and its latest.
typedef _Part = ({
  PagedState<InternActivity>? rows,
  bool isUpToDate,
  Future<PagedState<InternActivity>> latest,
});

/// What the intern logged, sent and handed in, newest first: everything, or
/// only one [kind]. It is put together from the lists of each kind, so
/// whatever changes one of those changes it, too, also while one loads again
/// or couldn't.
///
/// To wait for a reload, use [whenLoaded]: its future can end before all lists
/// are there, with the rows they had.
@Riverpod(retry: noRetry)
class InternActivityController extends _$InternActivityController {
  @override
  FutureOr<MergedPages<InternActivity>> build(ActivityKind? kind) {
    final parts = [for (final kind in _kinds) _partOf(kind)];
    final rows = [for (final part in parts) ?part.rows];
    if (rows.length == parts.length) {
      final merged = _merge(rows);
      // A page that comes in, or a row that changes, isn't a moment of
      // loading.
      if (parts.every((part) => part.isUpToDate)) return merged;
      // The rows stay until the latest are there, with what a row's own page
      // found out about it meanwhile.
      state = AsyncData(merged);
      state = const AsyncLoading();
    }
    return Future.wait([
      for (final part in parts) part.latest,
    ], eagerError: true).then(_merge);
  }

  List<ActivityKind> get _kinds => switch (kind) {
    null => ActivityKind.values,
    final kind => [kind],
  };

  static MergedPages<InternActivity> _merge(
    List<PagedState<InternActivity>> lists,
  ) => mergePages(lists, InternActivity.newestFirst);

  _Part _partOf(ActivityKind kind) => switch (kind) {
    ActivityKind.timesheet => _as(
      InternActivity.timesheet,
      ref.watch(internTimesheetsControllerProvider),
      ref.watch(internTimesheetsControllerProvider.future),
    ),
    ActivityKind.review => _as(
      InternActivity.review,
      ref.watch(internReviewsControllerProvider),
      ref.watch(internReviewsControllerProvider.future),
    ),
    ActivityKind.task => _as(
      // One that is still the intern's move isn't something they did.
      (task) => task.isOpen ? null : InternActivity.task(task),
      ref.watch(allInternTasksProvider),
      ref.watch(allInternTasksProvider.future),
    ),
  };

  /// A list as [activity], without the rows that are none: as it is [now],
  /// and once it has [loaded].
  static _Part _as<T>(
    InternActivity? Function(T row) activity,
    AsyncValue<PagedRows<T>> now,
    Future<PagedRows<T>> loaded,
  ) {
    PagedState<InternActivity> convert(PagedRows<T> list) => PagedState(
      items: [for (final row in list.paged.items) ?activity(row)],
      hasMore: list.paged.hasMore,
      isLoadingMore: list.paged.isLoadingMore,
      loadMoreError: list.paged.loadMoreError,
    );
    return (
      rows: switch (now.value) {
        final list? => convert(list),
        null => null,
      },
      isUpToDate: !now.isLoading && !now.hasError,
      latest: loaded.then(convert),
    );
  }

  /// Loads more of the list that ends first. When one couldn't be loaded
  /// again, that comes before it: the rows can't go on without it.
  Future<void> loadMore() async {
    if (state.isLoading) return;
    if (state.hasError) return reload().ignore();
    final next = state.value?.next;
    if (next == null) return;
    await switch (_kinds[next]) {
      ActivityKind.timesheet =>
        ref.read(internTimesheetsControllerProvider.notifier).loadMore(),
      ActivityKind.review =>
        ref.read(internReviewsControllerProvider.notifier).loadMore(),
      ActivityKind.task => ref.read(allInternTasksProvider.notifier).loadMore(),
    };
  }

  /// Loads its lists again.
  Future<void> reload() {
    for (final kind in _kinds) {
      ref.invalidate(switch (kind) {
        ActivityKind.timesheet => internTimesheetsControllerProvider,
        ActivityKind.review => internReviewsControllerProvider,
        ActivityKind.task => allInternTasksProvider,
      });
    }
    return whenLoaded();
  }

  /// Ends when all its lists are there, and fails if one can't be loaded.
  Future<void> whenLoaded() => Future.wait<void>([
    for (final kind in _kinds)
      ref.read(switch (kind) {
        ActivityKind.timesheet => internTimesheetsControllerProvider.future,
        ActivityKind.review => internReviewsControllerProvider.future,
        ActivityKind.task => allInternTasksProvider.future,
      }),
  ]);
}
