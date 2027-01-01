// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_karma_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The first page of the karma history, with the tasks whose karma isn't
/// decided yet: they come together. To load the history again, invalidate
/// this.

@ProviderFor(newestKarma)
final newestKarmaProvider = NewestKarmaProvider._();

/// The first page of the karma history, with the tasks whose karma isn't
/// decided yet: they come together. To load the history again, invalidate
/// this.

final class NewestKarmaProvider
    extends
        $FunctionalProvider<
          AsyncValue<KarmaHistoryPage>,
          KarmaHistoryPage,
          FutureOr<KarmaHistoryPage>
        >
    with $FutureModifier<KarmaHistoryPage>, $FutureProvider<KarmaHistoryPage> {
  /// The first page of the karma history, with the tasks whose karma isn't
  /// decided yet: they come together. To load the history again, invalidate
  /// this.
  NewestKarmaProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'newestKarmaProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$newestKarmaHash();

  @$internal
  @override
  $FutureProviderElement<KarmaHistoryPage> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<KarmaHistoryPage> create(Ref ref) {
    return newestKarma(ref);
  }
}

String _$newestKarmaHash() => r'83a317fcb75950487a5fc9d31a9cd1091eb6673b';

/// Where the intern's karma came from, page by page, newest first.

@ProviderFor(InternKarmaController)
final internKarmaControllerProvider = InternKarmaControllerProvider._();

/// Where the intern's karma came from, page by page, newest first.
final class InternKarmaControllerProvider
    extends
        $AsyncNotifierProvider<InternKarmaController, PagedRows<KarmaEntry>> {
  /// Where the intern's karma came from, page by page, newest first.
  InternKarmaControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'internKarmaControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$internKarmaControllerHash();

  @$internal
  @override
  InternKarmaController create() => InternKarmaController();
}

String _$internKarmaControllerHash() =>
    r'bb20816b5aed50f8ab072b5ec5c89fae2337b40b';

/// Where the intern's karma came from, page by page, newest first.

abstract class _$InternKarmaController
    extends $AsyncNotifier<PagedRows<KarmaEntry>> {
  FutureOr<PagedRows<KarmaEntry>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<PagedRows<KarmaEntry>>, PagedRows<KarmaEntry>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedRows<KarmaEntry>>,
                PagedRows<KarmaEntry>
              >,
              AsyncValue<PagedRows<KarmaEntry>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
