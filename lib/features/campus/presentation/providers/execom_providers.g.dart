// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'execom_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The campus's execom, grouped by person in the order the backend sends.

@ProviderFor(campusExecom)
final campusExecomProvider = CampusExecomProvider._();

/// The campus's execom, grouped by person in the order the backend sends.

final class CampusExecomProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ExecomMember>>,
          List<ExecomMember>,
          FutureOr<List<ExecomMember>>
        >
    with
        $FutureModifier<List<ExecomMember>>,
        $FutureProvider<List<ExecomMember>> {
  /// The campus's execom, grouped by person in the order the backend sends.
  CampusExecomProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'campusExecomProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$campusExecomHash();

  @$internal
  @override
  $FutureProviderElement<List<ExecomMember>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ExecomMember>> create(Ref ref) {
    return campusExecom(ref);
  }
}

String _$campusExecomHash() => r'e54f050c81abfd303f0fc5d82ea0d62db76d427b';

@ProviderFor(execomRoles)
final execomRolesProvider = ExecomRolesProvider._();

final class ExecomRolesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<String>>,
          List<String>,
          FutureOr<List<String>>
        >
    with $FutureModifier<List<String>>, $FutureProvider<List<String>> {
  ExecomRolesProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'execomRolesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$execomRolesHash();

  @$internal
  @override
  $FutureProviderElement<List<String>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<String>> create(Ref ref) {
    return execomRoles(ref);
  }
}

String _$execomRolesHash() => r'7e23dd0c22efcf033d161c46e00abdb198da7539';

/// Current students matching [query]; empty for a blank query (the backend
/// requires one).

@ProviderFor(execomCandidates)
final execomCandidatesProvider = ExecomCandidatesFamily._();

/// Current students matching [query]; empty for a blank query (the backend
/// requires one).

final class ExecomCandidatesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ExecomCandidate>>,
          List<ExecomCandidate>,
          FutureOr<List<ExecomCandidate>>
        >
    with
        $FutureModifier<List<ExecomCandidate>>,
        $FutureProvider<List<ExecomCandidate>> {
  /// Current students matching [query]; empty for a blank query (the backend
  /// requires one).
  ExecomCandidatesProvider._({
    required ExecomCandidatesFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'execomCandidatesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$execomCandidatesHash();

  @override
  String toString() {
    return r'execomCandidatesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<ExecomCandidate>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ExecomCandidate>> create(Ref ref) {
    final argument = this.argument as String;
    return execomCandidates(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ExecomCandidatesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$execomCandidatesHash() => r'aaac0fc980c10189feae2bc5481abaa9731cd253';

/// Current students matching [query]; empty for a blank query (the backend
/// requires one).

final class ExecomCandidatesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<ExecomCandidate>>, String> {
  ExecomCandidatesFamily._()
    : super(
        retry: noRetry,
        name: r'execomCandidatesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Current students matching [query]; empty for a blank query (the backend
  /// requires one).

  ExecomCandidatesProvider call(String query) =>
      ExecomCandidatesProvider._(argument: query, from: this);

  @override
  String toString() => r'execomCandidatesProvider';
}

/// The Campus Lead's and Lead Enabler's changes to the execom. Each reloads
/// the roster afterwards, after a refusal too.

@ProviderFor(ExecomActions)
final execomActionsProvider = ExecomActionsProvider._();

/// The Campus Lead's and Lead Enabler's changes to the execom. Each reloads
/// the roster afterwards, after a refusal too.
final class ExecomActionsProvider
    extends $NotifierProvider<ExecomActions, void> {
  /// The Campus Lead's and Lead Enabler's changes to the execom. Each reloads
  /// the roster afterwards, after a refusal too.
  ExecomActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'execomActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$execomActionsHash();

  @$internal
  @override
  ExecomActions create() => ExecomActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$execomActionsHash() => r'6da040a7fa0817d70fa3bdc874f89fc9c88759f0';

/// The Campus Lead's and Lead Enabler's changes to the execom. Each reloads
/// the roster afterwards, after a refusal too.

abstract class _$ExecomActions extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
