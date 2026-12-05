import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:mulearn_app/core/config/env.dart';

/// Build flavors. Wired to the Dart entrypoints (`main_dev.dart`/`main_prod.dart`)
/// and the Android product flavors of the same name.
enum Flavor { dev, prod }

/// Immutable, globally-readable description of the running flavor.
///
/// Set exactly once during bootstrap via [FlavorConfig.initialize]. Everything
/// downstream (Dio base URL, logging verbosity, etc.) reads from here rather
/// than referencing [Flavor] directly, so there's a single source of truth.
class FlavorConfig {
  const FlavorConfig._({
    required this.flavor,
    required this.apiBaseUrl,
    required this.googleServerClientId,
    required this.dashboardUrl,
    required this.discordAuthUrl,
    this.firebaseOptions,
  });

  final Flavor flavor;
  final String apiBaseUrl;

  /// Google OAuth web client id for Android's `serverClientId`; may be empty.
  final String googleServerClientId;

  /// The μLearn web dashboard for this environment.
  final String dashboardUrl;

  /// Discord OAuth authorize URL; empty when Connect Discord is unavailable.
  final String discordAuthUrl;

  /// Firebase client config for push notifications; null when this build has
  /// none (push is then off and the rest of the app works as before).
  final FirebaseOptions? firebaseOptions;

  static FlavorConfig? _instance;

  static FlavorConfig get instance {
    final instance = _instance;
    if (instance == null) {
      throw StateError(
        'FlavorConfig.initialize() must be called before accessing instance. '
        'This normally happens in bootstrap().',
      );
    }
    return instance;
  }

  static bool get isInitialized => _instance != null;

  static FlavorConfig initialize(Flavor flavor) {
    // Android and iOS are separate Firebase apps in one project: each has
    // its own app id and API key; the sender id and project id are shared.
    final ios = defaultTargetPlatform == TargetPlatform.iOS;
    final config = FlavorConfig._(
      flavor: flavor,
      apiBaseUrl: switch (flavor) {
        Flavor.dev => EnvDev.apiBaseUrl,
        Flavor.prod => EnvProd.apiBaseUrl,
      },
      googleServerClientId: switch (flavor) {
        Flavor.dev => EnvDev.googleServerClientId,
        Flavor.prod => EnvProd.googleServerClientId,
      },
      dashboardUrl: switch (flavor) {
        Flavor.dev => EnvDev.dashboardUrl,
        Flavor.prod => EnvProd.dashboardUrl,
      },
      discordAuthUrl: switch (flavor) {
        Flavor.dev => EnvDev.discordAuthUrl,
        Flavor.prod => EnvProd.discordAuthUrl,
      },
      firebaseOptions: switch (flavor) {
        Flavor.dev => firebaseOptionsFor(
          defaultTargetPlatform,
          apiKey: ios ? EnvDev.firebaseIosApiKey : EnvDev.firebaseApiKey,
          appId: ios ? EnvDev.firebaseIosAppId : EnvDev.firebaseAppId,
          senderId: EnvDev.firebaseSenderId,
          projectId: EnvDev.firebaseProjectId,
        ),
        Flavor.prod => firebaseOptionsFor(
          defaultTargetPlatform,
          apiKey: ios ? EnvProd.firebaseIosApiKey : EnvProd.firebaseApiKey,
          appId: ios ? EnvProd.firebaseIosAppId : EnvProd.firebaseAppId,
          senderId: EnvProd.firebaseSenderId,
          projectId: EnvProd.firebaseProjectId,
        ),
      },
    );
    return _instance = config;
  }

  bool get isDev => flavor == Flavor.dev;
  bool get isProd => flavor == Flavor.prod;
}

/// [FirebaseOptions] for [platform] when every value is present and [appId]
/// is a Firebase app of that platform (`1:…:android:…`, `1:…:ios:…`), else
/// null: no Firebase, so no pushes. iOS needs its own app id
/// (`FIREBASE_IOS_APP_ID`); given the Android one, Firebase throws a native
/// exception that closes the app at launch (1.3.0 on iOS), so a wrong id here
/// only turns push off.
FirebaseOptions? firebaseOptionsFor(
  TargetPlatform platform, {
  required String apiKey,
  required String appId,
  required String senderId,
  required String projectId,
}) {
  if ([apiKey, appId, senderId, projectId].any((v) => v.trim().isEmpty)) {
    return null;
  }
  final kind = switch (platform) {
    TargetPlatform.android => 'android',
    TargetPlatform.iOS => 'ios',
    _ => null,
  };
  if (kind == null || appId.split(':').elementAtOrNull(2) != kind) return null;
  return FirebaseOptions(
    apiKey: apiKey,
    appId: appId,
    messagingSenderId: senderId,
    projectId: projectId,
  );
}
