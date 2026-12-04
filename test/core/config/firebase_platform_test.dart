import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';

/// Seen on an iOS simulator (2026-12-04): 1.3.0 handed iOS the Android
/// Firebase app id, and Firebase's native "Configuration fails" exception
/// closed the app at launch. Only Android has a Firebase app so far.
void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  for (final flavor in Flavor.values) {
    test('${flavor.name}: no Firebase config on iOS', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      expect(FlavorConfig.initialize(flavor).firebaseOptions, isNull);
    });
  }

  test('dev: Android keeps its Firebase config', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final options = FlavorConfig.initialize(Flavor.dev).firebaseOptions;
    expect(options, isNotNull);
    expect(options!.appId, contains(':android:'));
  });

  test('an iOS app id would be used on iOS', () {
    expect(
      firebaseOptionsFor(
        TargetPlatform.iOS,
        apiKey: 'k',
        appId: '1:2:ios:3',
        senderId: '2',
        projectId: 'p',
      ),
      isNotNull,
    );
  });
}
