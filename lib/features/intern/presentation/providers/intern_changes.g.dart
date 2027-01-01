// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_changes.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// How often the intern has logged, sent, submitted or taken back something,
/// or tried to: the backend can have done it before its answer got lost. For
/// a page that shows what this changes, wherever it happened, also if it
/// opens only later.

@ProviderFor(InternChanges)
final internChangesProvider = InternChangesProvider._();

/// How often the intern has logged, sent, submitted or taken back something,
/// or tried to: the backend can have done it before its answer got lost. For
/// a page that shows what this changes, wherever it happened, also if it
/// opens only later.
final class InternChangesProvider
    extends $NotifierProvider<InternChanges, int> {
  /// How often the intern has logged, sent, submitted or taken back something,
  /// or tried to: the backend can have done it before its answer got lost. For
  /// a page that shows what this changes, wherever it happened, also if it
  /// opens only later.
  InternChangesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'internChangesProvider',
        isAutoDispose: false,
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

String _$internChangesHash() => r'b9f4661dc74d4146e895d0cf385804e76654923f';

/// How often the intern has logged, sent, submitted or taken back something,
/// or tried to: the backend can have done it before its answer got lost. For
/// a page that shows what this changes, wherever it happened, also if it
/// opens only later.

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
