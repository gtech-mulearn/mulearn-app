// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_update_remote_datasource.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appUpdateRemoteDataSource)
final appUpdateRemoteDataSourceProvider = AppUpdateRemoteDataSourceProvider._();

final class AppUpdateRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          AppUpdateRemoteDataSource,
          AppUpdateRemoteDataSource,
          AppUpdateRemoteDataSource
        >
    with $Provider<AppUpdateRemoteDataSource> {
  AppUpdateRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appUpdateRemoteDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appUpdateRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<AppUpdateRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AppUpdateRemoteDataSource create(Ref ref) {
    return appUpdateRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppUpdateRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppUpdateRemoteDataSource>(value),
    );
  }
}

String _$appUpdateRemoteDataSourceHash() =>
    r'5c83a83b90a60eb5139c07eac24dc7547294c8f3';
