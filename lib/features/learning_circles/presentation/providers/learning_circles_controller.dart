import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/core/widgets/searchable_select_field.dart';
import 'package:mulearn_app/features/learning_circles/data/datasources/learning_circles_remote_datasource.dart';
import 'package:mulearn_app/features/learning_circles/data/repositories/learning_circles_repository_impl.dart';
import 'package:mulearn_app/features/learning_circles/domain/entities/circle_filter.dart';
import 'package:mulearn_app/features/learning_circles/domain/entities/circle_invite.dart';
import 'package:mulearn_app/features/learning_circles/domain/entities/circle_members.dart';
import 'package:mulearn_app/features/learning_circles/domain/entities/join_request.dart';
import 'package:mulearn_app/features/learning_circles/domain/entities/learning_circle.dart';
import 'package:mulearn_app/features/learning_circles/domain/entities/learning_circle_detail.dart';
import 'package:mulearn_app/features/learning_circles/domain/entities/received_circle_invite.dart';
import 'package:mulearn_app/features/learning_circles/domain/repositories/learning_circles_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'learning_circles_controller.g.dart';

@riverpod
LearningCirclesRemoteDataSource learningCirclesRemoteDataSource(Ref ref) =>
    LearningCirclesRemoteDataSource(ref.watch(dioProvider));

/// Presentation depends on the [LearningCirclesRepository] contract
/// (rules.md §2/§5).
@riverpod
LearningCirclesRepository learningCirclesRepository(Ref ref) =>
    LearningCirclesRepositoryImpl(
      ref.watch(learningCirclesRemoteDataSourceProvider),
    );

@riverpod
Future<List<LearningCircle>> myCircles(Ref ref) =>
    ref.watch(learningCirclesRepositoryProvider).getMyCircles();

@riverpod
Future<LearningCircleDetail> circleDetail(Ref ref, String id) =>
    ref.watch(learningCirclesRepositoryProvider).getCircleDetail(id);

@riverpod
Future<CircleMembers> circleMembers(Ref ref, String id) =>
    ref.watch(learningCirclesRepositoryProvider).getCircleMembers(id);

@riverpod
Future<List<JoinRequest>> circleJoinRequests(Ref ref, String id) =>
    ref.watch(learningCirclesRepositoryProvider).getJoinRequests(id);

@riverpod
Future<List<CircleInvite>> circleSentInvites(Ref ref, String id) =>
    ref.watch(learningCirclesRepositoryProvider).getSentInvites(id);

@riverpod
Future<List<ReceivedCircleInvite>> myPendingCircleInvites(Ref ref) =>
    ref.watch(learningCirclesRepositoryProvider).getMyPendingInvites();

/// IG options for the create-circle picker — `{id, name}` only (rules.md
/// §2: fetched independently rather than importing the `interest_groups`
/// feature's richer catalog).
@riverpod
Future<List<SelectOption>> circleIgOptions(Ref ref) async {
  final items = await ref
      .watch(learningCirclesRemoteDataSourceProvider)
      .fetchIgOptions();
  return items
      .cast<Map<String, dynamic>>()
      .map(
        (json) => SelectOption(
          id: json['id'] as String,
          label: json['name'] as String,
        ),
      )
      .toList();
}

/// Accumulates circle catalog pages across "load more", one list per
/// [CircleFilter] (a new filter starts again at page 1). A failed page keeps
/// the circles already shown and records the error for an inline retry.
@riverpod
class CirclesListController extends _$CirclesListController {
  int _pageIndex = 1;
  Future<void>? _inFlight;

  /// Bumped on every rebuild (a refresh, or a delete elsewhere). A page
  /// asked for before it counted from the old list and is dropped, so it
  /// can't bring back a circle the fresh page 1 no longer has.
  int _generation = 0;

  @override
  Future<PagedState<LearningCircle>> build(CircleFilter filter) async {
    ref.keepRecent();
    _generation++;
    _pageIndex = 1;
    _inFlight = null;
    final page = await ref
        .watch(learningCirclesRepositoryProvider)
        .getCircles(pageIndex: 1, filter: filter);
    return PagedState(items: page.circles, hasMore: page.hasNext);
  }

