// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_organisations_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(adminOrganisationsRepository)
final adminOrganisationsRepositoryProvider =
    AdminOrganisationsRepositoryProvider._();

final class AdminOrganisationsRepositoryProvider
    extends
        $FunctionalProvider<
          AdminOrganisationsRepository,
          AdminOrganisationsRepository,
          AdminOrganisationsRepository
        >
    with $Provider<AdminOrganisationsRepository> {
  AdminOrganisationsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminOrganisationsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminOrganisationsRepositoryHash();

  @$internal
  @override
  $ProviderElement<AdminOrganisationsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AdminOrganisationsRepository create(Ref ref) {
    return adminOrganisationsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminOrganisationsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminOrganisationsRepository>(value),
    );
  }
}

String _$adminOrganisationsRepositoryHash() =>
    r'93d13ffa86dca2c1ee1068780e86249f5efd1d2d';

/// One kind's organisations for one [search], most karma first, page by
/// page. Loads on open, on pull-to-refresh and on scroll-to-end; nothing
/// polls. Each kind and search is kept a while, so switching back shows it
/// at once.

@ProviderFor(AdminOrganisationsController)
final adminOrganisationsControllerProvider =
    AdminOrganisationsControllerFamily._();

/// One kind's organisations for one [search], most karma first, page by
/// page. Loads on open, on pull-to-refresh and on scroll-to-end; nothing
/// polls. Each kind and search is kept a while, so switching back shows it
/// at once.
final class AdminOrganisationsControllerProvider
    extends
        $AsyncNotifierProvider<
          AdminOrganisationsController,
          OrganisationsView
        > {
  /// One kind's organisations for one [search], most karma first, page by
  /// page. Loads on open, on pull-to-refresh and on scroll-to-end; nothing
  /// polls. Each kind and search is kept a while, so switching back shows it
  /// at once.
  AdminOrganisationsControllerProvider._({
    required AdminOrganisationsControllerFamily super.from,
    required ({AdminOrgType type, String search}) super.argument,
  }) : super(
         retry: noRetry,
         name: r'adminOrganisationsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminOrganisationsControllerHash();

  @override
  String toString() {
    return r'adminOrganisationsControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  AdminOrganisationsController create() => AdminOrganisationsController();

  @override
  bool operator ==(Object other) {
    return other is AdminOrganisationsControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminOrganisationsControllerHash() =>
    r'9d7154d8359211a1fc377c21ecbd5c67c89bf5ab';

/// One kind's organisations for one [search], most karma first, page by
/// page. Loads on open, on pull-to-refresh and on scroll-to-end; nothing
/// polls. Each kind and search is kept a while, so switching back shows it
/// at once.

final class AdminOrganisationsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AdminOrganisationsController,
          AsyncValue<OrganisationsView>,
          OrganisationsView,
          FutureOr<OrganisationsView>,
          ({AdminOrgType type, String search})
        > {
  AdminOrganisationsControllerFamily._()
    : super(
        retry: noRetry,
        name: r'adminOrganisationsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One kind's organisations for one [search], most karma first, page by
  /// page. Loads on open, on pull-to-refresh and on scroll-to-end; nothing
  /// polls. Each kind and search is kept a while, so switching back shows it
  /// at once.

  AdminOrganisationsControllerProvider call({
    required AdminOrgType type,
    required String search,
  }) => AdminOrganisationsControllerProvider._(
    argument: (type: type, search: search),
    from: this,
  );

  @override
  String toString() => r'adminOrganisationsControllerProvider';
}

/// One kind's organisations for one [search], most karma first, page by
/// page. Loads on open, on pull-to-refresh and on scroll-to-end; nothing
/// polls. Each kind and search is kept a while, so switching back shows it
/// at once.

abstract class _$AdminOrganisationsController
    extends $AsyncNotifier<OrganisationsView> {
  late final _$args = ref.$arg as ({AdminOrgType type, String search});
  AdminOrgType get type => _$args.type;
  String get search => _$args.search;

  FutureOr<OrganisationsView> build({
    required AdminOrgType type,
    required String search,
  });
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<OrganisationsView>, OrganisationsView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<OrganisationsView>, OrganisationsView>,
              AsyncValue<OrganisationsView>,
              Object?,
              Object?
            >;
    return element.handleCreate(
      ref,
      () => build(type: _$args.type, search: _$args.search),
    );
  }
}

/// One organisation by code; null when no organisation has it.

@ProviderFor(adminOrganisation)
final adminOrganisationProvider = AdminOrganisationFamily._();

/// One organisation by code; null when no organisation has it.

final class AdminOrganisationProvider
    extends
        $FunctionalProvider<
          AsyncValue<AdminOrganisation?>,
          AdminOrganisation?,
          FutureOr<AdminOrganisation?>
        >
    with
        $FutureModifier<AdminOrganisation?>,
        $FutureProvider<AdminOrganisation?> {
  /// One organisation by code; null when no organisation has it.
  AdminOrganisationProvider._({
    required AdminOrganisationFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'adminOrganisationProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminOrganisationHash();

  @override
  String toString() {
    return r'adminOrganisationProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AdminOrganisation?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AdminOrganisation?> create(Ref ref) {
    final argument = this.argument as String;
    return adminOrganisation(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminOrganisationProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminOrganisationHash() => r'1ab333c0a9c217099ae7c6f5629ae7615c622909';

/// One organisation by code; null when no organisation has it.

final class AdminOrganisationFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AdminOrganisation?>, String> {
  AdminOrganisationFamily._()
    : super(
        retry: noRetry,
        name: r'adminOrganisationProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One organisation by code; null when no organisation has it.

  AdminOrganisationProvider call(String code) =>
      AdminOrganisationProvider._(argument: code, from: this);

  @override
  String toString() => r'adminOrganisationProvider';
}

/// The organisation's list row, for its type, when its page opened from a
/// link instead of the list: searched by code in each kind's list, within
/// its district. Null when it isn't found.

@ProviderFor(adminOrganisationRow)
final adminOrganisationRowProvider = AdminOrganisationRowFamily._();

/// The organisation's list row, for its type, when its page opened from a
/// link instead of the list: searched by code in each kind's list, within
/// its district. Null when it isn't found.

final class AdminOrganisationRowProvider
    extends
        $FunctionalProvider<
          AsyncValue<AdminOrgRow?>,
          AdminOrgRow?,
          FutureOr<AdminOrgRow?>
        >
    with $FutureModifier<AdminOrgRow?>, $FutureProvider<AdminOrgRow?> {
  /// The organisation's list row, for its type, when its page opened from a
  /// link instead of the list: searched by code in each kind's list, within
  /// its district. Null when it isn't found.
  AdminOrganisationRowProvider._({
    required AdminOrganisationRowFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'adminOrganisationRowProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminOrganisationRowHash();

  @override
  String toString() {
    return r'adminOrganisationRowProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AdminOrgRow?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AdminOrgRow?> create(Ref ref) {
    final argument = this.argument as String;
    return adminOrganisationRow(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminOrganisationRowProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminOrganisationRowHash() =>
    r'5c38dab597229800f14e63d166f7e0d501a2a791';

/// The organisation's list row, for its type, when its page opened from a
/// link instead of the list: searched by code in each kind's list, within
/// its district. Null when it isn't found.

final class AdminOrganisationRowFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AdminOrgRow?>, String> {
  AdminOrganisationRowFamily._()
    : super(
        retry: noRetry,
        name: r'adminOrganisationRowProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The organisation's list row, for its type, when its page opened from a
  /// link instead of the list: searched by code in each kind's list, within
  /// its district. Null when it isn't found.

  AdminOrganisationRowProvider call(String code) =>
      AdminOrganisationRowProvider._(argument: code, from: this);

  @override
  String toString() => r'adminOrganisationRowProvider';
}

/// Every affiliation, by name, for a college's edit. Kept a while.

@ProviderFor(adminAffiliations)
final adminAffiliationsProvider = AdminAffiliationsProvider._();

/// Every affiliation, by name, for a college's edit. Kept a while.

final class AdminAffiliationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<OrgChoice>>,
          List<OrgChoice>,
          FutureOr<List<OrgChoice>>
        >
    with $FutureModifier<List<OrgChoice>>, $FutureProvider<List<OrgChoice>> {
  /// Every affiliation, by name, for a college's edit. Kept a while.
  AdminAffiliationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'adminAffiliationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminAffiliationsHash();

  @$internal
  @override
  $FutureProviderElement<List<OrgChoice>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<OrgChoice>> create(Ref ref) {
    return adminAffiliations(ref);
  }
}

String _$adminAffiliationsHash() => r'0a5d28c8aa4fddfda4749b2e6b5cf8b9ace47738';

/// Districts matching [query] (two letters or more), to pick a location.
/// Each query is kept a while, so retyping costs no request.

@ProviderFor(adminLocationSearch)
final adminLocationSearchProvider = AdminLocationSearchFamily._();

/// Districts matching [query] (two letters or more), to pick a location.
/// Each query is kept a while, so retyping costs no request.

final class AdminLocationSearchProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<OrgChoice>>,
          List<OrgChoice>,
          FutureOr<List<OrgChoice>>
        >
    with $FutureModifier<List<OrgChoice>>, $FutureProvider<List<OrgChoice>> {
  /// Districts matching [query] (two letters or more), to pick a location.
  /// Each query is kept a while, so retyping costs no request.
  AdminLocationSearchProvider._({
    required AdminLocationSearchFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'adminLocationSearchProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminLocationSearchHash();

  @override
  String toString() {
    return r'adminLocationSearchProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<OrgChoice>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<OrgChoice>> create(Ref ref) {
    final argument = this.argument as String;
    return adminLocationSearch(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminLocationSearchProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminLocationSearchHash() =>
    r'f80d007aa953e91fcd2505f673dbfb346f94ed16';

/// Districts matching [query] (two letters or more), to pick a location.
/// Each query is kept a while, so retyping costs no request.

final class AdminLocationSearchFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<OrgChoice>>, String> {
  AdminLocationSearchFamily._()
    : super(
        retry: noRetry,
        name: r'adminLocationSearchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Districts matching [query] (two letters or more), to pick a location.
  /// Each query is kept a while, so retyping costs no request.

  AdminLocationSearchProvider call(String query) =>
      AdminLocationSearchProvider._(argument: query, from: this);

  @override
  String toString() => r'adminLocationSearchProvider';
}

/// Saves an organisation's details, then reloads it and the lists, after a
/// refusal too. Throws `ApiException`.

@ProviderFor(AdminOrganisationActions)
final adminOrganisationActionsProvider = AdminOrganisationActionsProvider._();

/// Saves an organisation's details, then reloads it and the lists, after a
/// refusal too. Throws `ApiException`.
final class AdminOrganisationActionsProvider
    extends $NotifierProvider<AdminOrganisationActions, void> {
  /// Saves an organisation's details, then reloads it and the lists, after a
  /// refusal too. Throws `ApiException`.
  AdminOrganisationActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminOrganisationActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminOrganisationActionsHash();

  @$internal
  @override
  AdminOrganisationActions create() => AdminOrganisationActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$adminOrganisationActionsHash() =>
    r'a88eb702ca238b74c0bc6b2f78faff77a40fb633';

/// Saves an organisation's details, then reloads it and the lists, after a
/// refusal too. Throws `ApiException`.

abstract class _$AdminOrganisationActions extends $Notifier<void> {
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
