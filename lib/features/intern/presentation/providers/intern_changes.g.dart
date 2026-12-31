// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_changes.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// How often the intern has logged, sent, submitted or taken back something,
/// or tried to: the backend can have done it before its answer got lost. For
/// a page that shows what this changes, wherever it happened.

@ProviderFor(InternChanges)
final internChangesProvider = InternChangesProvider._();

/// How often the intern has logged, sent, submitted or taken back something,
/// or tried to: the backend can have done it before its answer got lost. For
/// a page that shows what this changes, wherever it happened.
final class InternChangesProvider
    extends $NotifierProvider<InternChanges, int> {
  /// How often the intern has logged, sent, submitted or taken back something,
  /// or tried to: the backend can have done it before its answer got lost. For
  /// a page that shows what this changes, wherever it happened.
  InternChangesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'internChangesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$internChangesHash();

  @$internal
  @override
  InternChanges create() => InternChanges();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$internChangesHash() => r'9551ee1e0002457d73f5f6b5464b6092721ec88d';

/// How often the intern has logged, sent, submitted or taken back something,
/// or tried to: the backend can have done it before its answer got lost. For
/// a page that shows what this changes, wherever it happened.

abstract class _$InternChanges extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
