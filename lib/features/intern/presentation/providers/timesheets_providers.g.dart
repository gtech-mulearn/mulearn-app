// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timesheets_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The timesheets of a month, given by its first day; the latest day first.

@ProviderFor(monthTimesheets)
final monthTimesheetsProvider = MonthTimesheetsFamily._();

/// The timesheets of a month, given by its first day; the latest day first.

final class MonthTimesheetsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<InternTimesheet>>,
          List<InternTimesheet>,
          FutureOr<List<InternTimesheet>>
        >
    with
        $FutureModifier<List<InternTimesheet>>,
        $FutureProvider<List<InternTimesheet>> {
  /// The timesheets of a month, given by its first day; the latest day first.
  MonthTimesheetsProvider._({
    required MonthTimesheetsFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: noRetry,
         name: r'monthTimesheetsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$monthTimesheetsHash();

  @override
  String toString() {
    return r'monthTimesheetsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<InternTimesheet>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<InternTimesheet>> create(Ref ref) {
    final argument = this.argument as DateTime;
    return monthTimesheets(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MonthTimesheetsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$monthTimesheetsHash() => r'dd99e068681ec6e97b770ea5604348815e3a46d6';

/// The timesheets of a month, given by its first day; the latest day first.

final class MonthTimesheetsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<InternTimesheet>>, DateTime> {
  MonthTimesheetsFamily._()
    : super(
        retry: noRetry,
        name: r'monthTimesheetsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The timesheets of a month, given by its first day; the latest day first.

  MonthTimesheetsProvider call(DateTime month) =>
      MonthTimesheetsProvider._(argument: month, from: this);

  @override
  String toString() => r'monthTimesheetsProvider';
}

/// All of the intern's timesheets, page by page, the latest day first.

@ProviderFor(InternTimesheetsController)
final internTimesheetsControllerProvider =
    InternTimesheetsControllerProvider._();

/// All of the intern's timesheets, page by page, the latest day first.
final class InternTimesheetsControllerProvider
    extends
        $AsyncNotifierProvider<
          InternTimesheetsController,
          PagedRows<InternTimesheet>
        > {
  /// All of the intern's timesheets, page by page, the latest day first.
  InternTimesheetsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'internTimesheetsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$internTimesheetsControllerHash();

  @$internal
  @override
  InternTimesheetsController create() => InternTimesheetsController();
}

String _$internTimesheetsControllerHash() =>
    r'7e9bf65f17df18be3779659b97c70c54eaf28cb9';

/// All of the intern's timesheets, page by page, the latest day first.

abstract class _$InternTimesheetsController
    extends $AsyncNotifier<PagedRows<InternTimesheet>> {
  FutureOr<PagedRows<InternTimesheet>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PagedRows<InternTimesheet>>,
              PagedRows<InternTimesheet>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedRows<InternTimesheet>>,
                PagedRows<InternTimesheet>
              >,
              AsyncValue<PagedRows<InternTimesheet>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// One of the intern's timesheets, fresh from the backend.

@ProviderFor(internTimesheet)
final internTimesheetProvider = InternTimesheetFamily._();

/// One of the intern's timesheets, fresh from the backend.

final class InternTimesheetProvider
    extends
        $FunctionalProvider<
          AsyncValue<InternTimesheet>,
          InternTimesheet,
          FutureOr<InternTimesheet>
        >
    with $FutureModifier<InternTimesheet>, $FutureProvider<InternTimesheet> {
  /// One of the intern's timesheets, fresh from the backend.
  InternTimesheetProvider._({
    required InternTimesheetFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'internTimesheetProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$internTimesheetHash();

  @override
  String toString() {
    return r'internTimesheetProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<InternTimesheet> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<InternTimesheet> create(Ref ref) {
    final argument = this.argument as String;
    return internTimesheet(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is InternTimesheetProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$internTimesheetHash() => r'b88f682275c6dd6842a58ee36a7010b10674dfbd';

/// One of the intern's timesheets, fresh from the backend.

final class InternTimesheetFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<InternTimesheet>, String> {
  InternTimesheetFamily._()
    : super(
        retry: noRetry,
        name: r'internTimesheetProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One of the intern's timesheets, fresh from the backend.

  InternTimesheetProvider call(String id) =>
      InternTimesheetProvider._(argument: id, from: this);

  @override
  String toString() => r'internTimesheetProvider';
}

/// What a new timesheet can name today, or why there can be none.

@ProviderFor(timesheetPrefill)
final timesheetPrefillProvider = TimesheetPrefillProvider._();

/// What a new timesheet can name today, or why there can be none.

final class TimesheetPrefillProvider
    extends
        $FunctionalProvider<
          AsyncValue<TimesheetPrefill>,
          TimesheetPrefill,
          FutureOr<TimesheetPrefill>
        >
    with $FutureModifier<TimesheetPrefill>, $FutureProvider<TimesheetPrefill> {
  /// What a new timesheet can name today, or why there can be none.
  TimesheetPrefillProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'timesheetPrefillProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timesheetPrefillHash();

  @$internal
  @override
  $FutureProviderElement<TimesheetPrefill> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<TimesheetPrefill> create(Ref ref) {
    return timesheetPrefill(ref);
  }
}

String _$timesheetPrefillHash() => r'80818872e1cffda4f1a962ac48457a5d2d8fc235';

/// Which days are logged, which still can be, and which are leave. Fails only
/// when it isn't known what is logged: without the rest, the backend decides.

@ProviderFor(timesheetDays)
final timesheetDaysProvider = TimesheetDaysProvider._();

/// Which days are logged, which still can be, and which are leave. Fails only
/// when it isn't known what is logged: without the rest, the backend decides.

final class TimesheetDaysProvider
    extends
        $FunctionalProvider<
          AsyncValue<TimesheetDays>,
          TimesheetDays,
          FutureOr<TimesheetDays>
        >
    with $FutureModifier<TimesheetDays>, $FutureProvider<TimesheetDays> {
  /// Which days are logged, which still can be, and which are leave. Fails only
  /// when it isn't known what is logged: without the rest, the backend decides.
  TimesheetDaysProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'timesheetDaysProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timesheetDaysHash();

  @$internal
  @override
  $FutureProviderElement<TimesheetDays> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<TimesheetDays> create(Ref ref) {
    return timesheetDays(ref);
  }
}

String _$timesheetDaysHash() => r'c02988143e7213b269828c926f94fb8302e4c2fd';

/// The days for the form that logs one: as they are now, not as the page
/// below last saw them.

@ProviderFor(timesheetLogForm)
final timesheetLogFormProvider = TimesheetLogFormProvider._();

/// The days for the form that logs one: as they are now, not as the page
/// below last saw them.

final class TimesheetLogFormProvider
    extends
        $FunctionalProvider<
          AsyncValue<TimesheetDays>,
          TimesheetDays,
          FutureOr<TimesheetDays>
        >
    with $FutureModifier<TimesheetDays>, $FutureProvider<TimesheetDays> {
  /// The days for the form that logs one: as they are now, not as the page
  /// below last saw them.
  TimesheetLogFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'timesheetLogFormProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timesheetLogFormHash();

  @$internal
  @override
  $FutureProviderElement<TimesheetDays> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<TimesheetDays> create(Ref ref) {
    return timesheetLogForm(ref);
  }
}

String _$timesheetLogFormHash() => r'8ae9abd2f8d1cc77476e77f95a5aaf2bea811844';

/// The timesheet for the form that changes it, as it is now: the fields are
/// filled in only once.

@ProviderFor(timesheetEditForm)
final timesheetEditFormProvider = TimesheetEditFormFamily._();

/// The timesheet for the form that changes it, as it is now: the fields are
/// filled in only once.

final class TimesheetEditFormProvider
    extends
        $FunctionalProvider<
          AsyncValue<InternTimesheet>,
          InternTimesheet,
          FutureOr<InternTimesheet>
        >
    with $FutureModifier<InternTimesheet>, $FutureProvider<InternTimesheet> {
  /// The timesheet for the form that changes it, as it is now: the fields are
  /// filled in only once.
  TimesheetEditFormProvider._({
    required TimesheetEditFormFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'timesheetEditFormProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$timesheetEditFormHash();

  @override
  String toString() {
    return r'timesheetEditFormProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<InternTimesheet> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<InternTimesheet> create(Ref ref) {
    final argument = this.argument as String;
    return timesheetEditForm(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TimesheetEditFormProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$timesheetEditFormHash() => r'085c69faf37a2c5ec4cc4e7b499e2fdb00a07bce';

/// The timesheet for the form that changes it, as it is now: the fields are
/// filled in only once.

final class TimesheetEditFormFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<InternTimesheet>, String> {
  TimesheetEditFormFamily._()
    : super(
        retry: noRetry,
        name: r'timesheetEditFormProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The timesheet for the form that changes it, as it is now: the fields are
  /// filled in only once.

  TimesheetEditFormProvider call(String id) =>
      TimesheetEditFormProvider._(argument: id, from: this);

  @override
  String toString() => r'timesheetEditFormProvider';
}

/// Logs and changes timesheets.

@ProviderFor(TimesheetActions)
final timesheetActionsProvider = TimesheetActionsProvider._();

/// Logs and changes timesheets.
final class TimesheetActionsProvider
    extends $NotifierProvider<TimesheetActions, void> {
  /// Logs and changes timesheets.
  TimesheetActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timesheetActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timesheetActionsHash();

  @$internal
  @override
  TimesheetActions create() => TimesheetActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$timesheetActionsHash() => r'516469790e3b7b28887a98a6df207de88a757dbd';

/// Logs and changes timesheets.

abstract class _$TimesheetActions extends $Notifier<void> {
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
