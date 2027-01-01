// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'india_today.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The day it is in India, for whatever depends on it: what is due today,
/// which days can be logged. Someone who comes back to the app on another day
/// finds everything that watches this up to date. Who has it open at midnight
/// does after a pull (`reloadInWorkspace`): nothing here loads by a timer.

@ProviderFor(indiaToday)
final indiaTodayProvider = IndiaTodayProvider._();

/// The day it is in India, for whatever depends on it: what is due today,
/// which days can be logged. Someone who comes back to the app on another day
/// finds everything that watches this up to date. Who has it open at midnight
/// does after a pull (`reloadInWorkspace`): nothing here loads by a timer.

final class IndiaTodayProvider
    extends $FunctionalProvider<DateTime, DateTime, DateTime>
    with $Provider<DateTime> {
  /// The day it is in India, for whatever depends on it: what is due today,
  /// which days can be logged. Someone who comes back to the app on another day
  /// finds everything that watches this up to date. Who has it open at midnight
  /// does after a pull (`reloadInWorkspace`): nothing here loads by a timer.
  IndiaTodayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'indiaTodayProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$indiaTodayHash();

  @$internal
  @override
  $ProviderElement<DateTime> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DateTime create(Ref ref) {
    return indiaToday(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$indiaTodayHash() => r'924e4f7a248e0d7da41ee8e5b544c620d4a50454';
