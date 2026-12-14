import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/single_flight.dart';
import 'package:mulearn_app/features/team/domain/entities/announcement.dart';
import 'package:mulearn_app/features/team/domain/entities/announcement_filter.dart';
import 'package:mulearn_app/features/team/domain/repositories/team_repository.dart';
import 'package:mulearn_app/features/team/presentation/providers/team_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'announcements_controller.g.dart';

/// The loaded announcements and the backend's total (`count`), which can be
/// more than what has loaded.
typedef AnnouncementsState = ({PagedState<Announcement> page, int total});

/// The announcements list's search and filters. A change reloads the list
/// from page 1.
@riverpod
class AnnouncementsFilter extends _$AnnouncementsFilter {
  @override
  AnnouncementFilter build() => noAnnouncementFilter;

  void set(AnnouncementFilter filter) {
    if (filter != state) state = filter;
  }
}

/// Announcements, page by page, narrowed by [AnnouncementsFilter]. Loads on
/// open, on pull-to-refresh and on
/// scroll-to-end; nothing polls. An edit or a delete changes the loaded rows
/// in place, so later pages stay loaded; a send or a delete-all is followed
/// by a refresh of the first page. When the page refetched after a delete
/// doesn't make it onto the list, the next scroll reloads from page 1.
@Riverpod(retry: noRetry)
class AnnouncementsController extends _$AnnouncementsController {
  int _page = 1;

  /// The filter this list was loaded with; every page asks with it.
  AnnouncementFilter _filter = noAnnouncementFilter;
  final _inFlight = SingleFlight();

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

  /// Set when the page refetched after a delete didn't make it onto the
  /// list (it failed, or a newer load dropped it), so a row that moved up a
  /// page may be missing. The next page load then reloads the list from
  /// page 1 instead, and only a page 1 that replaces the rows clears it.
  bool _reloadFromStart = false;

  /// Bumped whenever the rows are replaced by a fresh page 1. A refill that
  /// didn't land only matters if this hasn't moved since it started.
  int _replacements = 0;

  @override
  Future<AnnouncementsState> build() async {
    _page = 1;
    _reloadFromStart = false;
    _replacements++;
    _inFlight.reset();
    _generation++;
    _deleted.clear();
    _filter = ref.watch(announcementsFilterProvider);
    final page = await ref
        .watch(teamRepositoryProvider)
        .announcements(1, filter: _filter);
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
    final page = await ref
        .read(teamRepositoryProvider)
        .announcements(1, filter: _filter);
    if (!ref.mounted || generation != _generation || token != _refreshToken) {
      return;
    }
    _replaceWith(page);
  }

  /// Puts [page] (a fresh page 1) in place of every loaded row.
  void _replaceWith(AnnouncementPage page) {
    // A page asked for while page 1 loaded counted from the old list: drop
    // it.
    _generation++;
    _replacements++;
    _page = 1;
    _reloadFromStart = false;
    // The server had applied every delete confirmed before page 1 was asked
    // for, and one confirmed since would have dropped this reply (the
    // refresh token).
    _deleted.clear();
    state = AsyncData(_fromPage(page));
  }

  /// Loads the next page, or retries it after a failure. After a refill
  /// that didn't land, reloads from page 1 instead. Calls made while a page
  /// is in flight share that request.
  Future<void> loadMore() => _inFlight.run(_loadNextPage);

  Future<void> _loadNextPage() async {
    final current = state.value;
    if (current == null || !current.page.hasMore) return;
    state = AsyncData((
      page: current.page.copyWith(isLoadingMore: true, loadMoreError: null),
      total: current.total,
    ));
    if (_reloadFromStart) return _reloadFirstPage();
    final generation = _generation;
    final next = _page + 1;
    try {
      final page = await ref
          .read(teamRepositoryProvider)
          .announcements(next, filter: _filter);
      if (!_stillCurrent(generation)) return;
      _page = next;
      _mergePage(page);
    } on Object catch (e, st) {
      appLogger.w(
        'Loading more announcements failed',
        error: e,
        stackTrace: st,
      );
      _showLoadMoreError(generation, e);
    }
  }

