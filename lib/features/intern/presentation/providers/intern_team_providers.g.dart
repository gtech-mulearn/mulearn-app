// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_team_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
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
    r'6d77b7d363df1408b573e0eb52376b259283d812';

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
