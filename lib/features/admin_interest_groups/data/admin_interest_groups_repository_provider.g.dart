// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_interest_groups_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(adminInterestGroupsRemoteDataSource)
final adminInterestGroupsRemoteDataSourceProvider =
    AdminInterestGroupsRemoteDataSourceProvider._();

final class AdminInterestGroupsRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          AdminInterestGroupsRemoteDataSource,
          AdminInterestGroupsRemoteDataSource,
          AdminInterestGroupsRemoteDataSource
        >
    with $Provider<AdminInterestGroupsRemoteDataSource> {
  AdminInterestGroupsRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminInterestGroupsRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$adminInterestGroupsRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<AdminInterestGroupsRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AdminInterestGroupsRemoteDataSource create(Ref ref) {
    return adminInterestGroupsRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminInterestGroupsRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminInterestGroupsRemoteDataSource>(
        value,
      ),
    );
  }
}

String _$adminInterestGroupsRemoteDataSourceHash() =>
    r'd9411cb6aaa1953b3445ded70f12cc1210ac8167';

/// Presentation depends on the contract, not the implementation.

@ProviderFor(adminInterestGroupsRepository)
final adminInterestGroupsRepositoryProvider =
    AdminInterestGroupsRepositoryProvider._();

/// Presentation depends on the contract, not the implementation.

final class AdminInterestGroupsRepositoryProvider
    extends
        $FunctionalProvider<
          AdminInterestGroupsRepository,
          AdminInterestGroupsRepository,
          AdminInterestGroupsRepository
        >
    with $Provider<AdminInterestGroupsRepository> {
  /// Presentation depends on the contract, not the implementation.
  AdminInterestGroupsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminInterestGroupsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminInterestGroupsRepositoryHash();

  @$internal
  @override
  $ProviderElement<AdminInterestGroupsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AdminInterestGroupsRepository create(Ref ref) {
    return adminInterestGroupsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminInterestGroupsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminInterestGroupsRepository>(
        value,
      ),
    );
  }
}

String _$adminInterestGroupsRepositoryHash() =>
    r'a8cf86ff397fa438e75264df362709426e6434b3';
