// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_overview_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the signed-in intern stands; null when they are in no team.

@ProviderFor(internOverview)
final internOverviewProvider = InternOverviewProvider._();

/// Where the signed-in intern stands; null when they are in no team.

final class InternOverviewProvider
    extends
        $FunctionalProvider<
          AsyncValue<InternOverview?>,
          InternOverview?,
          FutureOr<InternOverview?>
        >
    with $FutureModifier<InternOverview?>, $FutureProvider<InternOverview?> {
  /// Where the signed-in intern stands; null when they are in no team.
  InternOverviewProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'internOverviewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$internOverviewHash();

  @$internal
  @override
  $FutureProviderElement<InternOverview?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<InternOverview?> create(Ref ref) {
    return internOverview(ref);
  }
}

String _$internOverviewHash() => r'd925f1be5107df585320e22c68282315ef5fa2b0';

/// Whether the intern can add and change things. An intern whose internship
/// ended, or who is in no team, can only read. While that isn't known the
/// app offers everything: the backend refuses what isn't allowed.

@ProviderFor(internCanWork)
final internCanWorkProvider = InternCanWorkProvider._();

/// Whether the intern can add and change things. An intern whose internship
/// ended, or who is in no team, can only read. While that isn't known the
/// app offers everything: the backend refuses what isn't allowed.

final class InternCanWorkProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the intern can add and change things. An intern whose internship
  /// ended, or who is in no team, can only read. While that isn't known the
  /// app offers everything: the backend refuses what isn't allowed.
  InternCanWorkProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'internCanWorkProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$internCanWorkHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return internCanWork(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$internCanWorkHash() => r'1d2eb04ca1e0b7281154620e21852344f3a2e0ed';
