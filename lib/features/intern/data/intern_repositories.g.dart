// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_repositories.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(internOverviewRepository)
final internOverviewRepositoryProvider = InternOverviewRepositoryProvider._();

final class InternOverviewRepositoryProvider
    extends
        $FunctionalProvider<
          InternOverviewRepository,
          InternOverviewRepository,
          InternOverviewRepository
        >
    with $Provider<InternOverviewRepository> {
  InternOverviewRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'internOverviewRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$internOverviewRepositoryHash();

  @$internal
  @override
  $ProviderElement<InternOverviewRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InternOverviewRepository create(Ref ref) {
    return internOverviewRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InternOverviewRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InternOverviewRepository>(value),
    );
  }
}

String _$internOverviewRepositoryHash() =>
    r'a0973d8509b0289946a09705e914ede6dfd300ea';
