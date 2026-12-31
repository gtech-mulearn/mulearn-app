// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_team_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The intern's team, with the first page of its members or, with a [search],
/// of those with it in their name or μID: they come together. To load the
/// team again, invalidate this.

@ProviderFor(firstTeamMembers)
final firstTeamMembersProvider = FirstTeamMembersFamily._();

/// The intern's team, with the first page of its members or, with a [search],
/// of those with it in their name or μID: they come together. To load the
/// team again, invalidate this.

final class FirstTeamMembersProvider
    extends
        $FunctionalProvider<
          AsyncValue<TeamMembersPage>,
          TeamMembersPage,
          FutureOr<TeamMembersPage>
        >
    with $FutureModifier<TeamMembersPage>, $FutureProvider<TeamMembersPage> {
  /// The intern's team, with the first page of its members or, with a [search],
  /// of those with it in their name or μID: they come together. To load the
  /// team again, invalidate this.
  FirstTeamMembersProvider._({
    required FirstTeamMembersFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'firstTeamMembersProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$firstTeamMembersHash();

  @override
  String toString() {
    return r'firstTeamMembersProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<TeamMembersPage> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<TeamMembersPage> create(Ref ref) {
    final argument = this.argument as String;
    return firstTeamMembers(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FirstTeamMembersProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$firstTeamMembersHash() => r'e2d17b7452d26f0b80fe2b5b3da382c61474f2af';

/// The intern's team, with the first page of its members or, with a [search],
/// of those with it in their name or μID: they come together. To load the
/// team again, invalidate this.

final class FirstTeamMembersFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<TeamMembersPage>, String> {
  FirstTeamMembersFamily._()
    : super(
        retry: noRetry,
        name: r'firstTeamMembersProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The intern's team, with the first page of its members or, with a [search],
  /// of those with it in their name or μID: they come together. To load the
  /// team again, invalidate this.

  FirstTeamMembersProvider call(String search) =>
      FirstTeamMembersProvider._(argument: search, from: this);

  @override
  String toString() => r'firstTeamMembersProvider';
}

/// Who works in the intern's team, page by page; with a [search], those with
/// it in their name or μID.

@ProviderFor(InternTeamController)
final internTeamControllerProvider = InternTeamControllerFamily._();

/// Who works in the intern's team, page by page; with a [search], those with
/// it in their name or μID.
final class InternTeamControllerProvider
    extends
        $AsyncNotifierProvider<InternTeamController, PagedRows<TeamMember>> {
  /// Who works in the intern's team, page by page; with a [search], those with
  /// it in their name or μID.
  InternTeamControllerProvider._({
    required InternTeamControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'internTeamControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$internTeamControllerHash();

  @override
  String toString() {
    return r'internTeamControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InternTeamController create() => InternTeamController();

  @override
  bool operator ==(Object other) {
    return other is InternTeamControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$internTeamControllerHash() =>
    r'c327cc546924171109a5c3e7e06bb8384ce00ba3';

/// Who works in the intern's team, page by page; with a [search], those with
/// it in their name or μID.

final class InternTeamControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          InternTeamController,
          AsyncValue<PagedRows<TeamMember>>,
          PagedRows<TeamMember>,
          FutureOr<PagedRows<TeamMember>>,
          String
        > {
  InternTeamControllerFamily._()
    : super(
        retry: noRetry,
        name: r'internTeamControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Who works in the intern's team, page by page; with a [search], those with
  /// it in their name or μID.

  InternTeamControllerProvider call(String search) =>
      InternTeamControllerProvider._(argument: search, from: this);

  @override
  String toString() => r'internTeamControllerProvider';
}

/// Who works in the intern's team, page by page; with a [search], those with
/// it in their name or μID.

abstract class _$InternTeamController
    extends $AsyncNotifier<PagedRows<TeamMember>> {
  late final _$args = ref.$arg as String;
  String get search => _$args;

  FutureOr<PagedRows<TeamMember>> build(String search);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<PagedRows<TeamMember>>, PagedRows<TeamMember>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedRows<TeamMember>>,
                PagedRows<TeamMember>
              >,
              AsyncValue<PagedRows<TeamMember>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