  /// Reloads the list from page 1 after a refill that didn't land, the way
  /// [refresh] does: a page or refill already on its way is dropped, and an
  /// edit or delete made meanwhile drops this reply instead (the list stays
  /// open, so the next scroll reloads again). Only a reply that replaces the
  /// rows clears [_reloadFromStart]; a failure shows the footer's retry.
  Future<void> _reloadFirstPage() async {
    final generation = ++_generation;
    final token = _refreshToken;
    try {
      final page = await ref
          .read(teamRepositoryProvider)
          .announcements(1, filter: _filter);
      if (!_stillCurrent(generation)) return;
      if (token != _refreshToken) {
        _stopLoadingMore();
        return;
      }
      _replaceWith(page);
    } on Object catch (e, st) {
      appLogger.w(
        'Reloading announcements from the first page failed',
        error: e,
        stackTrace: st,
      );
      _showLoadMoreError(generation, e);
    }
  }

  void _showLoadMoreError(int generation, Object error) {
    if (!_stillCurrent(generation)) return;
    // The latest rows, not the ones from before the request: an edit or
    // delete made meanwhile stays.
    final latest = state.value!;
    state = AsyncData((
      page: latest.page.copyWith(isLoadingMore: false, loadMoreError: error),
      total: latest.total,
    ));
  }

  void _stopLoadingMore() {
    final latest = state.value;
    if (latest == null || !latest.page.isLoadingMore) return;
    state = AsyncData((
      page: latest.page.copyWith(isLoadingMore: false),
      total: latest.total,
    ));
  }

  /// Whether a reply started in [generation] may still be applied. When not,
  /// the loading flag it set is cleared from whatever is shown now.
  bool _stillCurrent(int generation) {
    if (!ref.mounted) return false;
    final latest = state.value;
    if (latest == null) return false;
    if (generation == _generation) return true;
    _stopLoadingMore();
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
        // An owed reload keeps the list open, so the next scroll reloads
        // even after the last page has loaded.
        hasMore: page.hasNext || _reloadFromStart,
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
  /// row that moved onto it would otherwise never be shown. If that refill
  /// doesn't make it onto the list, the next scroll reloads from page 1.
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
    final replacements = _replacements;
    try {
      final page = await ref
          .read(teamRepositoryProvider)
          .announcements(_page, filter: _filter);
      if (_stillCurrent(generation)) {
        // Leaves a reload owed for an earlier refill in place.
        _mergePage(page);
        return;
      }
    } on Object catch (e, st) {
      appLogger.w(
        'Refilling announcements after a delete failed',
        error: e,
        stackTrace: st,
      );
    }
    // The refill didn't land: it failed, or a refresh or reload started
    // meanwhile dropped it (and may fail too). Unless fresh rows replaced
    // the list since it started, a row that moved up a page may be missing.
    if (replacements == _replacements) _reloadNextTime();
  }

  /// Makes the next page load reload the list from page 1, reopening the
  /// list if the last page had already loaded.
  void _reloadNextTime() {
    _reloadFromStart = true;
    final latest = ref.mounted ? state.value : null;
    if (latest != null && !latest.page.hasMore) {
      state = AsyncData((
        page: latest.page.copyWith(hasMore: true),
        total: latest.total,
      ));
    }
  }

  /// Deletes every announcement, including the ones the system created.
  /// Once the server confirms, the list is emptied here and now, so a failed
  /// refresh afterwards can't leave deleted rows on screen to edit.
  Future<void> deleteAll() => _mutate((repository) async {
    await repository.deleteAllAnnouncements();
    if (!ref.mounted) return null;
    _generation++;
    _replacements++;
    _refreshToken++;
    _page = 1;
    _reloadFromStart = false;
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
