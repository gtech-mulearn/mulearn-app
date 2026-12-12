import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paged_reload.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/data/karma_vouchers_repository_provider.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/karma_voucher.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/karma_voucher_draft.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/voucher_field.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/repositories/karma_vouchers_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'karma_vouchers_providers.g.dart';

/// The loaded vouchers and how many match in all.
typedef KarmaVouchersView = ({PagedState<KarmaVoucher> paged, int count});

/// Vouchers matching [search] (empty: all), newest first, page by page.
/// Loads on open, on pull-to-refresh and on scroll-to-end; nothing polls.
@Riverpod(retry: noRetry)
class KarmaVouchersController extends _$KarmaVouchersController {
  int _pageIndex = 1;
  Future<void>? _inFlight;

  /// Bumped by every load from page 1, so a page asked for before it can't
  /// land on the fresh list.
  int _generation = 0;

  @override
  Future<KarmaVouchersView> build(String search) async {
    _pageIndex = 1;
    _inFlight = null;
    _generation++;
    final page = await ref
        .watch(karmaVouchersRepositoryProvider)
        .vouchers(pageIndex: 1, search: search);
    return (
      paged: PagedState(items: page.items, hasMore: page.hasNext),
      count: page.count,
    );
  }

  /// Loads the next page, or retries it after a failure. Calls made while a
  /// page is in flight share that request.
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
          .read(karmaVouchersRepositoryProvider)
          .vouchers(pageIndex: next, search: search);
      if (!ref.mounted) return;
      if (generation != _generation) return await _afterDroppedPage();
      _pageIndex = next;
      state = AsyncData((
        paged: PagedState(
          items: mergeUniqueBy(current.paged.items, page.items, (v) => v.id),
          hasMore: page.hasNext,
        ),
        count: page.count,
      ));
    } on Object catch (e, st) {
      appLogger.w('Loading more vouchers failed', error: e, stackTrace: st);
      if (!ref.mounted) return;
      if (generation != _generation) return _afterDroppedPage();
      state = AsyncData((
        paged: current.paged.copyWith(isLoadingMore: false, loadMoreError: e),
        count: current.count,
      ));
    }
  }
}

/// Issue, edit and delete. Each success reloads the voucher list; so does a
/// refusal that isn't about the form, since the usual cause is the voucher
/// having been claimed or deleted meanwhile. Rethrows the backend's error.
@riverpod
class KarmaVoucherActions extends _$KarmaVoucherActions {
  @override
  void build() {}

  Future<KarmaVoucher> issue(KarmaVoucherDraft draft) =>
      _run((repository) => repository.issue(draft));

  /// Sends only [fields] of [draft].
  Future<KarmaVoucher> edit(
    String id,
    KarmaVoucherDraft draft,
    Set<VoucherField> fields,
  ) => _run((repository) => repository.edit(id, draft, fields));

  Future<void> delete(String id) => _run((repository) => repository.delete(id));

  Future<T> _run<T>(
    Future<T> Function(KarmaVouchersRepository repository) action,
  ) async {
    // Finish the reload even if the sheet or screen closes meanwhile.
    final link = ref.keepAlive();
    try {
      final result = await action(ref.read(karmaVouchersRepositoryProvider));
      ref.invalidate(karmaVouchersControllerProvider);
      return result;
    } on ApiException catch (e) {
      if (e.fieldErrors.isEmpty && !e.isNetworkError) {
        ref.invalidate(karmaVouchersControllerProvider);
      }
      rethrow;
    } finally {
      link.close();
    }
  }
}