  /// Loads the next page, or retries it after a failure. Calls made while a
  /// page is in flight (a scroll listener firing every frame, for example
  /// when "Circles near you" filters the list short) share that one request.
  Future<void> loadMore() {
    // Page 1 failed to reload: the retry is page 1 again, never a page
    // counted from the rows kept from before.
    if (state.hasError && !state.isLoading) {
      ref.invalidateSelf();
      return future.then((_) {}, onError: (Object _) {});
    }
    final pending = _inFlight;
    if (pending != null) return pending;
    late final Future<void> request;
    request = _loadNextPage().whenComplete(() {
      // A request from before a rebuild must not clear a newer one.
      if (identical(_inFlight, request)) _inFlight = null;
    });
    return _inFlight = request;
  }

  Future<void> _loadNextPage() async {
    // While page 1 reloads the old rows are still shown, but a page counted
    // from them could bring back a circle the new page 1 dropped.
    if (state.isLoading) return;
    final current = state.value;
    if (current == null || !current.hasMore) return;
    state = AsyncData(
      current.copyWith(isLoadingMore: true, loadMoreError: null),
    );
    final next = _pageIndex + 1;
    final generation = _generation;
    try {
      final page = await ref
          .read(learningCirclesRepositoryProvider)
          .getCircles(pageIndex: next, filter: filter);
      if (!ref.mounted || generation != _generation) return;
      _pageIndex = next;
      state = AsyncData(
        PagedState(
          items: mergeUniqueBy(current.items, page.circles, (c) => c.id),
          hasMore: page.hasNext,
        ),
      );
    } on Object catch (e, st) {
      appLogger.w('Loading more circles failed', error: e, stackTrace: st);
      if (!ref.mounted || generation != _generation) return;
      state = AsyncData(
        current.copyWith(isLoadingMore: false, loadMoreError: e),
      );
    }
  }
}

/// Circles deleted in this session. The lists refetch after a delete, but
/// if that fails they keep their old rows; these are hidden from them
/// either way, so a deleted circle can't be opened again.
@Riverpod(keepAlive: true)
class DeletedCircles extends _$DeletedCircles {
  @override
  Set<String> build() => const {};

  void add(String id) => state = {...state, id};
}

/// [circles] without the ones in [deleted].
List<LearningCircle> withoutDeleted(
  List<LearningCircle> circles,
  Set<String> deleted,
) => deleted.isEmpty
    ? circles
    : circles.where((c) => !deleted.contains(c.id)).toList();

/// What the catalogue shows for [state], less any circle in [deleted]. When
/// page 1 failed to reload, the rows kept from before stay, but their footer
/// shows that error with a retry (see [CirclesListController.loadMore])
/// instead of a spinner left over from a page that was asked for before the
/// reload.
PagedState<LearningCircle>? shownCircles(
  AsyncValue<PagedState<LearningCircle>> state, {
  Set<String> deleted = const {},
}) {
  var kept = state.value;
  if (kept == null) return null;
  if (deleted.isNotEmpty) {
    kept = kept.copyWith(items: withoutDeleted(kept.items, deleted));
  }
  if (!state.hasError || state.isLoading) return kept;
  return kept.copyWith(isLoadingMore: false, loadMoreError: state.error);
}

/// Every mutating circle action (create/edit/delete/join/membership/
/// invites) — a single notifier so screens show one consistent busy/error
/// state, mirroring [InterestGroupMembershipController]'s pattern.
@riverpod
class CircleActionsController extends _$CircleActionsController {
  @override
  Future<void> build() async {}

  Future<String?> createCircle({
    required String igId,
    required String orgId,
    required String title,
    required String description,
  }) async {
    state = const AsyncLoading();
    String? circleId;
    final result = await AsyncValue.guard(() async {
      circleId = await ref
          .read(learningCirclesRepositoryProvider)
          .createCircle(
            igId: igId,
            orgId: orgId,
            title: title,
            description: description,
          );
    });
    if (ref.mounted) state = result;
    return circleId;
  }

