// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_achievements_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every achievement, by name. The backend sends the whole catalogue in one
/// unpaged response (admins curate it, so it stays short); the screen
/// filters it on the phone and builds its rows lazily.

@ProviderFor(achievementCatalogue)
final achievementCatalogueProvider = AchievementCatalogueProvider._();

/// Every achievement, by name. The backend sends the whole catalogue in one
/// unpaged response (admins curate it, so it stays short); the screen
/// filters it on the phone and builds its rows lazily.

final class AchievementCatalogueProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<AdminAchievement>>,
          List<AdminAchievement>,
          FutureOr<List<AdminAchievement>>
        >
    with
        $FutureModifier<List<AdminAchievement>>,
        $FutureProvider<List<AdminAchievement>> {
  /// Every achievement, by name. The backend sends the whole catalogue in one
  /// unpaged response (admins curate it, so it stays short); the screen
  /// filters it on the phone and builds its rows lazily.
  AchievementCatalogueProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'achievementCatalogueProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$achievementCatalogueHash();

  @$internal
  @override
  $FutureProviderElement<List<AdminAchievement>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<AdminAchievement>> create(Ref ref) {
    return achievementCatalogue(ref);
  }
}

String _$achievementCatalogueHash() =>
    r'4138a202f02675c9bf0deb4e4b66a32f86a9aa05';

/// Issued achievements, newest first, page by page. Loads on open, on
/// pull-to-refresh and on scroll-to-end; nothing polls. No search: see
/// `AdminAchievementsRemoteDataSource.fetchIssuedLog`.

@ProviderFor(IssuedAchievementsController)
final issuedAchievementsControllerProvider =
    IssuedAchievementsControllerProvider._();

/// Issued achievements, newest first, page by page. Loads on open, on
/// pull-to-refresh and on scroll-to-end; nothing polls. No search: see
/// `AdminAchievementsRemoteDataSource.fetchIssuedLog`.
final class IssuedAchievementsControllerProvider
    extends
        $AsyncNotifierProvider<
          IssuedAchievementsController,
          IssuedAchievementsView
        > {
  /// Issued achievements, newest first, page by page. Loads on open, on
  /// pull-to-refresh and on scroll-to-end; nothing polls. No search: see
  /// `AdminAchievementsRemoteDataSource.fetchIssuedLog`.
  IssuedAchievementsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'issuedAchievementsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$issuedAchievementsControllerHash();

  @$internal
  @override
  IssuedAchievementsController create() => IssuedAchievementsController();
}

String _$issuedAchievementsControllerHash() =>
    r'5b784bf6538696880dedd8a03b6a093f47c146e9';

/// Issued achievements, newest first, page by page. Loads on open, on
/// pull-to-refresh and on scroll-to-end; nothing polls. No search: see
/// `AdminAchievementsRemoteDataSource.fetchIssuedLog`.

abstract class _$IssuedAchievementsController
    extends $AsyncNotifier<IssuedAchievementsView> {
  FutureOr<IssuedAchievementsView> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<IssuedAchievementsView>, IssuedAchievementsView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<IssuedAchievementsView>,
                IssuedAchievementsView
              >,
              AsyncValue<IssuedAchievementsView>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Award and revoke. Each success reloads the issued log; so does a refused
/// revoke, since the usual cause is the entry being gone already. Rethrows
/// the backend's error.

@ProviderFor(AchievementActions)
final achievementActionsProvider = AchievementActionsProvider._();

/// Award and revoke. Each success reloads the issued log; so does a refused
/// revoke, since the usual cause is the entry being gone already. Rethrows
/// the backend's error.
final class AchievementActionsProvider
    extends $NotifierProvider<AchievementActions, void> {
  /// Award and revoke. Each success reloads the issued log; so does a refused
  /// revoke, since the usual cause is the entry being gone already. Rethrows
  /// the backend's error.
  AchievementActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'achievementActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$achievementActionsHash();

  @$internal
  @override
  AchievementActions create() => AchievementActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$achievementActionsHash() =>
    r'f3051ad48b3603ecc887d438a9e5cf0f6023ffe0';

/// Award and revoke. Each success reloads the issued log; so does a refused
/// revoke, since the usual cause is the entry being gone already. Rethrows
/// the backend's error.

abstract class _$AchievementActions extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
