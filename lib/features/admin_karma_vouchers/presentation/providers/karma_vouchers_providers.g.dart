// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'karma_vouchers_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Vouchers matching [search] (empty: all), newest first, page by page.
/// Loads on open, on pull-to-refresh and on scroll-to-end; nothing polls.

@ProviderFor(KarmaVouchersController)
final karmaVouchersControllerProvider = KarmaVouchersControllerFamily._();

/// Vouchers matching [search] (empty: all), newest first, page by page.
/// Loads on open, on pull-to-refresh and on scroll-to-end; nothing polls.
final class KarmaVouchersControllerProvider
    extends $AsyncNotifierProvider<KarmaVouchersController, KarmaVouchersView> {
  /// Vouchers matching [search] (empty: all), newest first, page by page.
  /// Loads on open, on pull-to-refresh and on scroll-to-end; nothing polls.
  KarmaVouchersControllerProvider._({
    required KarmaVouchersControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'karmaVouchersControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$karmaVouchersControllerHash();

  @override
  String toString() {
    return r'karmaVouchersControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  KarmaVouchersController create() => KarmaVouchersController();

  @override
  bool operator ==(Object other) {
    return other is KarmaVouchersControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$karmaVouchersControllerHash() =>
    r'9cf19f368db035fa0783457f08466260f6377089';

/// Vouchers matching [search] (empty: all), newest first, page by page.
/// Loads on open, on pull-to-refresh and on scroll-to-end; nothing polls.

final class KarmaVouchersControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          KarmaVouchersController,
          AsyncValue<KarmaVouchersView>,
          KarmaVouchersView,
          FutureOr<KarmaVouchersView>,
          String
        > {
  KarmaVouchersControllerFamily._()
    : super(
        retry: noRetry,
        name: r'karmaVouchersControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Vouchers matching [search] (empty: all), newest first, page by page.
  /// Loads on open, on pull-to-refresh and on scroll-to-end; nothing polls.

  KarmaVouchersControllerProvider call(String search) =>
      KarmaVouchersControllerProvider._(argument: search, from: this);

  @override
  String toString() => r'karmaVouchersControllerProvider';
}

/// Vouchers matching [search] (empty: all), newest first, page by page.
/// Loads on open, on pull-to-refresh and on scroll-to-end; nothing polls.

abstract class _$KarmaVouchersController
    extends $AsyncNotifier<KarmaVouchersView> {
  late final _$args = ref.$arg as String;
  String get search => _$args;

  FutureOr<KarmaVouchersView> build(String search);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<KarmaVouchersView>, KarmaVouchersView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<KarmaVouchersView>, KarmaVouchersView>,
              AsyncValue<KarmaVouchersView>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// Issue, edit and delete. Each success reloads the voucher list; so does a
/// refusal that isn't about the form, since the usual cause is the voucher
/// having been claimed or deleted meanwhile. Rethrows the backend's error.

@ProviderFor(KarmaVoucherActions)
final karmaVoucherActionsProvider = KarmaVoucherActionsProvider._();

/// Issue, edit and delete. Each success reloads the voucher list; so does a
/// refusal that isn't about the form, since the usual cause is the voucher
/// having been claimed or deleted meanwhile. Rethrows the backend's error.
final class KarmaVoucherActionsProvider
    extends $NotifierProvider<KarmaVoucherActions, void> {
  /// Issue, edit and delete. Each success reloads the voucher list; so does a
  /// refusal that isn't about the form, since the usual cause is the voucher
  /// having been claimed or deleted meanwhile. Rethrows the backend's error.
  KarmaVoucherActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'karmaVoucherActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$karmaVoucherActionsHash();

  @$internal
  @override
  KarmaVoucherActions create() => KarmaVoucherActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$karmaVoucherActionsHash() =>
    r'ef2d1c9b5f775c0640353e07ca6ec894b21d4788';

/// Issue, edit and delete. Each success reloads the voucher list; so does a
/// refusal that isn't about the form, since the usual cause is the voucher
/// having been claimed or deleted meanwhile. Rethrows the backend's error.

abstract class _$KarmaVoucherActions extends $Notifier<void> {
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
