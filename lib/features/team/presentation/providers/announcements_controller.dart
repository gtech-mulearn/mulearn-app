import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/team/domain/entities/announcement.dart';
import 'package:mulearn_app/features/team/domain/repositories/team_repository.dart';
import 'package:mulearn_app/features/team/presentation/providers/team_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'announcements_controller.g.dart';

/// The loaded announcements and the backend's total (`count`), which can be
/// more than what has loaded.
typedef AnnouncementsState = ({PagedState<Announcement> page, int total});

/// Announcements, page by page. Loads on open, on pull-to-refresh and on
/// scroll-to-end; nothing polls. An edit or a delete changes the loaded rows
/// in place, so later pages stay loaded; a send or a delete-all is followed
/// by a refresh of the first page.
@Riverpod(retry: noRetry)
class AnnouncementsController extends _$AnnouncementsController {
  int _page = 1;
  Future<void>? _inFlight;

  /// Bumped by every (re)load from page 1. A page reply for an older
  /// generation is dropped, so it can't put back what a refresh replaced.
  int _generation = 0;

  /// Bumped by every refresh and every write. A refresh reply replaces all
  /// rows, so one started before an edit or delete must not land after it.
  /// (Page replies merge into the rows shown now and skip deleted ids, so
  /// writes don't need to drop them.)
  int _refreshToken = 0;

  /// Deleted since the last load from page 1: a page reply that was already
  /// on its way must not bring them back.
  final _deleted = <String>{};

  /// The page whose refill after a delete failed: the next page load fetches
  /// it again first (whatever loaded meanwhile), or the row that moved onto
  /// it would be skipped.
  int? _refillPage;

  @override
  Future<AnnouncementsState> build() async {
    _page = 1;
    _refillPage = null;
    _inFlight = null;
    _generation++;
    _deleted.clear();
    final page = await ref.watch(teamRepositoryProvider).announcements(1);
    return _fromPage(page);
  }

  AnnouncementsState _fromPage(AnnouncementPage page) => (
    page: PagedState(items: page.items, hasMore: page.hasNext),
    total: page.total,
  );

  /// Refetches page 1. On failure the loaded items stay and the error is
  /// rethrown (pull-to-refresh shows it as a toast).
  Future<void> refresh() async {
    final generation = ++_generation;
    final token = ++_refreshToken;
    final page = await ref.read(teamRepositoryProvider).announcements(1);
    if (!ref.mounted || generation != _generation || token != _refreshToken) {
      return;
    }
    // A page asked for while this ran counted from the old list: drop it.
    _generation++;
    _page = 1;
    _refillPage = null;
    _deleted.clear();
    state = AsyncData(_fromPage(page));
  }

  /// Loads the next page, or retries it after a failure. Calls made while a
  /// page is in flight share that request.
  Future<void> loadMore() =>
      _inFlight ??= _loadNextPage().whenComplete(() => _inFlight = null);

  Future<void> _loadNextPage() async {
    final current = state.value;
    if (current == null || !current.page.hasMore) return;
    state = AsyncData((
      page: current.page.copyWith(isLoadingMore: true, loadMoreError: null),
      total: current.total,
    ));
    final generation = _generation;
    final refill = _refillPage;
    final next = refill ?? _page + 1;
    try {
      final page = await ref.read(teamRepositoryProvider).announcements(next);
      if (!_stillCurrent(generation)) return;
      if (refill == null) {
        _page = next;
      } else if (_refillPage == refill) {
        _refillPage = null;
      }
      _mergePage(page);
    } on Object catch (e, st) {
      appLogger.w(
        'Loading more announcements failed',
        error: e,
        stackTrace: st,
      );
      if (!_stillCurrent(generation)) return;
      // The latest rows, not the ones from before the request: an edit or
      // delete made meanwhile stays.
      final latest = state.value!;
      state = AsyncData((
        page: latest.page.copyWith(isLoadingMore: false, loadMoreError: e),
        total: latest.total,
      ));
    }
  }

  /// Whether a reply started in [generation] may still be applied. When not,
  /// the loading flag it set is cleared from whatever is shown now.
  bool _stillCurrent(int generation) {
    if (!ref.mounted) return false;
    final latest = state.value;
    if (latest == null) return false;
    if (generation == _generation) return true;
    if (latest.page.isLoadingMore) {
      state = AsyncData((
        page: latest.page.copyWith(isLoadingMore: false),
        total: latest.total,
      ));
    }
    return false;
  }

  /// Adds [page]'s rows after the ones shown now (edits and deletes made
  /// while it was loading are kept).
  void _mergePage(AnnouncementPage page) {
    final latest = state.value!;
    state = AsyncData((
      page: PagedState(
        items: mergeUniqueBy(latest.page.items, [
          for (final a in page.items)
            if (!_deleted.contains(a.id)) a,
        ], (a) => a.id),
        // A pending refill keeps the list open, so the next scroll retries
        // it even after the last page has loaded.
        hasMore: page.hasNext || _refillPage != null,
      ),
      total: page.total,
    ));
  }

