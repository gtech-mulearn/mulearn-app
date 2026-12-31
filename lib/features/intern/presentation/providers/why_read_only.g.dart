// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'why_read_only.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Why the intern can't add or change anything now, as a sentence. Null when
/// they can, and while it isn't known: the backend refuses what isn't
/// allowed.
///
/// Their status doesn't tell whether the internship has started, or ended
/// just now. The backend says so when it is asked what a timesheet can name,
/// and refuses leave, reviews and changes to tasks for the same reason.

@ProviderFor(whyReadOnly)
final whyReadOnlyProvider = WhyReadOnlyProvider._();

/// Why the intern can't add or change anything now, as a sentence. Null when
/// they can, and while it isn't known: the backend refuses what isn't
/// allowed.
///
/// Their status doesn't tell whether the internship has started, or ended
/// just now. The backend says so when it is asked what a timesheet can name,
/// and refuses leave, reviews and changes to tasks for the same reason.

final class WhyReadOnlyProvider
    extends $FunctionalProvider<String?, String?, String?>
    with $Provider<String?> {
  /// Why the intern can't add or change anything now, as a sentence. Null when
  /// they can, and while it isn't known: the backend refuses what isn't
  /// allowed.
  ///
  /// Their status doesn't tell whether the internship has started, or ended
  /// just now. The backend says so when it is asked what a timesheet can name,
  /// and refuses leave, reviews and changes to tasks for the same reason.
  WhyReadOnlyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'whyReadOnlyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$whyReadOnlyHash();

  @$internal
  @override
  $ProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String? create(Ref ref) {
    return whyReadOnly(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$whyReadOnlyHash() => r'fa79a1803d36f0f703fc95d901bba4d4939708ff';