  Future<void> editCircle(
    String id, {
    String? igId,
    String? orgId,
    String? title,
    String? description,
  }) async {
    final link = ref
        .keepAlive(); // finish the follow-up refresh even if the screen closes
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      await ref
          .read(learningCirclesRepositoryProvider)
          .editCircle(
            id,
            igId: igId,
            orgId: orgId,
            title: title,
            description: description,
          );
      ref.invalidate(circleDetailProvider(id));
    });
    if (ref.mounted) state = result;
    link.close();
  }

  /// Deletes [id]; true on success. "Your circles" and the catalogue drop it
  /// even if the screen closes meanwhile, and even if their refresh fails
  /// (see [DeletedCircles]). The circle's own detail is not refetched: it no
  /// longer exists, and its screen is about to close.
  Future<bool> deleteCircle(String id) async {
    final repository = ref.read(learningCirclesRepositoryProvider);
    final link = ref.keepAlive();
    state = const AsyncLoading();
    try {
      final result = await AsyncValue.guard(() => repository.deleteCircle(id));
      if (!result.hasError) {
        ref.read(deletedCirclesProvider.notifier).add(id);
        ref
          ..invalidate(myCirclesProvider)
          ..invalidate(circlesListControllerProvider);
      }
      if (ref.mounted) state = result;
      return !result.hasError;
    } finally {
      link.close();
    }
  }

  Future<void> requestToJoin(String id) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => ref.read(learningCirclesRepositoryProvider).requestToJoin(id),
    );
    if (ref.mounted) state = result;
  }

  Future<void> transferLead(String circleId, {required String muid}) async {
    final link = ref
        .keepAlive(); // finish the follow-up refresh even if the screen closes
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      await ref
          .read(learningCirclesRepositoryProvider)
          .transferLead(circleId, muid: muid);
      ref
        ..invalidate(circleMembersProvider(circleId))
        ..invalidate(circleDetailProvider(circleId));
    });
    if (ref.mounted) state = result;
    link.close();
  }

  Future<void> respondToJoinRequest(
    String circleId, {
    required String linkId,
    required bool accept,
  }) async {
    final link = ref
        .keepAlive(); // finish the follow-up refresh even if the screen closes
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      await ref
          .read(learningCirclesRepositoryProvider)
          .respondToJoinRequest(circleId, linkId: linkId, accept: accept);
      ref
        ..invalidate(circleJoinRequestsProvider(circleId))
        ..invalidate(circleMembersProvider(circleId));
    });
    if (ref.mounted) state = result;
    link.close();
  }

  Future<void> sendInvite(
    String circleId, {
    required String muid,
    bool asLead = false,
  }) async {
    final link = ref
        .keepAlive(); // finish the follow-up refresh even if the screen closes
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      await ref
          .read(learningCirclesRepositoryProvider)
          .sendInvite(circleId, muid: muid, asLead: asLead);
      ref.invalidate(circleSentInvitesProvider(circleId));
    });
    if (ref.mounted) state = result;
    link.close();
  }

  /// Leaves [circleId]; true on success. The user's circle list refreshes
  /// even if the screen closes meanwhile.
  Future<bool> leaveCircle(String circleId) async {
    final repository = ref.read(learningCirclesRepositoryProvider);
    final link = ref.keepAlive();
    state = const AsyncLoading();
    try {
      final result = await AsyncValue.guard(
        () => repository.leaveCircle(circleId),
      );
      if (!result.hasError) {
        ref
          ..invalidate(myCirclesProvider)
          ..invalidate(circleMembersProvider(circleId))
          ..invalidate(circleDetailProvider(circleId));
      }
      if (ref.mounted) state = result;
      return !result.hasError;
    } finally {
      link.close();
    }
  }

  /// The lead or creator removes [muid] from [circleId].
  Future<void> removeMember(String circleId, {required String muid}) async {
    final repository = ref.read(learningCirclesRepositoryProvider);
    final link = ref.keepAlive();
    state = const AsyncLoading();
    try {
      final result = await AsyncValue.guard(
        () => repository.removeMember(circleId, muid: muid),
      );
      if (!result.hasError) {
        ref
          ..invalidate(circleMembersProvider(circleId))
          ..invalidate(circleDetailProvider(circleId));
      }
      if (ref.mounted) state = result;
    } finally {
      link.close();
    }
  }

  Future<void> respondToInvite(String linkId, {required bool accept}) async {
    final link = ref
        .keepAlive(); // finish the follow-up refresh even if the screen closes
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      await ref
          .read(learningCirclesRepositoryProvider)
          .respondToInvite(linkId, accept: accept);
      ref
        ..invalidate(myPendingCircleInvitesProvider)
        ..invalidate(myCirclesProvider);
    });
    if (ref.mounted) state = result;
    link.close();
  }
}