  /// Sends a new announcement to everyone. Rethrows the backend's error.
  Future<void> send({
    required String title,
    required String description,
    String? redirectUrl,
    int? expiresInDays,
  }) => _mutate(
    (repository) => repository.sendToEveryone(
      title: title,
      description: description,
      redirectUrl: redirectUrl,
      expiresInDays: expiresInDays,
    ),
  );

  /// Sends only the fields that are not null (the screen passes what changed)
  /// and puts the saved announcement in place of the loaded row, so a row
  /// on a later page stays loaded. Named `edit` because a Notifier already
  /// has an `update`.
  Future<void> edit(
    String id, {
    String? title,
    String? description,
    String? url,
    DateTime? expiresAt,
  }) async {
    final link = ref.keepAlive();
    try {
      final saved = await ref
          .read(teamRepositoryProvider)
          .updateAnnouncement(
            id,
            title: title,
            description: description,
            url: url,
            expiresAt: expiresAt,
          );
      // A refresh started before this edit would bring the old title back.
      _refreshToken++;
      _replaceLocally(
        (items) => [
          for (final a in items)
            if (a.id == id) saved else a,
        ],
      );
    } finally {
      link.close();
    }
  }

  /// Deletes one announcement and drops its row and one from the total
  /// locally; the loaded pages stay as they are. The server's numbered
  /// pages shift up by one, so the last loaded page is fetched again: the
  /// row that moved onto it would otherwise never be shown.
  Future<void> delete(String id) async {
    final link = ref.keepAlive();
    try {
      await ref.read(teamRepositoryProvider).deleteAnnouncement(id);
      _deleted.add(id);
      // A refresh started before this delete would bring the row back.
      _refreshToken++;
      final had = state.value?.page.items.any((a) => a.id == id) ?? false;
      _replaceLocally(
        (items) => [
          for (final a in items)
            if (a.id != id) a,
        ],
        totalDelta: had ? -1 : 0,
      );
      await _refillAfterDelete();
    } finally {
      link.close();
    }
  }

  Future<void> _refillAfterDelete() async {
    final current = state.value;
    if (current == null || !current.page.hasMore) return;
    final generation = _generation;
    final refilling = _page;
    try {
      final page = await ref
          .read(teamRepositoryProvider)
          .announcements(refilling);
      if (!_stillCurrent(generation)) return;
      if (_refillPage == refilling) _refillPage = null;
      _mergePage(page);
    } on Object catch (e, st) {
      // The delete went through; the next scroll fetches this page again.
      if (generation == _generation) {
        final pending = _refillPage;
        _refillPage = pending == null || refilling < pending
            ? refilling
            : pending;
        // The last page may have landed meanwhile: reopen the list so the
        // next scroll retries the refill.
        final latest = ref.mounted ? state.value : null;
        if (latest != null && !latest.page.hasMore) {
          state = AsyncData((
            page: latest.page.copyWith(hasMore: true),
            total: latest.total,
          ));
        }
      }
      appLogger.w(
        'Refilling announcements after a delete failed',
        error: e,
        stackTrace: st,
      );
    }
  }

  /// Deletes every announcement, including the ones the system created.
  /// Once the server confirms, the list is emptied here and now, so a failed
  /// refresh afterwards can't leave deleted rows on screen to edit.
  Future<void> deleteAll() => _mutate((repository) async {
    await repository.deleteAllAnnouncements();
    if (!ref.mounted) return null;
    _generation++;
    _refreshToken++;
    _page = 1;
    _refillPage = null;
    _deleted.clear();
    state = const AsyncData((
      page: PagedState(items: <Announcement>[], hasMore: false),
      total: 0,
    ));
    return null;
  });

  void _replaceLocally(
    List<Announcement> Function(List<Announcement> items) change, {
    int totalDelta = 0,
  }) {
    final current = state.value;
    if (current == null || !ref.mounted) return;
    state = AsyncData((
      page: current.page.copyWith(items: change(current.page.items)),
      total: current.total + totalDelta < 0 ? 0 : current.total + totalDelta,
    ));
  }

  /// Runs a write, then refreshes. Holds the provider open so closing the
  /// screen mid-request cannot drop the refresh. A failed refresh after a
  /// write that went through is logged, not reported as a failed write.
  Future<void> _mutate(
    Future<Object?> Function(TeamRepository repository) write,
  ) async {
    final link = ref.keepAlive();
    try {
      await write(ref.read(teamRepositoryProvider));
      try {
        await refresh();
      } on Object catch (e, st) {
        appLogger.w(
          'Refreshing announcements after a change failed',
          error: e,
          stackTrace: st,
        );
      }
    } finally {
      link.close();
    }
  }
}
