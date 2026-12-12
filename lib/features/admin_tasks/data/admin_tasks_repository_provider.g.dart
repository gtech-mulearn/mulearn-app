// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_tasks_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(adminTasksRemoteDataSource)
final adminTasksRemoteDataSourceProvider =
    AdminTasksRemoteDataSourceProvider._();

final class AdminTasksRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          AdminTasksRemoteDataSource,
          AdminTasksRemoteDataSource,
          AdminTasksRemoteDataSource
        >
    with $Provider<AdminTasksRemoteDataSource> {
  AdminTasksRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminTasksRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminTasksRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<AdminTasksRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AdminTasksRemoteDataSource create(Ref ref) {
    return adminTasksRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminTasksRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminTasksRemoteDataSource>(value),
    );
  }
}

String _$adminTasksRemoteDataSourceHash() =>
    r'cb42d46c85f5d1efd0280028dca9f62580b07ea4';

/// Presentation depends on the contract, not the implementation.

@ProviderFor(adminTasksRepository)
final adminTasksRepositoryProvider = AdminTasksRepositoryProvider._();

/// Presentation depends on the contract, not the implementation.

final class AdminTasksRepositoryProvider
    extends
        $FunctionalProvider<
          AdminTasksRepository,
          AdminTasksRepository,
          AdminTasksRepository
        >
    with $Provider<AdminTasksRepository> {
  /// Presentation depends on the contract, not the implementation.
  AdminTasksRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminTasksRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminTasksRepositoryHash();

  @$internal
  @override
  $ProviderElement<AdminTasksRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AdminTasksRepository create(Ref ref) {
    return adminTasksRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminTasksRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminTasksRepository>(value),
    );
  }
}

String _$adminTasksRepositoryHash() =>
    r'6c4ee32c0f6b3ff9c861432a31f6f7819c629dd3';
