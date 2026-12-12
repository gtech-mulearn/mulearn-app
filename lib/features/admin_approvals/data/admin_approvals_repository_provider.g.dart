// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_approvals_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Presentation depends on the [AdminApprovalsRepository] contract
/// (rules.md §2/§5).

@ProviderFor(adminApprovalsRepository)
final adminApprovalsRepositoryProvider = AdminApprovalsRepositoryProvider._();

/// Presentation depends on the [AdminApprovalsRepository] contract
/// (rules.md §2/§5).

final class AdminApprovalsRepositoryProvider
    extends
        $FunctionalProvider<
          AdminApprovalsRepository,
          AdminApprovalsRepository,
          AdminApprovalsRepository
        >
    with $Provider<AdminApprovalsRepository> {
  /// Presentation depends on the [AdminApprovalsRepository] contract
  /// (rules.md §2/§5).
  AdminApprovalsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminApprovalsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminApprovalsRepositoryHash();

  @$internal
  @override
  $ProviderElement<AdminApprovalsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AdminApprovalsRepository create(Ref ref) {
    return adminApprovalsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminApprovalsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminApprovalsRepository>(value),
    );
  }
}

String _$adminApprovalsRepositoryHash() =>
    r'a00f689a880371f85979c0e3dd962d8113e4b2ca';
