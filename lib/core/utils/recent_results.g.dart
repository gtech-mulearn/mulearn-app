// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recent_results.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The app-wide [RecentResults]. Signing in or out empties it, so nothing
/// kept for one account shows up for the next.

@ProviderFor(recentResults)
final recentResultsProvider = RecentResultsProvider._();

/// The app-wide [RecentResults]. Signing in or out empties it, so nothing
/// kept for one account shows up for the next.

final class RecentResultsProvider
    extends $FunctionalProvider<RecentResults, RecentResults, RecentResults>
    with $Provider<RecentResults> {
  /// The app-wide [RecentResults]. Signing in or out empties it, so nothing
  /// kept for one account shows up for the next.
  RecentResultsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentResultsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentResultsHash();

  @$internal
  @override
  $ProviderElement<RecentResults> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RecentResults create(Ref ref) {
    return recentResults(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecentResults value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecentResults>(value),
    );
  }
}

String _$recentResultsHash() => r'36c367c7b2d02908c3e95c70de55d4d14063ea44';
