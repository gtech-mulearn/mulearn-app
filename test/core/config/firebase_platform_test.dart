import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';

/// Seen on an iOS simulator (2026-12-04): 1.3.0 handed iOS the Android
/// Firebase app id, and Firebase's native "Configuration fails" exception
/// closed the app at launch. iOS now reads its own FIREBASE_IOS_* values
/// (the iOS app org.mulearn.app), the same in every flavor.
void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  for (final flavor in Flavor.values) {
    test('${flavor.name}: iOS gets its own Firebase app', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      final ios = FlavorConfig.initialize(flavor).firebaseOptions;
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final android = FlavorConfig.initialize(flavor).firebaseOptions;
      expect(ios, isNotNull);
      expect(ios!.appId, contains(':ios:'));
      expect(ios.apiKey, isNot(android?.apiKey));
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
