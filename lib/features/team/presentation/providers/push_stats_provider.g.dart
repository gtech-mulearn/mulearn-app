// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_stats_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Pushes logged over the last [days], for Push campaigns' Delivery view.
/// Each period is kept a while, so switching back shows it at once. Loads
/// again on pull-to-refresh and after the user's own send or test push;
/// nothing polls.

@ProviderFor(pushStats)
final pushStatsProvider = PushStatsFamily._();

/// Pushes logged over the last [days], for Push campaigns' Delivery view.
/// Each period is kept a while, so switching back shows it at once. Loads
/// again on pull-to-refresh and after the user's own send or test push;
/// nothing polls.

final class PushStatsProvider
    extends
        $FunctionalProvider<
          AsyncValue<PushStats>,
          PushStats,
          FutureOr<PushStats>
        >
    with $FutureModifier<PushStats>, $FutureProvider<PushStats> {
  /// Pushes logged over the last [days], for Push campaigns' Delivery view.
  /// Each period is kept a while, so switching back shows it at once. Loads
  /// again on pull-to-refresh and after the user's own send or test push;
  /// nothing polls.
  PushStatsProvider._({
    required PushStatsFamily super.from,
    required int super.argument,
  }) : super(
         retry: noRetry,
         name: r'pushStatsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$pushStatsHash();

  @override
  String toString() {
    return r'pushStatsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<PushStats> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<PushStats> create(Ref ref) {
    final argument = this.argument as int;
    return pushStats(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PushStatsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$pushStatsHash() => r'0f00d374e9a174ca26c63ee65555ec845c8c4125';

/// Pushes logged over the last [days], for Push campaigns' Delivery view.
/// Each period is kept a while, so switching back shows it at once. Loads
/// again on pull-to-refresh and after the user's own send or test push;
/// nothing polls.

final class PushStatsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<PushStats>, int> {
  PushStatsFamily._()
    : super(
        retry: noRetry,
        name: r'pushStatsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Pushes logged over the last [days], for Push campaigns' Delivery view.
  /// Each period is kept a while, so switching back shows it at once. Loads
  /// again on pull-to-refresh and after the user's own send or test push;
  /// nothing polls.

  PushStatsProvider call(int days) =>
      PushStatsProvider._(argument: days, from: this);

  @override
  String toString() => r'pushStatsProvider';
}
