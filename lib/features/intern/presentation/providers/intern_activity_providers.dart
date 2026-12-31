import 'dart:async';

import 'package:mulearn_app/core/network/merged_pages.dart';
import 'package:mulearn_app/core/network/paged_rows.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/intern/domain/entities/activity_kind.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_activity.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_filter.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_tasks_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reviews_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheets_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'intern_activity_providers.g.dart';

/// The tasks among the intern's activity.
final submittedTasksProvider = internTasksControllerProvider(
  const InternTaskFilter.submitted(),
);

/// What the intern logged, sent and handed in, newest first: everything, or
/// only one [kind]. It is put together from the lists of each kind, so
/// whatever changes one of those changes it, too.
@Riverpod(retry: noRetry)
class InternActivityController extends _$InternActivityController {
  @override
  FutureOr<MergedPages<InternActivity>> build(ActivityKind? kind) {
    final lists = [for (final kind in _kinds) _rowsOf(kind)];
    final loaded = lists.whereType<PagedState<InternActivity>>().toList();
    // At once when all of them are there: a page that comes in, or a row that
    // changes, isn't a moment of loading.
    if (loaded.length == lists.length) return _merge(loaded);
    return Future.wait([
      for (final rows in lists) Future.value(rows),
    ], eagerError: true).then(_merge);
  }

  List<ActivityKind> get _kinds => switch (kind) {
    null => ActivityKind.values,
    final kind => [kind],
  };

  static MergedPages<InternActivity> _merge(
    List<PagedState<InternActivity>> lists,
  ) => mergePages(lists, InternActivity.newestFirst);

  FutureOr<PagedState<InternActivity>> _rowsOf(ActivityKind kind) =>
      switch (kind) {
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
          InternActivity.task,
          ref.watch(submittedTasksProvider),
          ref.watch(submittedTasksProvider.future),
        ),
      };

  /// A list as [activity]: as it is [now], or once it has [loaded].
  static FutureOr<PagedState<InternActivity>> _as<T>(
    InternActivity Function(T row) activity,
    AsyncValue<PagedRows<T>> now,
    Future<PagedRows<T>> loaded,
  ) {
    PagedState<InternActivity> convert(PagedRows<T> list) => PagedState(
      items: [for (final row in list.paged.items) activity(row)],
      hasMore: list.paged.hasMore,
      isLoadingMore: list.paged.isLoadingMore,
      loadMoreError: list.paged.loadMoreError,
    );
    return switch (now) {
      AsyncData(isLoading: false, :final value) => convert(value),
      _ => loaded.then(convert),
    };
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
      ActivityKind.task => ref.read(submittedTasksProvider.notifier).loadMore(),
    };
  }

  /// Loads its lists again.
  Future<void> reload() => Future.wait<void>([
    for (final kind in _kinds)
      switch (kind) {
        ActivityKind.timesheet => ref.refresh(
          internTimesheetsControllerProvider.future,
        ),
        ActivityKind.review => ref.refresh(
          internReviewsControllerProvider.future,
        ),
        ActivityKind.task => ref.refresh(submittedTasksProvider.future),
      },
  ]);
}
