import 'dart:async';

import 'package:mulearn_app/core/auth/jwt_claims.dart';
import 'package:mulearn_app/core/interest_groups/ig_limit.dart';
import 'package:mulearn_app/core/interest_groups/my_interest_groups.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/session/my_profile_payload.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/interest_groups/data/datasources/interest_groups_remote_datasource.dart';
import 'package:mulearn_app/features/interest_groups/data/repositories/interest_groups_repository_impl.dart';
import 'package:mulearn_app/features/interest_groups/domain/entities/ig_related.dart';
import 'package:mulearn_app/features/interest_groups/domain/entities/interest_group_summary.dart';
import 'package:mulearn_app/features/interest_groups/domain/repositories/interest_groups_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'interest_groups_controller.g.dart';

@riverpod
InterestGroupsRemoteDataSource interestGroupsRemoteDataSource(Ref ref) =>
    InterestGroupsRemoteDataSource(ref.watch(dioProvider));

/// Presentation depends on the [InterestGroupsRepository] contract
/// (rules.md §2/§5).
@riverpod
InterestGroupsRepository interestGroupsRepository(Ref ref) =>
    InterestGroupsRepositoryImpl(
      ref.watch(interestGroupsRemoteDataSourceProvider),
    );

@riverpod
Future<List<InterestGroupSummary>> interestGroupsCatalog(Ref ref) =>
    ref.watch(interestGroupsRepositoryProvider).getCatalog();

@riverpod
Future<InterestGroupSummary> interestGroupDetail(Ref ref, String id) =>
    ref.watch(interestGroupsRepositoryProvider).getDetail(id);

@Riverpod(retry: noRetry)
Future<List<String>> myInterestGroupIds(Ref ref) async {
  final groups = await ref.watch(myInterestGroupsProvider.future);
  return [for (final group in groups) group.id];
}

/// The first circles in a group, and how many it has, for its page.
@Riverpod(retry: noRetry)
Future<IgPreview<IgCircleRef>> circlesInGroup(Ref ref, String igId) =>
    ref.watch(interestGroupsRepositoryProvider).getCirclesInGroup(igId);

/// The first events scoped to a group, and how many, for its page.
@Riverpod(retry: noRetry)
Future<IgPreview<IgEventRef>> eventsInGroup(Ref ref, String igId) =>
    ref.watch(interestGroupsRepositoryProvider).getEventsInGroup(igId);

