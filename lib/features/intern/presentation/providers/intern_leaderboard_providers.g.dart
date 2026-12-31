// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_leaderboard_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The board of all interns, page by page, the most karma first.

@ProviderFor(InternLeaderboardController)
final internLeaderboardControllerProvider =
    InternLeaderboardControllerProvider._();

/// The board of all interns, page by page, the most karma first.
final class InternLeaderboardControllerProvider
    extends
        $AsyncNotifierProvider<
          InternLeaderboardController,
          PagedRows<RankedIntern>
        > {
  /// The board of all interns, page by page, the most karma first.
  InternLeaderboardControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'internLeaderboardControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$internLeaderboardControllerHash();

  @$internal
  @override
  InternLeaderboardController create() => InternLeaderboardController();
}

String _$internLeaderboardControllerHash() =>
    r'b4694a29e66a91faad1ec8cad7d530ba320e0579';

/// The board of all interns, page by page, the most karma first.

abstract class _$InternLeaderboardController
    extends $AsyncNotifier<PagedRows<RankedIntern>> {
  FutureOr<PagedRows<RankedIntern>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PagedRows<RankedIntern>>,
              PagedRows<RankedIntern>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedRows<RankedIntern>>,
                PagedRows<RankedIntern>
              >,
              AsyncValue<PagedRows<RankedIntern>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Where the signed-in intern is on the board; null when they aren't on it.

@ProviderFor(internRank)
final internRankProvider = InternRankProvider._();

/// Where the signed-in intern is on the board; null when they aren't on it.

final class InternRankProvider
    extends
        $FunctionalProvider<
          AsyncValue<InternRank?>,
          InternRank?,
          FutureOr<InternRank?>
        >
    with $FutureModifier<InternRank?>, $FutureProvider<InternRank?> {
  /// Where the signed-in intern is on the board; null when they aren't on it.
  InternRankProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'internRankProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$internRankHash();

  @$internal
  @override
  $FutureProviderElement<InternRank?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<InternRank?> create(Ref ref) {
    return internRank(ref);
  }
}

String _$internRankHash() => r'73d5b5cd94794b035df7852b1a0adc28993df95b';

/// The first three of the board, and below them the signed-in intern when
/// their place is further down. Fails only without the board.

@ProviderFor(topInterns)
final topInternsProvider = TopInternsProvider._();

/// The first three of the board, and below them the signed-in intern when
/// their place is further down. Fails only without the board.

final class TopInternsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<RankedIntern>>,
          List<RankedIntern>,
          FutureOr<List<RankedIntern>>
        >
    with
        $FutureModifier<List<RankedIntern>>,
        $FutureProvider<List<RankedIntern>> {
  /// The first three of the board, and below them the signed-in intern when
  /// their place is further down. Fails only without the board.
  TopInternsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'topInternsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$topInternsHash();

  @$internal
  @override
  $FutureProviderElement<List<RankedIntern>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<RankedIntern>> create(Ref ref) {
    return topInterns(ref);
  }
}

String _$topInternsHash() => r'b8867d52cf70b8b1a58bbd30900642b650ea9f3e';
