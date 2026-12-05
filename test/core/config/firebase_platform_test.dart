import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';

/// Seen on an iOS simulator (2026-12-04): 1.3.0 handed iOS the Android
/// Firebase app id, and Firebase's native "Configuration fails" exception
/// closed the app at launch. iOS now reads its own FIREBASE_IOS_* values;
/// until they are set it has no Firebase (no pushes), never the Android id.
void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  for (final flavor in Flavor.values) {
    test('${flavor.name}: iOS never gets the Android app id', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      final options = FlavorConfig.initialize(flavor).firebaseOptions;
      if (options != null) expect(options.appId, contains(':ios:'));
    });
  }

  test('dev: Android keeps its Firebase config', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final options = FlavorConfig.initialize(Flavor.dev).firebaseOptions;
    expect(options, isNotNull);
    expect(options!.appId, contains(':android:'));
  });

  FirebaseOptions? optionsFor(TargetPlatform platform, String appId) =>
      firebaseOptionsFor(
        platform,
        apiKey: 'k',
        appId: appId,
        senderId: '2',
        projectId: 'p',
      );

  test('an iOS app id is used on iOS', () {
    expect(optionsFor(TargetPlatform.iOS, '1:2:ios:3')?.appId, '1:2:ios:3');
  });

  test("each platform refuses the other one's app id", () {
    expect(optionsFor(TargetPlatform.iOS, '1:2:android:3'), isNull);
    expect(optionsFor(TargetPlatform.android, '1:2:ios:3'), isNull);
  });

  test('a missing value turns push off', () {
    expect(
      firebaseOptionsFor(
        TargetPlatform.iOS,
        apiKey: '',
        appId: '1:2:ios:3',
        senderId: '2',
        projectId: 'p',
      ),
      isNull,
    );
  });
}