/// Joins or leaves one group through its own endpoints (FEAT-08) — no
/// full-list rewrite, so a group joined elsewhere can't be dropped — then
/// refreshes the shared profile so every card (and Profile) shows it.
///
/// A join the user has no room for fails with the reason ([igCapMessage])
/// without being sent.
///
/// Stays loading until the refreshed profile has landed and the member ids
/// are rebuilt from it. Settling earlier left a window (as long as the slow
/// `user-profile` request) where the old ids still said "not a member" and
/// the button read Join again right after joining.
@riverpod
class InterestGroupMembershipController
    extends _$InterestGroupMembershipController {
  @override
  Future<void> build() async {}

  /// A join or leave is on its way. A slide rebuilt mid-join asks this
  /// rather than its own state, so it doesn't send the join again.
  /// (Its state reads loading before the first toggle too, so it can't
  /// tell.)
  bool isInFlight() => _inFlight;
  bool _inFlight = false;

  Future<void> toggle(String groupId, {required bool join}) async {
    final repo = ref.read(interestGroupsRepositoryProvider);
    final link = ref.keepAlive(); // finish the refresh even if the page closes
    _inFlight = true;
    state = const AsyncLoading();
    try {
      final result = await AsyncValue.guard(() async {
        if (!join) return repo.leave(groupId);
        await _stopAtLimit();
        return repo.join(groupId);
      });
      // The server answered with a no: the groups the app shows may be old.
      final refused = switch (result.error) {
        ApiException(:final statusCode?, isNetworkError: false) =>
          statusCode < 500,
        _ => false,
      };
      if (!result.hasError || refused) {
        ref
          ..invalidate(myProfilePayloadProvider)
          ..invalidate(interestGroupDetailProvider(groupId)); // member count
        try {
          await ref.read(myInterestGroupIdsProvider.future);
        } on Object catch (_) {
          // A saved change stays saved; a failed refresh shows on the screens
          // that read the profile, with their own Retry.
        }
        // Not awaited: the slide needn't wait for the list of all groups.
        unawaited(_refreshCatalog(repo));
      }
      if (ref.mounted) state = result;
    } finally {
      _inFlight = false;
      link.close();
    }
  }

  /// Pull-to-refresh on the list of all groups: the same fetch past the
  /// cache as after a join, in turn with any still on its way. Done once the
  /// new copy is stored and the list told to read it. A failure is thrown,
  /// for the pull to show; the list keeps what it shows.
  Future<void> refreshCatalog() async {
    (Object, StackTrace)? failure;
    await _refreshCatalog(
      ref.read(interestGroupsRepositoryProvider),
      onError: (e, st) => failure = (e, st),
    );
    if (failure case (final e, final st)) Error.throwWithStackTrace(e, st);
  }

  /// The list of all groups shows member counts, and the app keeps it for
  /// ten minutes (`CacheConfig.clientMaxAge`). Fetch it past that cache,
  /// which stores the new copy, then let the list read it again.
  ///
  /// One at a time, in order: a join's fetch answered after a later leave's
  /// would otherwise store the older count over the newer one.
  ///
  /// Dropped if, by its turn, the user has signed out or switched accounts.
  ///
  /// Never throws, so the next one always runs; [onError] hears a failure.
  Future<void> _refreshCatalog(
    InterestGroupsRepository repo, {
    void Function(Object error, StackTrace stack)? onError,
  }) {
    final link = ref.keepAlive(); // outlives the join that started it
    final tokens = ref.read(tokenStorageProvider);
    final previous = _catalogRefresh;
    return _catalogRefresh = () async {
      try {
        final user = await _userId(tokens);
        await previous;
        if (user == null || await _userId(tokens) != user) return;
        await repo.getCatalog(fresh: true);
        ref.invalidate(interestGroupsCatalogProvider);
      } on Object catch (e, st) {
        // The list keeps what it shows, and its own pull-to-refresh.
        onError?.call(e, st);
      } finally {
        link.close();
      }
    }();
  }

  Future<void>? _catalogRefresh;

  static Future<String?> _userId(TokenStorage tokens) async {
    final token = await tokens.readAccessToken();
    if (token == null || token.isEmpty) return null; // signed out
    return jwtClaim(token, 'id') ?? '';
  }

  /// Whether there's room to join one more, asking the server again when the
  /// app thinks the user is at their limit. Throws the reason when not; sends
  /// no join, so a screen can check before offering the slide.
  Future<void> checkRoom() async {
    final link = ref.keepAlive(); // a screen may only read this provider
    try {
      await _stopAtLimit();
    } finally {
      link.close();
    }
  }

  /// Throws the reason when the user is at their limit. The profile is fetched
  /// once and kept, so with the app still open the user can reach Level 5 or
  /// leave a group on the web, or the server's limit can change: before saying
  /// no, it asks again. When the app doesn't know, the server decides.
  Future<void> _stopAtLimit() async {
    final mine = ref.read(myInterestGroupIdsProvider).value;
    final allowance = ref.read(myIgAllowanceProvider).value;
    if (mine == null || allowance == null || mine.length < allowance.limit) {
      return;
    }
    final shown = (joined: mine.length, allowance: allowance);
    final latest = await fetchIgStanding(ref.read(dioProvider));
    if (latest != null && latest != shown) {
      ref.invalidate(myProfilePayloadProvider);
    }
    final now = latest ?? shown;
    if (now.joined >= now.allowance.limit) {
      throw ApiException(
        message: igCapMessage(joined: now.joined, allowance: now.allowance),
      );
    }
  }
}
