import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:mulearn_app/core/app_update/app_update_controller.dart';
import 'package:mulearn_app/core/app_update/play_updates.dart';
import 'package:mulearn_app/core/config/app_version.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/external_links.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';

const versionPath = 'GET /api/v1/app/version/';

/// The backend's version settings: [android] and [ios] entries.
FakeResponse versions({
  Map<String, String> android = const {},
  Map<String, String> ios = const {},
}) => FakeResponse(200, {
  'hasError': false,
  'statusCode': 200,
  'message': {'general': <String>[]},
  'response': {'android': android, 'ios': ios},
});

/// Google Play as a test controls it.
class FakePlay implements PlayUpdates {
  FakePlay([this.offer]);

  PlayUpdate? offer;
  int immediateCalls = 0;
  int flexibleCalls = 0;
  int completeCalls = 0;

  /// When set, the next [check] waits for it.
  Completer<void>? holdCheck;

  /// When set, a download waits for it and then reports its result.
  Completer<bool>? holdDownload;

  /// When true, [check] fails (Play unreachable).
  bool failCheck = false;

  @override
  Future<PlayUpdate?> check() async {
    final held = holdCheck;
    if (held != null) await held.future;
    if (failCheck) throw StateError('Play unavailable');
    return offer;
  }

  @override
  Future<bool> startFlexible() async {
    flexibleCalls++;
    final held = holdDownload;
    return held == null ? true : held.future;
  }

  @override
  Future<void> completeFlexible() async => completeCalls++;

  @override
  Future<bool> immediate() async {
    immediateCalls++;
    return true;
  }
}

/// Overrides for an install of [installed] on [platform].
List<Override> updateOverrides({
  required FakeHttpAdapter adapter,
  required FakePlay play,
  required FakeSecureStorage storage,
  required List<Uri> opened,
  String installed = '1.3.0',
  String platform = 'android',
}) => [
  dioProvider.overrideWithValue(
    Dio(BaseOptions(baseUrl: 'https://dev.mulearn.org'))
      ..httpClientAdapter = adapter,
  ),
  appVersionProvider.overrideWith(
    (ref) async =>
        AppVersion(name: installed, build: '7', packageName: 'org.mulearn.app'),
  ),
  appPlatformProvider.overrideWithValue(platform),
  playUpdatesProvider.overrideWithValue(play),
  secureStorageProvider.overrideWithValue(storage),
  openExternalProvider.overrideWithValue((uri) async {
    opened.add(uri);
    return true;
  }),
];
