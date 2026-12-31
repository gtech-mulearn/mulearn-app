// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reviews_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The intern's monthly reviews, page by page, the latest month first.

@ProviderFor(InternReviewsController)
final internReviewsControllerProvider = InternReviewsControllerProvider._();

/// The intern's monthly reviews, page by page, the latest month first.
final class InternReviewsControllerProvider
    extends
        $AsyncNotifierProvider<
          InternReviewsController,
          PagedRows<MonthlyReview>
        > {
  /// The intern's monthly reviews, page by page, the latest month first.
  InternReviewsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'internReviewsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$internReviewsControllerHash();

  @$internal
  @override
  InternReviewsController create() => InternReviewsController();
}

String _$internReviewsControllerHash() =>
    r'7e6c0622c2901ac0c33e16fabc0bcdd6acaadd88';

/// The intern's monthly reviews, page by page, the latest month first.

abstract class _$InternReviewsController
    extends $AsyncNotifier<PagedRows<MonthlyReview>> {
  FutureOr<PagedRows<MonthlyReview>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PagedRows<MonthlyReview>>,
              PagedRows<MonthlyReview>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedRows<MonthlyReview>>,
                PagedRows<MonthlyReview>
              >,
              AsyncValue<PagedRows<MonthlyReview>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// One review, fresh from the backend.

@ProviderFor(internReview)
final internReviewProvider = InternReviewFamily._();

/// One review, fresh from the backend.

final class InternReviewProvider
    extends
        $FunctionalProvider<
          AsyncValue<MonthlyReview>,
          MonthlyReview,
          FutureOr<MonthlyReview>
        >
    with $FutureModifier<MonthlyReview>, $FutureProvider<MonthlyReview> {
  /// One review, fresh from the backend.
  InternReviewProvider._({
    required InternReviewFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'internReviewProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$internReviewHash();

  @override
  String toString() {
    return r'internReviewProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<MonthlyReview> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MonthlyReview> create(Ref ref) {
    final argument = this.argument as String;
    return internReview(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is InternReviewProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$internReviewHash() => r'7d1292f2a4ce0d39051376d1005ddbf0a3e8de74';

/// One review, fresh from the backend.

final class InternReviewFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<MonthlyReview>, String> {
  InternReviewFamily._()
    : super(
        retry: noRetry,
        name: r'internReviewProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One review, fresh from the backend.

  InternReviewProvider call(String id) =>
      InternReviewProvider._(argument: id, from: this);

  @override
  String toString() => r'internReviewProvider';
}

/// The month that can be reviewed now, or else the next one.

@ProviderFor(reviewMonth)
final reviewMonthProvider = ReviewMonthProvider._();

/// The month that can be reviewed now, or else the next one.

final class ReviewMonthProvider
    extends
        $FunctionalProvider<
          AsyncValue<ReviewMonth>,
          ReviewMonth,
          FutureOr<ReviewMonth>
        >
    with $FutureModifier<ReviewMonth>, $FutureProvider<ReviewMonth> {
  /// The month that can be reviewed now, or else the next one.
  ReviewMonthProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'reviewMonthProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewMonthHash();

  @$internal
  @override
  $FutureProviderElement<ReviewMonth> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ReviewMonth> create(Ref ref) {
    return reviewMonth(ref);
  }
}

String _$reviewMonthHash() => r'a412a63dfed0aab531098087091082fd2651ce5c';

/// The month and the review for the form, as they are now: the fields are
/// filled in only once.

@ProviderFor(reviewForm)
final reviewFormProvider = ReviewFormProvider._();

/// The month and the review for the form, as they are now: the fields are
/// filled in only once.

final class ReviewFormProvider
    extends
        $FunctionalProvider<
          AsyncValue<ReviewStart>,
          ReviewStart,
          FutureOr<ReviewStart>
        >
    with $FutureModifier<ReviewStart>, $FutureProvider<ReviewStart> {
  /// The month and the review for the form, as they are now: the fields are
  /// filled in only once.
  ReviewFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'reviewFormProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewFormHash();

  @$internal
  @override
  $FutureProviderElement<ReviewStart> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ReviewStart> create(Ref ref) {
    return reviewForm(ref);
  }
}

String _$reviewFormHash() => r'5164dd40654251bcaf306f2a8e098b27a076f1c0';

/// Sends reviews and changes them.

@ProviderFor(ReviewActions)
final reviewActionsProvider = ReviewActionsProvider._();

/// Sends reviews and changes them.
final class ReviewActionsProvider
    extends $NotifierProvider<ReviewActions, void> {
  /// Sends reviews and changes them.
  ReviewActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reviewActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewActionsHash();

  @$internal
  @override
  ReviewActions create() => ReviewActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$reviewActionsHash() => r'5930264919bd274b0307bd6b74ef63fb08818d06';

/// Sends reviews and changes them.

abstract class _$ReviewActions extends $Notifier<void> {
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
