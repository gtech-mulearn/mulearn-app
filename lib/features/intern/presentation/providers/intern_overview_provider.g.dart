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
