import 'dart:async';
import 'dart:math' as math;

import 'package:mulearn_app/core/admin/approval_paths.dart';
import 'package:mulearn_app/core/admin/approvals_count.dart';
import 'package:mulearn_app/core/network/paged_reload.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/admin_approvals/data/admin_approvals_repository_provider.dart';
import 'package:mulearn_app/features/admin_approvals/domain/entities/approval_request.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'approval_list_controller.g.dart';

/// Rows per page in the inbox's lists.
const approvalPageSize = 20;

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
  Future<void>? _inFlight;

  /// Bumped by every load from page 1, so a page asked for before it can't
  /// land on the fresh list.
  int _generation = 0;

  /// Decisions on their way. Pages and decisions take turns: a decision
  /// moves the rows after it up a place once the server takes it, so a
  /// page asked for meanwhile could start a row late and skip one.
  int _deciding = 0;
  Completer<void>? _decisionsIn;

  @override
  Future<ApprovalListView> build(ApprovalList list) async {
    _decided.clear();
    _lastPage = 1;
    _stalled = false;
    _inFlight = null;
    _generation++;
    final page = await ref
        .watch(adminApprovalsRepositoryProvider)
        .page(list, pageIndex: 1, perPage: approvalPageSize);
    return (
      paged: PagedState(items: page.items, hasMore: page.hasNext),
      count: page.count,
    );
  }

  Future<void> loadMore() {
    if (_inFlight case final loading?) return loading;
    late final Future<void> run;
    run = _loadNextPage().whenComplete(() {
      // A reload may have started another page since; that one stays.
      if (identical(_inFlight, run)) _inFlight = null;
    });
    return _inFlight = run;
  }

  /// A reload dropped the page on its way: see [rowsAfterDroppedPage].
  Future<void> _afterDroppedPage() async {
    final rows = await rowsAfterDroppedPage(
      future,
      () => ref.mounted ? state : null,
    );
    if (rows != null && ref.mounted) state = AsyncData(rows);
  }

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
    if (!ref.mounted) return;
    if (generation != _generation) return _afterDroppedPage();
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
          .page(list, pageIndex: next, perPage: approvalPageSize);
      if (!ref.mounted) return;
      if (generation != _generation) return await _afterDroppedPage();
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
      if (!ref.mounted) return;
      if (generation != _generation) return _afterDroppedPage();
      final latest = state.value ?? current;
      state = AsyncData((
        paged: latest.paged.copyWith(isLoadingMore: false, loadMoreError: e),
        count: latest.count,
      ));
    }
  }

  /// Sends [decision] on [request] and takes its row out. The counts on
  /// the chips, the Admin home and Home are brought up to date whatever
  /// happened. A page on its way lands first (see [_deciding]).
  Future<void> decide(
    ApprovalRequest request,
    ApprovalDecision decision,
  ) async {
    final link = ref.keepAlive();
    // Taken before waiting: a reload lets go of [link], so by the time a
    // page on its way has landed the list may be gone (reloaded, then
    // closed). The decision still goes out, and the counts still update.
    final repository = ref.read(adminApprovalsRepositoryProvider);
    final container = ref.container;
    for (var loading = _inFlight; loading != null; loading = _inFlight) {
      await loading.catchError((Object _) {});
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
      link.close();
    }
  }
}
