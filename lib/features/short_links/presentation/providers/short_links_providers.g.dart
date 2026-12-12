// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'short_links_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(shortLinksRepository)
final shortLinksRepositoryProvider = ShortLinksRepositoryProvider._();

final class ShortLinksRepositoryProvider
    extends
        $FunctionalProvider<
          ShortLinksRepository,
          ShortLinksRepository,
          ShortLinksRepository
        >
    with $Provider<ShortLinksRepository> {
  ShortLinksRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shortLinksRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shortLinksRepositoryHash();

  @$internal
  @override
  $ProviderElement<ShortLinksRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ShortLinksRepository create(Ref ref) {
    return shortLinksRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ShortLinksRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ShortLinksRepository>(value),
    );
  }
}

String _$shortLinksRepositoryHash() =>
    r'd5c49d3a3d284ef51e34e1acf2ab701f000b47d5';

/// Every short link matching [search], newest first; more load as the list
/// scrolls.

@ProviderFor(ShortLinksController)
final shortLinksControllerProvider = ShortLinksControllerFamily._();

/// Every short link matching [search], newest first; more load as the list
/// scrolls.
final class ShortLinksControllerProvider
    extends $AsyncNotifierProvider<ShortLinksController, ShortLinksView> {
  /// Every short link matching [search], newest first; more load as the list
  /// scrolls.
  ShortLinksControllerProvider._({
    required ShortLinksControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'shortLinksControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$shortLinksControllerHash();

  @override
  String toString() {
    return r'shortLinksControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ShortLinksController create() => ShortLinksController();

  @override
  bool operator ==(Object other) {
    return other is ShortLinksControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$shortLinksControllerHash() =>
    r'1da88d2fdc6afa90a60f04fd59c7b4e833bdacca';

/// Every short link matching [search], newest first; more load as the list
/// scrolls.

final class ShortLinksControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ShortLinksController,
          AsyncValue<ShortLinksView>,
          ShortLinksView,
          FutureOr<ShortLinksView>,
          String
        > {
  ShortLinksControllerFamily._()
    : super(
        retry: noRetry,
        name: r'shortLinksControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Every short link matching [search], newest first; more load as the list
  /// scrolls.

  ShortLinksControllerProvider call(String search) =>
      ShortLinksControllerProvider._(argument: search, from: this);

  @override
  String toString() => r'shortLinksControllerProvider';
}

/// Every short link matching [search], newest first; more load as the list
/// scrolls.

abstract class _$ShortLinksController extends $AsyncNotifier<ShortLinksView> {
  late final _$args = ref.$arg as String;
  String get search => _$args;

  FutureOr<ShortLinksView> build(String search);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ShortLinksView>, ShortLinksView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ShortLinksView>, ShortLinksView>,
              AsyncValue<ShortLinksView>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// Short link [id] and its clicks.

@ProviderFor(shortLinkStats)
final shortLinkStatsProvider = ShortLinkStatsFamily._();

/// Short link [id] and its clicks.

final class ShortLinkStatsProvider
    extends
        $FunctionalProvider<
          AsyncValue<ShortLinkStats>,
          ShortLinkStats,
          FutureOr<ShortLinkStats>
        >
    with $FutureModifier<ShortLinkStats>, $FutureProvider<ShortLinkStats> {
  /// Short link [id] and its clicks.
  ShortLinkStatsProvider._({
    required ShortLinkStatsFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'shortLinkStatsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$shortLinkStatsHash();

  @override
  String toString() {
    return r'shortLinkStatsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ShortLinkStats> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ShortLinkStats> create(Ref ref) {
    final argument = this.argument as String;
    return shortLinkStats(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ShortLinkStatsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$shortLinkStatsHash() => r'c64c9c3b699c29a03724a3f243bfc4843db24f98';

/// Short link [id] and its clicks.

final class ShortLinkStatsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ShortLinkStats>, String> {
  ShortLinkStatsFamily._()
    : super(
        retry: noRetry,
        name: r'shortLinkStatsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Short link [id] and its clicks.

  ShortLinkStatsProvider call(String id) =>
      ShortLinkStatsProvider._(argument: id, from: this);

  @override
  String toString() => r'shortLinkStatsProvider';
}

/// Create, edit and delete. Each resolves to null once done, or to what
/// went wrong (an `ApiException`, with the backend's field errors), and on
/// success refreshes what it changed.

@ProviderFor(ShortLinkActions)
final shortLinkActionsProvider = ShortLinkActionsProvider._();

/// Create, edit and delete. Each resolves to null once done, or to what
/// went wrong (an `ApiException`, with the backend's field errors), and on
/// success refreshes what it changed.
final class ShortLinkActionsProvider
    extends $AsyncNotifierProvider<ShortLinkActions, void> {
  /// Create, edit and delete. Each resolves to null once done, or to what
  /// went wrong (an `ApiException`, with the backend's field errors), and on
  /// success refreshes what it changed.
  ShortLinkActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shortLinkActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shortLinkActionsHash();

  @$internal
  @override
  ShortLinkActions create() => ShortLinkActions();
}

String _$shortLinkActionsHash() => r'8af5f6e9ca7aa1cd5bd6193148848ac6b75c0858';

/// Create, edit and delete. Each resolves to null once done, or to what
/// went wrong (an `ApiException`, with the backend's field errors), and on
/// success refreshes what it changed.

abstract class _$ShortLinkActions extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
