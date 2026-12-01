// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campus_overview_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(campusSummary)
final campusSummaryProvider = CampusSummaryProvider._();

final class CampusSummaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<CampusSummary>,
          CampusSummary,
          FutureOr<CampusSummary>
        >
    with $FutureModifier<CampusSummary>, $FutureProvider<CampusSummary> {
  CampusSummaryProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'campusSummaryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$campusSummaryHash();

  @$internal
  @override
  $FutureProviderElement<CampusSummary> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CampusSummary> create(Ref ref) {
    return campusSummary(ref);
  }
}

String _$campusSummaryHash() => r'fc50a5be63f5c2a1ee25ced94d97b80d9bc0f898';

@ProviderFor(campusDetails)
final campusDetailsProvider = CampusDetailsProvider._();

final class CampusDetailsProvider
    extends
        $FunctionalProvider<
          AsyncValue<CampusDetails>,
          CampusDetails,
          FutureOr<CampusDetails>
        >
    with $FutureModifier<CampusDetails>, $FutureProvider<CampusDetails> {
  CampusDetailsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'campusDetailsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$campusDetailsHash();

  @$internal
  @override
  $FutureProviderElement<CampusDetails> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CampusDetails> create(Ref ref) {
    return campusDetails(ref);
  }
}

String _$campusDetailsHash() => r'0ad4443a98eb81e3df01ef083d9d349a494780cf';

@ProviderFor(campusWeeklyKarma)
final campusWeeklyKarmaProvider = CampusWeeklyKarmaProvider._();

final class CampusWeeklyKarmaProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<KarmaDay>>,
          List<KarmaDay>,
          FutureOr<List<KarmaDay>>
        >
    with $FutureModifier<List<KarmaDay>>, $FutureProvider<List<KarmaDay>> {
  CampusWeeklyKarmaProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'campusWeeklyKarmaProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$campusWeeklyKarmaHash();

  @$internal
  @override
  $FutureProviderElement<List<KarmaDay>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<KarmaDay>> create(Ref ref) {
    return campusWeeklyKarma(ref);
  }
}

String _$campusWeeklyKarmaHash() => r'338247b6ddc28ced9894847e73d979c3897a1af0';

/// The five students with the most karma.

@ProviderFor(campusTopStudents)
final campusTopStudentsProvider = CampusTopStudentsProvider._();

/// The five students with the most karma.

final class CampusTopStudentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CampusStudent>>,
          List<CampusStudent>,
          FutureOr<List<CampusStudent>>
        >
    with
        $FutureModifier<List<CampusStudent>>,
        $FutureProvider<List<CampusStudent>> {
  /// The five students with the most karma.
  CampusTopStudentsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'campusTopStudentsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$campusTopStudentsHash();

  @$internal
  @override
  $FutureProviderElement<List<CampusStudent>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CampusStudent>> create(Ref ref) {
    return campusTopStudents(ref);
  }
}

String _$campusTopStudentsHash() => r'6e5c04a6d2d134d3772ebc92ab3eda13ebe795ef';
