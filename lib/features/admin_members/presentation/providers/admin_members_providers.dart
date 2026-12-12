import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/network/paged_reload.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/admin_members/data/admin_members_data.dart';
import 'package:mulearn_app/features/admin_members/domain/entities/admin_member.dart';
import 'package:mulearn_app/features/admin_members/domain/member_sort.dart';
import 'package:mulearn_app/features/admin_members/domain/repositories/admin_members_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'admin_members_providers.g.dart';

@riverpod
AdminMembersRepository adminMembersRepository(Ref ref) =>
    AdminMembersRepositoryImpl(
      AdminMembersRemoteDataSource(ref.watch(dioProvider)),
    );

/// The loaded members and how many match in all (`count`), which can be
/// more than what has loaded.
typedef MembersView = ({PagedState<AdminMemberRow> paged, int count});

/// The members list for one [search] and [sort], page by page. Loads on
/// open, on pull-to-refresh and on scroll-to-end; nothing polls. Each search
/// is kept a while, so going back to it shows it at once.
@Riverpod(retry: noRetry)
class AdminMembersController extends _$AdminMembersController {
  int _pageIndex = 1;
  Future<void>? _inFlight;

  /// Bumped by every load from page 1, so a page asked for before it can't
  /// land on the fresh list.
  int _generation = 0;

  @override
  Future<MembersView> build({
    required String search,
    required MemberSort sort,
  }) async {
    ref.keepRecent();
    _pageIndex = 1;
    _inFlight = null;
    _generation++;
    final page = await ref
        .watch(adminMembersRepositoryProvider)
        .members(pageIndex: 1, search: search, sort: sort);
    return (
      paged: PagedState(items: page.items, hasMore: page.hasNext),
      count: page.count,
    );
  }

  /// Loads the next page, or retries it after a failure. Calls made while a
  /// page is in flight share it.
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
          .read(adminMembersRepositoryProvider)
          .members(pageIndex: next, search: search, sort: sort);
      if (!ref.mounted) return;
      if (generation != _generation) return await _afterDroppedPage();
      _pageIndex = next;
      state = AsyncData((
        paged: PagedState(
          items: mergeUniqueBy(current.paged.items, page.items, (m) => m.id),
          hasMore: page.hasNext,
        ),
        count: page.count,
      ));
    } on Object catch (e, st) {
      appLogger.w('Loading more members failed', error: e, stackTrace: st);
      if (!ref.mounted) return;
      if (generation != _generation) return _afterDroppedPage();
      state = AsyncData((
        paged: current.paged.copyWith(isLoadingMore: false, loadMoreError: e),
        count: current.count,
      ));
    }
  }
}

/// One member, loaded each time their page opens and after each role
/// change.
@Riverpod(retry: noRetry)
Future<AdminMember> adminMember(Ref ref, String userId) =>
    ref.watch(adminMembersRepositoryProvider).member(userId);

/// A member's organisations and interest groups; null when the user search
/// doesn't find them.
@Riverpod(retry: noRetry)
Future<MemberLinks?> adminMemberLinks(
  Ref ref, {
  required String userId,
  required String muid,
}) =>
    ref.watch(adminMembersRepositoryProvider).links(userId: userId, muid: muid);

/// Every role on the platform, by title: names the roles on a member's page
/// and fills the add-role sheet. Kept a while, so moving between members
/// doesn't ask again.
@Riverpod(retry: noRetry)
Future<List<AdminRole>> adminRoles(Ref ref) {
  ref.keepRecent();
  return ref.watch(adminMembersRepositoryProvider).roles();
}

/// Adds and removes a member's roles. Each reloads the member afterwards,
/// after a refusal too. Its state is the members with a change on its way,
/// whose role controls wait for it. Throws `ApiException`.
@riverpod
class AdminMemberRoleActions extends _$AdminMemberRoleActions {
  @override
  Set<String> build() => const {};

  Future<void> add({required String userId, required String roleId}) =>
      _run(userId, (repo) => repo.addRole(userId: userId, roleId: roleId));

  Future<void> remove({required String userId, required String roleId}) =>
      _run(userId, (repo) => repo.removeRole(userId: userId, roleId: roleId));

  Future<void> _run(
    String userId,
    Future<void> Function(AdminMembersRepository repo) action,
  ) async {
    final link = ref.keepAlive(); // finish the reload even if the page closes
    state = {...state, userId};
    try {
      await action(ref.read(adminMembersRepositoryProvider));
    } finally {
      ref.invalidate(adminMemberProvider(userId));
      state = {...state}..remove(userId);
      link.close();
    }
  }
}
