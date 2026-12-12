// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_log_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(errorLogRepository)
final errorLogRepositoryProvider = ErrorLogRepositoryProvider._();

final class ErrorLogRepositoryProvider
    extends
        $FunctionalProvider<
          ErrorLogRepository,
          ErrorLogRepository,
          ErrorLogRepository
        >
    with $Provider<ErrorLogRepository> {
  ErrorLogRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'errorLogRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$errorLogRepositoryHash();

  @$internal
  @override
  $ProviderElement<ErrorLogRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ErrorLogRepository create(Ref ref) {
    return errorLogRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ErrorLogRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ErrorLogRepository>(value),
    );
  }
}

String _$errorLogRepositoryHash() =>
    r'695f49bb8a6d3307864909823f730d05839b4450';

/// Every logged backend error, the most recent first. The whole log comes
/// at once (mulearnbackend#3516); it is dropped when the screen closes.

@ProviderFor(errorLogEntries)
final errorLogEntriesProvider = ErrorLogEntriesProvider._();

/// Every logged backend error, the most recent first. The whole log comes
/// at once (mulearnbackend#3516); it is dropped when the screen closes.

final class ErrorLogEntriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ErrorLogEntry>>,
          List<ErrorLogEntry>,
          FutureOr<List<ErrorLogEntry>>
        >
    with
        $FutureModifier<List<ErrorLogEntry>>,
        $FutureProvider<List<ErrorLogEntry>> {
  /// Every logged backend error, the most recent first. The whole log comes
  /// at once (mulearnbackend#3516); it is dropped when the screen closes.
  ErrorLogEntriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'errorLogEntriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$errorLogEntriesHash();

  @$internal
  @override
  $FutureProviderElement<List<ErrorLogEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ErrorLogEntry>> create(Ref ref) {
    return errorLogEntries(ref);
  }
}

String _$errorLogEntriesHash() => r'2cdbb1e3eb441540dd6e575a1c23c5522e975f8f';

/// Figures about the whole log, for the summary at the top.

@ProviderFor(errorLogSummary)
final errorLogSummaryProvider = ErrorLogSummaryProvider._();

/// Figures about the whole log, for the summary at the top.

final class ErrorLogSummaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<ErrorLogSummary>,
          ErrorLogSummary,
          FutureOr<ErrorLogSummary>
        >
    with $FutureModifier<ErrorLogSummary>, $FutureProvider<ErrorLogSummary> {
  /// Figures about the whole log, for the summary at the top.
  ErrorLogSummaryProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'errorLogSummaryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$errorLogSummaryHash();

  @$internal
  @override
  $FutureProviderElement<ErrorLogSummary> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ErrorLogSummary> create(Ref ref) {
    return errorLogSummary(ref);
  }
}

String _$errorLogSummaryHash() => r'07eec385fc3776a3a7fce8ad6f2613aa8f87e9f2';
