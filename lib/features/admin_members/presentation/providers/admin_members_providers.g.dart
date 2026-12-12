// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_members_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(adminMembersRepository)
final adminMembersRepositoryProvider = AdminMembersRepositoryProvider._();

final class AdminMembersRepositoryProvider
    extends
        $FunctionalProvider<
          AdminMembersRepository,
          AdminMembersRepository,
          AdminMembersRepository
        >
    with $Provider<AdminMembersRepository> {
  AdminMembersRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminMembersRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminMembersRepositoryHash();

  @$internal
  @override
  $ProviderElement<AdminMembersRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AdminMembersRepository create(Ref ref) {
    return adminMembersRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminMembersRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminMembersRepository>(value),
    );
  }
}

String _$adminMembersRepositoryHash() =>
    r'0f5bce5eae6b0419c83de8966f11544eaa52b586';

/// The members list for one [search] and [sort], page by page. Loads on
/// open, on pull-to-refresh and on scroll-to-end; nothing polls. Each search
/// is kept a while, so going back to it shows it at once.

@ProviderFor(AdminMembersController)
final adminMembersControllerProvider = AdminMembersControllerFamily._();

/// The members list for one [search] and [sort], page by page. Loads on
/// open, on pull-to-refresh and on scroll-to-end; nothing polls. Each search
/// is kept a while, so going back to it shows it at once.
final class AdminMembersControllerProvider
    extends $AsyncNotifierProvider<AdminMembersController, MembersView> {
  /// The members list for one [search] and [sort], page by page. Loads on
  /// open, on pull-to-refresh and on scroll-to-end; nothing polls. Each search
  /// is kept a while, so going back to it shows it at once.
  AdminMembersControllerProvider._({
    required AdminMembersControllerFamily super.from,
    required ({String search, MemberSort sort}) super.argument,
  }) : super(
         retry: noRetry,
         name: r'adminMembersControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminMembersControllerHash();

  @override
  String toString() {
    return r'adminMembersControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  AdminMembersController create() => AdminMembersController();

  @override
  bool operator ==(Object other) {
    return other is AdminMembersControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminMembersControllerHash() =>
    r'bba38b17758a1acdfa93b608f02ee70696de193b';

/// The members list for one [search] and [sort], page by page. Loads on
/// open, on pull-to-refresh and on scroll-to-end; nothing polls. Each search
/// is kept a while, so going back to it shows it at once.

final class AdminMembersControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AdminMembersController,
          AsyncValue<MembersView>,
          MembersView,
          FutureOr<MembersView>,
          ({String search, MemberSort sort})
        > {
  AdminMembersControllerFamily._()
    : super(
        retry: noRetry,
        name: r'adminMembersControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The members list for one [search] and [sort], page by page. Loads on
  /// open, on pull-to-refresh and on scroll-to-end; nothing polls. Each search
  /// is kept a while, so going back to it shows it at once.

  AdminMembersControllerProvider call({
    required String search,
    required MemberSort sort,
  }) => AdminMembersControllerProvider._(
    argument: (search: search, sort: sort),
    from: this,
  );

  @override
  String toString() => r'adminMembersControllerProvider';
}

/// The members list for one [search] and [sort], page by page. Loads on
/// open, on pull-to-refresh and on scroll-to-end; nothing polls. Each search
/// is kept a while, so going back to it shows it at once.

abstract class _$AdminMembersController extends $AsyncNotifier<MembersView> {
  late final _$args = ref.$arg as ({String search, MemberSort sort});
  String get search => _$args.search;
  MemberSort get sort => _$args.sort;

  FutureOr<MembersView> build({
    required String search,
    required MemberSort sort,
  });
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<MembersView>, MembersView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MembersView>, MembersView>,
              AsyncValue<MembersView>,
              Object?,
              Object?
            >;
    return element.handleCreate(
      ref,
      () => build(search: _$args.search, sort: _$args.sort),
    );
  }
}

/// One member, loaded each time their page opens and after each role
/// change.

@ProviderFor(adminMember)
final adminMemberProvider = AdminMemberFamily._();

/// One member, loaded each time their page opens and after each role
/// change.

final class AdminMemberProvider
    extends
        $FunctionalProvider<
          AsyncValue<AdminMember>,
          AdminMember,
          FutureOr<AdminMember>
        >
    with $FutureModifier<AdminMember>, $FutureProvider<AdminMember> {
  /// One member, loaded each time their page opens and after each role
  /// change.
  AdminMemberProvider._({
    required AdminMemberFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'adminMemberProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminMemberHash();

  @override
  String toString() {
    return r'adminMemberProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AdminMember> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AdminMember> create(Ref ref) {
    final argument = this.argument as String;
    return adminMember(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminMemberProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminMemberHash() => r'53e83147bbddd6283a81f9f25543fe385ea6fd3e';

/// One member, loaded each time their page opens and after each role
/// change.

final class AdminMemberFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AdminMember>, String> {
  AdminMemberFamily._()
    : super(
        retry: noRetry,
        name: r'adminMemberProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One member, loaded each time their page opens and after each role
  /// change.

  AdminMemberProvider call(String userId) =>
      AdminMemberProvider._(argument: userId, from: this);

  @override
  String toString() => r'adminMemberProvider';
}

/// A member's organisations and interest groups; null when the user search
/// doesn't find them.

@ProviderFor(adminMemberLinks)
final adminMemberLinksProvider = AdminMemberLinksFamily._();

/// A member's organisations and interest groups; null when the user search
/// doesn't find them.

final class AdminMemberLinksProvider
    extends
        $FunctionalProvider<
          AsyncValue<MemberLinks?>,
          MemberLinks?,
          FutureOr<MemberLinks?>
        >
    with $FutureModifier<MemberLinks?>, $FutureProvider<MemberLinks?> {
  /// A member's organisations and interest groups; null when the user search
  /// doesn't find them.
  AdminMemberLinksProvider._({
    required AdminMemberLinksFamily super.from,
    required ({String userId, String muid}) super.argument,
  }) : super(
         retry: noRetry,
         name: r'adminMemberLinksProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminMemberLinksHash();

  @override
  String toString() {
    return r'adminMemberLinksProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<MemberLinks?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MemberLinks?> create(Ref ref) {
    final argument = this.argument as ({String userId, String muid});
    return adminMemberLinks(ref, userId: argument.userId, muid: argument.muid);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminMemberLinksProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminMemberLinksHash() => r'dbb0ae2c548f276e915545c783b94afb286ff04b';

/// A member's organisations and interest groups; null when the user search
/// doesn't find them.

final class AdminMemberLinksFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<MemberLinks?>,
          ({String userId, String muid})
        > {
  AdminMemberLinksFamily._()
    : super(
        retry: noRetry,
        name: r'adminMemberLinksProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// A member's organisations and interest groups; null when the user search
  /// doesn't find them.

  AdminMemberLinksProvider call({
    required String userId,
    required String muid,
  }) => AdminMemberLinksProvider._(
    argument: (userId: userId, muid: muid),
    from: this,
  );

  @override
  String toString() => r'adminMemberLinksProvider';
}

/// Every role on the platform, by title: names the roles on a member's page
/// and fills the add-role sheet. Kept a while, so moving between members
/// doesn't ask again.

@ProviderFor(adminRoles)
final adminRolesProvider = AdminRolesProvider._();

/// Every role on the platform, by title: names the roles on a member's page
/// and fills the add-role sheet. Kept a while, so moving between members
/// doesn't ask again.

final class AdminRolesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<AdminRole>>,
          List<AdminRole>,
          FutureOr<List<AdminRole>>
        >
    with $FutureModifier<List<AdminRole>>, $FutureProvider<List<AdminRole>> {
  /// Every role on the platform, by title: names the roles on a member's page
  /// and fills the add-role sheet. Kept a while, so moving between members
  /// doesn't ask again.
  AdminRolesProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'adminRolesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminRolesHash();

  @$internal
  @override
  $FutureProviderElement<List<AdminRole>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<AdminRole>> create(Ref ref) {
    return adminRoles(ref);
  }
}

String _$adminRolesHash() => r'158aad06f9368adae28bc0c585ae5fe941a7c9b4';

/// Adds and removes a member's roles. Each reloads the member afterwards,
/// after a refusal too. Its state is the members with a change on its way,
/// whose role controls wait for it. Throws `ApiException`.

@ProviderFor(AdminMemberRoleActions)
final adminMemberRoleActionsProvider = AdminMemberRoleActionsProvider._();

/// Adds and removes a member's roles. Each reloads the member afterwards,
/// after a refusal too. Its state is the members with a change on its way,
/// whose role controls wait for it. Throws `ApiException`.
final class AdminMemberRoleActionsProvider
    extends $NotifierProvider<AdminMemberRoleActions, Set<String>> {
  /// Adds and removes a member's roles. Each reloads the member afterwards,
  /// after a refusal too. Its state is the members with a change on its way,
  /// whose role controls wait for it. Throws `ApiException`.
  AdminMemberRoleActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminMemberRoleActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminMemberRoleActionsHash();

  @$internal
  @override
  AdminMemberRoleActions create() => AdminMemberRoleActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$adminMemberRoleActionsHash() =>
    r'c28c472bfd33f790957a1e3679018f3a4df5ba16';

/// Adds and removes a member's roles. Each reloads the member afterwards,
/// after a refusal too. Its state is the members with a change on its way,
/// whose role controls wait for it. Throws `ApiException`.

abstract class _$AdminMemberRoleActions extends $Notifier<Set<String>> {
  Set<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Set<String>, Set<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<String>, Set<String>>,
              Set<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
