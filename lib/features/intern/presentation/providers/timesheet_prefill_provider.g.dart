// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timesheet_prefill_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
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
