import 'dart:async';
import 'dart:math' as math;

import 'package:mulearn_app/core/admin/approval_paths.dart';
import 'package:mulearn_app/core/admin/approvals_count.dart';
import 'package:mulearn_app/core/network/paged_reload.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/single_flight.dart';
import 'package:mulearn_app/features/admin_approvals/data/admin_approvals_repository_provider.dart';
import 'package:mulearn_app/features/admin_approvals/domain/entities/approval_request.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'approval_list_controller.g.dart';

/// Rows per page in the inbox's lists.
const approvalPageSize = 20;

/// What the Approvals page searches for: '' for every request. Each list is
/// loaded for it apart (`approvalListControllerProvider(list, search: …)`),
/// so its rows and its count are the matches, and one search's rows never
/// show under another.
@riverpod
class ApprovalSearch extends _$ApprovalSearch {
  @override
  String build() => '';

  // A notifier's setter would read as a field; this is the page's action.
  // ignore: use_setters_to_change_properties
  void set(String query) => state = query.trim();
}

/// A list's rows so far, and how many wait in it.
typedef ApprovalListView = ({PagedState<ApprovalRequest> paged, int count});

/// One of the inbox's lists, page by page. A decision takes its row out
/// where it is, so an Admin working down the list keeps their place; a
/// refusal (usually someone else decided first) reloads the list.
@Riverpod(retry: noRetry)
class ApprovalListController extends _$ApprovalListController {
  /// Requests decided here since the list loaded: a page fetched before the
  /// server let go of one must not bring it back.
  final _decided = <String>{};
  int _lastPage = 1;
  bool _stalled = false;
  final _inFlight = SingleFlight();

  /// Bumped by every load from page 1, so a page asked for before it can't
  /// land on the fresh list.
  int _generation = 0;

  /// Decisions on their way. Pages and decisions take turns: a decision
  /// moves the rows after it up a place once the server takes it, so a
  /// page asked for meanwhile could start a row late and skip one.
  int _deciding = 0;
  Completer<void>? _decisionsIn;

  @override
  Future<ApprovalListView> build(
    ApprovalList list, {
    String search = '',
  }) async {
    _decided.clear();
    _lastPage = 1;
    _stalled = false;
    _inFlight.reset();
    _generation++;
    stopWaitingForDroppedPage(state, (rows) => state = rows);
    final page = await ref
        .watch(adminApprovalsRepositoryProvider)
        .page(list, pageIndex: 1, perPage: approvalPageSize, search: search);
    // A decision that went out before this load can land while page 1 is
    // on its way, and page 1 may have been read before the server let go of
    // the request: it stays out, as a decision takes its row out anywhere.
    final items = [
      for (final r in page.items)
        if (!_decided.contains(r.id)) r,
    ];
    return (
      paged: PagedState(items: items, hasMore: page.hasNext),
      count: math.max(0, page.count - (page.items.length - items.length)),
    );
  }

  Future<void> loadMore() => _inFlight.run(_loadNextPage);

  Future<void> _loadNextPage() async {
    final start = state.value;
    // Not while page 1 (re)loads: the rows held are about to be replaced.
    if (state.isLoading || start == null || !start.paged.hasMore) return;
    final generation = _generation;
    state = AsyncData((
      paged: start.paged.copyWith(isLoadingMore: true, loadMoreError: null),
      count: start.count,
    ));
    while (_deciding > 0) {
      await (_decisionsIn ??= Completer<void>()).future;
    }
    if (!ref.mounted || generation != _generation) return;
    final current = state.value ?? start;
    // The page holding the first row not shown yet, worked out from the
    // rows held rather than the pages loaded: every request decided here
    // has left the server's list, moving the rows after it up a place. If
    // that page brought nothing new last time (requests arriving at the top
    // push rows down), the one after it.
    var next = current.paged.items.length ~/ approvalPageSize + 1;
    if (_stalled) next = math.max(next, _lastPage + 1);
    try {
      final page = await ref
          .read(adminApprovalsRepositoryProvider)
          .page(
            list,
            pageIndex: next,
            perPage: approvalPageSize,
            search: search,
          );
      if (!ref.mounted || generation != _generation) return;
      final held = (state.value ?? current).paged.items;
      final items = mergeUniqueBy(held, [
        for (final r in page.items)
          if (!_decided.contains(r.id)) r,
      ], (r) => r.id);
      _stalled = items.length == held.length;
      _lastPage = next;
      state = AsyncData((
        paged: PagedState(items: items, hasMore: page.hasNext),
        count: page.count,
      ));
    } on Object catch (e, st) {
      appLogger.w(
        'Loading more approval requests failed',
        error: e,
        stackTrace: st,
      );
      if (!ref.mounted || generation != _generation) return;
      final latest = state.value ?? current;
      state = AsyncData((
        paged: latest.paged.copyWith(isLoadingMore: false, loadMoreError: e),
        count: latest.count,
      ));
    }
  }

  /// Sends [decision] on [request] and takes its row out. The counts on
  /// the chips, the Admin home and Home are brought up to date whatever
  /// happened. A page on its way lands first (see [_deciding]), and so does
  /// a reload: the decision takes its row out of the rows it brings.
  Future<void> decide(
    ApprovalRequest request,
    ApprovalDecision decision,
  ) async {
    final link = ref.keepAlive();
    // Taken before waiting: a reload lets go of [link], so by the time what
    // it waits for has landed the list may be gone (reloaded, then closed).
    // The decision still goes out, and the counts still update.
    final repository = ref.read(adminApprovalsRepositoryProvider);
    final container = ref.container;
    for (var landing = _landing(); landing != null; landing = _landing()) {
      await landing;
    }
    _deciding++;
    try {
      await repository.decide(request, decision);
      _decided.add(request.id);
      final current = ref.mounted ? state.value : null;
      if (current != null) {
        final items = [
          for (final r in current.paged.items)
            if (r.id != request.id) r,
        ];
        final removed = current.paged.items.length - items.length;
        state = AsyncData((
          paged: current.paged.copyWith(items: items),
          count: math.max(0, current.count - removed),
        ));
      }
    } on Object {
      if (ref.mounted) ref.invalidateSelf();
      rethrow;
    } finally {
      if (--_deciding == 0) {
        _decisionsIn?.complete();
        _decisionsIn = null;
      }
      // Recounts this list, and with it the queue's chip and the total
      // (approvalsWaitingProvider, on the Admin home and Home), which are
      // built on it. Invalidating the total itself would recount all ten.
      container.invalidate(approvalListCountProvider(list));
      // The search may have changed while this went out, and the list on
      // show for it may have loaded the request before the server let go
      // of it: that one reloads too.
      final shown = container.read(approvalSearchProvider);
      if (shown != search) {
        container.invalidate(
          approvalListControllerProvider(list, search: shown),
        );
      }
      link.close();
    }
  }

  /// What a decision waits for, if anything: a page on its way, or page 1
  /// reloading. One that fails doesn't stop the decision.
  Future<void>? _landing() {
    if (_inFlight.current case final page?) {
      return page.catchError((Object _) {});
    }
    if (!ref.mounted || !state.isLoading) return null;
    return future.then<void>((_) {}, onError: (Object _) {});
  }
}
