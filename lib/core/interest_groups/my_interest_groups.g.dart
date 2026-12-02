// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_interest_groups.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The groups the user has joined, as the join cap counts them
/// (`GET profile/ig-edit/`, every active learner link).
///
/// `user-profile`'s `interest_groups` is not enough: it leaves out a joined
/// group that has no level record, so the app showed "Join" to someone
/// already at the cap and the server refused. It is only the fallback when
/// this request fails.
///
/// Watches the shared profile, so a join, a leave, a refresh or signing out
/// reloads it.

@ProviderFor(myInterestGroups)
final myInterestGroupsProvider = MyInterestGroupsProvider._();

/// The groups the user has joined, as the join cap counts them
/// (`GET profile/ig-edit/`, every active learner link).
///
/// `user-profile`'s `interest_groups` is not enough: it leaves out a joined
/// group that has no level record, so the app showed "Join" to someone
/// already at the cap and the server refused. It is only the fallback when
/// this request fails.
///
/// Watches the shared profile, so a join, a leave, a refresh or signing out
/// reloads it.

final class MyInterestGroupsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<MyInterestGroup>>,
          List<MyInterestGroup>,
          FutureOr<List<MyInterestGroup>>
        >
    with
        $FutureModifier<List<MyInterestGroup>>,
        $FutureProvider<List<MyInterestGroup>> {
  /// The groups the user has joined, as the join cap counts them
  /// (`GET profile/ig-edit/`, every active learner link).
  ///
  /// `user-profile`'s `interest_groups` is not enough: it leaves out a joined
  /// group that has no level record, so the app showed "Join" to someone
  /// already at the cap and the server refused. It is only the fallback when
  /// this request fails.
  ///
  /// Watches the shared profile, so a join, a leave, a refresh or signing out
  /// reloads it.
  MyInterestGroupsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'myInterestGroupsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myInterestGroupsHash();

  @$internal
  @override
  $FutureProviderElement<List<MyInterestGroup>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<MyInterestGroup>> create(Ref ref) {
    return myInterestGroups(ref);
  }
}

String _$myInterestGroupsHash() => r'096d8d12a291ed099ea255601ffa67be27e3bd7a';

/// How many groups the signed-in user may be in, as the server says.

@ProviderFor(myIgAllowance)
final myIgAllowanceProvider = MyIgAllowanceProvider._();

/// How many groups the signed-in user may be in, as the server says.

final class MyIgAllowanceProvider
    extends
        $FunctionalProvider<
          AsyncValue<IgAllowance>,
          IgAllowance,
          FutureOr<IgAllowance>
        >
    with $FutureModifier<IgAllowance>, $FutureProvider<IgAllowance> {
  /// How many groups the signed-in user may be in, as the server says.
  MyIgAllowanceProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'myIgAllowanceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myIgAllowanceHash();

  @$internal
  @override
  $FutureProviderElement<IgAllowance> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<IgAllowance> create(Ref ref) {
    return myIgAllowance(ref);
  }
}

String _$myIgAllowanceHash() => r'13cbe8700276270ea3e4aca92a91cd99e0e2f78c';
