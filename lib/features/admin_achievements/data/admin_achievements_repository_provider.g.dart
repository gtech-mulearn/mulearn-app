// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_achievements_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Presentation depends on the [AdminAchievementsRepository] contract.

@ProviderFor(adminAchievementsRepository)
final adminAchievementsRepositoryProvider =
    AdminAchievementsRepositoryProvider._();

/// Presentation depends on the [AdminAchievementsRepository] contract.

final class AdminAchievementsRepositoryProvider
    extends
        $FunctionalProvider<
          AdminAchievementsRepository,
          AdminAchievementsRepository,
          AdminAchievementsRepository
        >
    with $Provider<AdminAchievementsRepository> {
  /// Presentation depends on the [AdminAchievementsRepository] contract.
  AdminAchievementsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminAchievementsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminAchievementsRepositoryHash();

  @$internal
  @override
  $ProviderElement<AdminAchievementsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AdminAchievementsRepository create(Ref ref) {
    return adminAchievementsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminAchievementsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminAchievementsRepository>(value),
    );
  }
}

String _$adminAchievementsRepositoryHash() =>
    r'2faa77af08b86a8490284563148175f26bc2abba';
