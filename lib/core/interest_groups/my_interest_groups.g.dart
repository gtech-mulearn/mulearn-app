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

/// How many groups the signed-in user may be in, from their level.

@ProviderFor(myLearnerGroupLimit)
final myLearnerGroupLimitProvider = MyLearnerGroupLimitProvider._();

/// How many groups the signed-in user may be in, from their level.

final class MyLearnerGroupLimitProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  /// How many groups the signed-in user may be in, from their level.
  MyLearnerGroupLimitProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'myLearnerGroupLimitProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myLearnerGroupLimitHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return myLearnerGroupLimit(ref);
  }
}

String _$myLearnerGroupLimitHash() =>
    r'493b44a3009afcfdb02d09031ba995a0851e07c3';
