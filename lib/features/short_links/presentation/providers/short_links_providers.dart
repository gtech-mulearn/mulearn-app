import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/network/paged_reload.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/short_links/data/datasources/short_links_remote_datasource.dart';
import 'package:mulearn_app/features/short_links/data/repositories/short_links_repository_impl.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link_draft.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link_stats.dart';
import 'package:mulearn_app/features/short_links/domain/repositories/short_links_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'short_links_providers.g.dart';

@Riverpod(keepAlive: true)
ShortLinksRepository shortLinksRepository(Ref ref) => ShortLinksRepositoryImpl(
  ShortLinksRemoteDataSource(ref.watch(dioProvider)),
);

/// The short links matching a search, page by page, with the total the
/// backend reports.
typedef ShortLinksView = ({PagedState<ShortLink> paged, int count});

/// Every short link matching [search], newest first; more load as the list
/// scrolls.
@Riverpod(retry: noRetry)
class ShortLinksController extends _$ShortLinksController {
  int _pageIndex = 1;
  Future<void>? _inFlight;

  /// Bumped by every load from page 1, so a page asked for before it can't
  /// land on the fresh list.
  int _generation = 0;

  @override
  Future<ShortLinksView> build(String search) async {
    _pageIndex = 1;
    _inFlight = null;
    _generation++;
    final page = await ref
        .watch(shortLinksRepositoryProvider)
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
          .read(shortLinksRepositoryProvider)
          .list(pageIndex: next, search: search);
      if (!ref.mounted) return;
      if (generation != _generation) return await _afterDroppedPage();
      _pageIndex = next;
      state = AsyncData((
        paged: PagedState(
          items: mergeUniqueBy(current.paged.items, page.items, (l) => l.id),
          hasMore: page.hasNext,
        ),
        count: page.count,
      ));
    } on Object catch (e, st) {
      appLogger.w('Loading more short links failed', error: e, stackTrace: st);
      if (!ref.mounted) return;
      if (generation != _generation) return _afterDroppedPage();
      state = AsyncData((
        paged: current.paged.copyWith(isLoadingMore: false, loadMoreError: e),
        count: current.count,
      ));
    }
  }
}

/// Short link [id] and its clicks.
@Riverpod(retry: noRetry)
Future<ShortLinkStats> shortLinkStats(Ref ref, String id) =>
    ref.watch(shortLinksRepositoryProvider).stats(id);

/// Create, edit and delete. Each resolves to null once done, or to what
/// went wrong (an `ApiException`, with the backend's field errors), and on
/// success refreshes what it changed.
@riverpod
class ShortLinkActions extends _$ShortLinkActions {
  @override
  FutureOr<void> build() {}

  Future<Object?> create(ShortLinkDraft draft) =>
      _run((repo) => repo.create(draft));

  Future<Object?> edit(String id, ShortLinkDraft draft) =>
      _run((repo) => repo.update(id, draft), statsOf: id);

  /// The deleted link's page closes; its stats aren't reloaded (they would
  /// only answer "not found").
  Future<Object?> delete(String id) => _run((repo) => repo.delete(id));

  Future<Object?> _run(
    Future<void> Function(ShortLinksRepository repo) action, {
    String? statsOf,
  }) async {
    // Finish the refresh even if the sheet or page closes meanwhile.
    final link = ref.keepAlive();
    try {
      state = const AsyncLoading();
      final next = await AsyncValue.guard(() async {
        await action(ref.read(shortLinksRepositoryProvider));
        ref.invalidate(shortLinksControllerProvider);
        if (statsOf != null) ref.invalidate(shortLinkStatsProvider(statsOf));
      });
      if (ref.mounted) state = next;
      return next.error;
    } finally {
      link.close();
    }
  }
}
