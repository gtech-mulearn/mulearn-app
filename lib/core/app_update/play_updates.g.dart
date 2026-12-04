// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'play_updates.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(playUpdates)
final playUpdatesProvider = PlayUpdatesProvider._();

final class PlayUpdatesProvider
    extends $FunctionalProvider<PlayUpdates, PlayUpdates, PlayUpdates>
    with $Provider<PlayUpdates> {
  PlayUpdatesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playUpdatesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playUpdatesHash();

  @$internal
  @override
  $ProviderElement<PlayUpdates> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PlayUpdates create(Ref ref) {
    return playUpdates(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlayUpdates value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlayUpdates>(value),
    );
  }
}

String _$playUpdatesHash() => r'2a92e2739d43328d231e1887f555e170cf757ca9';
