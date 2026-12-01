// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'region_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(regionRepository)
final regionRepositoryProvider = RegionRepositoryProvider._();

final class RegionRepositoryProvider
    extends
        $FunctionalProvider<
          RegionRepository,
          RegionRepository,
          RegionRepository
        >
    with $Provider<RegionRepository> {
  RegionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'regionRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$regionRepositoryHash();

  @$internal
  @override
  $ProviderElement<RegionRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RegionRepository create(Ref ref) {
    return regionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegionRepository>(value),
    );
  }
}

String _$regionRepositoryHash() => r'c29fa8446c90f0dcec279e86ddae2afd184ef50b';
