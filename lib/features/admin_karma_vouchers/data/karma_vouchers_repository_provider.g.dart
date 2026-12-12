// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'karma_vouchers_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Presentation depends on the [KarmaVouchersRepository] contract.

@ProviderFor(karmaVouchersRepository)
final karmaVouchersRepositoryProvider = KarmaVouchersRepositoryProvider._();

/// Presentation depends on the [KarmaVouchersRepository] contract.

final class KarmaVouchersRepositoryProvider
    extends
        $FunctionalProvider<
          KarmaVouchersRepository,
          KarmaVouchersRepository,
          KarmaVouchersRepository
        >
    with $Provider<KarmaVouchersRepository> {
  /// Presentation depends on the [KarmaVouchersRepository] contract.
  KarmaVouchersRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'karmaVouchersRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$karmaVouchersRepositoryHash();

  @$internal
  @override
  $ProviderElement<KarmaVouchersRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  KarmaVouchersRepository create(Ref ref) {
    return karmaVouchersRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KarmaVouchersRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KarmaVouchersRepository>(value),
    );
  }
}

String _$karmaVouchersRepositoryHash() =>
    r'b1881ed6841c079a5a266a590dcd98caf5b0fdba';
