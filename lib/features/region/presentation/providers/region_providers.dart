import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/single_flight.dart';
import 'package:mulearn_app/features/region/data/region_repository.dart';
import 'package:mulearn_app/features/region/domain/region.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'region_providers.g.dart';

@Riverpod(retry: noRetry)
Future<RegionDetails> regionDetails(Ref ref, RegionKind kind) =>
    ref.watch(regionRepositoryProvider).getDetails(kind);

@Riverpod(retry: noRetry)
Future<List<RegionTop>> regionTop(Ref ref, RegionKind kind) =>
    ref.watch(regionRepositoryProvider).getTop(kind);

@Riverpod(retry: noRetry)
Future<List<RegionLevel>> regionLevels(Ref ref, RegionKind kind) =>
    ref.watch(regionRepositoryProvider).getLevels(kind);

/// A paged list with the total the backend reports.
typedef RegionListView<T> = ({PagedState<T> paged, int count});

typedef RegionStudentQuery = ({
  RegionKind kind,
  String search,
  RegionStudentSort sort,
});

typedef RegionCollegeQuery = ({
  RegionKind kind,
  String search,
  RegionCollegeSort sort,
});

/// Loads pages of a region list one after another; a failed "load more"
/// keeps what is shown.
mixin _Pager<T> {
  int _pageIndex = 1;
  final _inFlight = SingleFlight();

  Future<RegionPage<T>> fetch(int pageIndex);

  AsyncValue<RegionListView<T>> get current;
  set current(AsyncValue<RegionListView<T>> value);
  bool get alive;

  Future<RegionListView<T>> first() async {
    _pageIndex = 1;
    _inFlight.reset();
    final page = await fetch(1);
    return (
      paged: PagedState(items: page.items, hasMore: page.hasNext),
      count: page.count,
    );
  }

  Future<void> loadMore() => _inFlight.run(_next);

  Future<void> _next() async {
    final now = current.value;
    if (now == null || !now.paged.hasMore) return;
    current = AsyncData((
      paged: now.paged.copyWith(isLoadingMore: true, loadMoreError: null),
      count: now.count,
    ));
    final next = _pageIndex + 1;
    try {
      final page = await fetch(next);
      if (!alive) return;
      _pageIndex = next;
      current = AsyncData((
        paged: PagedState(
          items: [...now.paged.items, ...page.items],
          hasMore: page.hasNext,
        ),
        count: page.count,
      ));
    } on Object catch (e, st) {
      appLogger.w(
        'Loading more of a region list failed',
        error: e,
        stackTrace: st,
      );
      if (!alive) return;
      current = AsyncData((
        paged: now.paged.copyWith(isLoadingMore: false, loadMoreError: e),
        count: now.count,
      ));
    }
  }
}

@Riverpod(retry: noRetry)
class RegionStudents extends _$RegionStudents with _Pager<RegionStudent> {
  @override
  Future<RegionListView<RegionStudent>> build(RegionStudentQuery query) =>
      first();

  @override
  Future<RegionPage<RegionStudent>> fetch(int pageIndex) => ref
      .read(regionRepositoryProvider)
      .getStudents(
        query.kind,
        pageIndex: pageIndex,
        search: query.search,
        sort: query.sort,
      );

  @override
  AsyncValue<RegionListView<RegionStudent>> get current => state;
  @override
  set current(AsyncValue<RegionListView<RegionStudent>> value) => state = value;
  @override
  bool get alive => ref.mounted;
}

@Riverpod(retry: noRetry)
class RegionColleges extends _$RegionColleges with _Pager<RegionCollege> {
  @override
  Future<RegionListView<RegionCollege>> build(RegionCollegeQuery query) =>
      first();

  @override
  Future<RegionPage<RegionCollege>> fetch(int pageIndex) => ref
      .read(regionRepositoryProvider)
      .getColleges(
        query.kind,
        pageIndex: pageIndex,
        search: query.search,
        sort: query.sort,
      );

  @override
  AsyncValue<RegionListView<RegionCollege>> get current => state;
  @override
  set current(AsyncValue<RegionListView<RegionCollege>> value) => state = value;
  @override
  bool get alive => ref.mounted;
}
