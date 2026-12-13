// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approval_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the Approvals page searches for: '' for every request. Each list is
/// loaded for it apart (`approvalListControllerProvider(list, search: …)`),
/// so its rows and its count are the matches, and one search's rows never
/// show under another.

@ProviderFor(ApprovalSearch)
final approvalSearchProvider = ApprovalSearchProvider._();

/// What the Approvals page searches for: '' for every request. Each list is
/// loaded for it apart (`approvalListControllerProvider(list, search: …)`),
/// so its rows and its count are the matches, and one search's rows never
/// show under another.
final class ApprovalSearchProvider
    extends $NotifierProvider<ApprovalSearch, String> {
  /// What the Approvals page searches for: '' for every request. Each list is
  /// loaded for it apart (`approvalListControllerProvider(list, search: …)`),
  /// so its rows and its count are the matches, and one search's rows never
  /// show under another.
  ApprovalSearchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'approvalSearchProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$approvalSearchHash();

  @$internal
  @override
  ApprovalSearch create() => ApprovalSearch();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$approvalSearchHash() => r'ed2815640a30ec55481ee2ed2779280b8f3a90d0';

/// What the Approvals page searches for: '' for every request. Each list is
/// loaded for it apart (`approvalListControllerProvider(list, search: …)`),
/// so its rows and its count are the matches, and one search's rows never
/// show under another.

abstract class _$ApprovalSearch extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// One of the inbox's lists, page by page. A decision takes its row out
/// where it is, so an Admin working down the list keeps their place; a
/// refusal (usually someone else decided first) reloads the list.

@ProviderFor(ApprovalListController)
final approvalListControllerProvider = ApprovalListControllerFamily._();

/// One of the inbox's lists, page by page. A decision takes its row out
/// where it is, so an Admin working down the list keeps their place; a
/// refusal (usually someone else decided first) reloads the list.
final class ApprovalListControllerProvider
    extends $AsyncNotifierProvider<ApprovalListController, ApprovalListView> {
  /// One of the inbox's lists, page by page. A decision takes its row out
  /// where it is, so an Admin working down the list keeps their place; a
  /// refusal (usually someone else decided first) reloads the list.
  ApprovalListControllerProvider._({
    required ApprovalListControllerFamily super.from,
    required (ApprovalList, {String search}) super.argument,
  }) : super(
         retry: noRetry,
         name: r'approvalListControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$approvalListControllerHash();

  @override
  String toString() {
    return r'approvalListControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ApprovalListController create() => ApprovalListController();

  @override
  bool operator ==(Object other) {
    return other is ApprovalListControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$approvalListControllerHash() =>
    r'61be91d68c8e233dd4d1f295a1fb78197104ab78';

/// One of the inbox's lists, page by page. A decision takes its row out
/// where it is, so an Admin working down the list keeps their place; a
/// refusal (usually someone else decided first) reloads the list.

final class ApprovalListControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ApprovalListController,
          AsyncValue<ApprovalListView>,
          ApprovalListView,
          FutureOr<ApprovalListView>,
          (ApprovalList, {String search})
        > {
  ApprovalListControllerFamily._()
    : super(
        retry: noRetry,
        name: r'approvalListControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One of the inbox's lists, page by page. A decision takes its row out
  /// where it is, so an Admin working down the list keeps their place; a
  /// refusal (usually someone else decided first) reloads the list.

  ApprovalListControllerProvider call(
    ApprovalList list, {
    String search = '',
  }) => ApprovalListControllerProvider._(
    argument: (list, search: search),
    from: this,
  );

  @override
  String toString() => r'approvalListControllerProvider';
}

/// One of the inbox's lists, page by page. A decision takes its row out
/// where it is, so an Admin working down the list keeps their place; a
/// refusal (usually someone else decided first) reloads the list.

abstract class _$ApprovalListController
    extends $AsyncNotifier<ApprovalListView> {
  late final _$args = ref.$arg as (ApprovalList, {String search});
  ApprovalList get list => _$args.$1;
  String get search => _$args.search;

  FutureOr<ApprovalListView> build(ApprovalList list, {String search = ''});
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<ApprovalListView>, ApprovalListView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ApprovalListView>, ApprovalListView>,
              AsyncValue<ApprovalListView>,
              Object?,
              Object?
            >;
    return element.handleCreate(
      ref,
      () => build(_$args.$1, search: _$args.search),
    );
  }
}
