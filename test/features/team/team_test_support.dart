import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/push_admin/data/push_admin_paths.dart';
import 'package:mulearn_app/features/team/presentation/screens/activity_log_screen.dart';
import 'package:mulearn_app/features/team/presentation/screens/announcement_detail_screen.dart';
import 'package:mulearn_app/features/team/presentation/screens/announcement_form_screen.dart';
import 'package:mulearn_app/features/team/presentation/screens/announcements_screen.dart';
import 'package:mulearn_app/features/team/presentation/screens/campaign_detail_screen.dart';
import 'package:mulearn_app/features/team/presentation/screens/campaign_form_screen.dart';
import 'package:mulearn_app/features/team/presentation/screens/campaigns_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';

const teamBase = '/api/v1';

/// 2026-11-18 09:00 UTC.
final teamTestNow = DateTime.utc(2026, 11, 18, 9);

Map<String, dynamic> okEnvelope(Object? response, {String? message}) => {
  'hasError': false,
  'statusCode': 200,
  'message': {
    'general': message == null ? <String>[] : [message],
  },
  'response': response ?? <String, dynamic>{},
};

/// A backend failure body (`hasError: true`) carrying [msg].
Map<String, dynamic> failure(String msg) => {
  'hasError': true,
  'statusCode': 400,
  'message': {
    'general': [msg],
  },
  'response': <String, dynamic>{},
};

/// The push engine's settings as `GET push/admin/config/` returns them:
/// pushes on, quiet hours 10 PM to 8 AM in Asia/Kolkata.
Map<String, dynamic> pushConfigBody({bool killSwitch = false}) => {
  'configured': true,
  'global': {
    'kill_switch': killSwitch,
    'daily_cap': 6,
    'engagement_daily_cap': 1,
    'max_per_minute': 6000,
    'default_quiet_start': 22,
    'default_quiet_end': 8,
    'default_timezone': 'Asia/Kolkata',
    'nudge_window_start': 10,
    'nudge_window_end': 20,
  },
  'rules': <String, dynamic>{},
  'types': <String, dynamic>{},
};

/// A fake adapter with [routes] keyed `'<METHOD> <path>'`. The push
/// settings the composer and the campaign detail read answer with
/// [pushConfigBody] unless [routes] says otherwise.
FakeHttpAdapter teamAdapter([
  Map<String, FakeResponse Function(RequestOptions)> routes = const {},
]) => FakeHttpAdapter({
  'GET ${PushAdminPaths.config}': (_) =>
      FakeResponse(200, okEnvelope(pushConfigBody())),
  ...routes,
});

/// The requests [adapter] received for [method] [path].
List<RequestOptions> callsTo(
  FakeHttpAdapter adapter,
  String method,
  String path,
) => [
  for (final r in adapter.requests)
    if (r.method.toUpperCase() == method.toUpperCase() && r.uri.path == path) r,
];

/// Pumps the team routes at [location] over the team providers and returns
/// the router. Later team screens (Task 19) register their routes here.
Future<GoRouter> pumpTeam(
  WidgetTester tester,
  FakeHttpAdapter adapter,
  String location, {
  DateTime? now,
}) async {
  FlavorConfig.initialize(Flavor.dev);
  final tokens = TokenStorage(FakeSecureStorage());
  await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: RoutePaths.admin,
        builder: (_, __) => const Text('admin home'),
      ),
      GoRoute(
        path: RoutePaths.adminAnnouncements,
        builder: (_, __) => const AnnouncementsScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminAnnouncementNew,
        builder: (_, __) => const AnnouncementFormScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminAnnouncement,
        builder: (_, state) => AnnouncementDetailScreen(
          announcementId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: RoutePaths.adminAnnouncementEdit,
        builder: (_, state) =>
            AnnouncementFormScreen(announcementId: state.pathParameters['id']),
      ),
      GoRoute(
        path: RoutePaths.adminSentHistory,
        builder: (_, __) => const ActivityLogScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminPushCampaigns,
        builder: (_, __) => const CampaignsScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminPushCampaignNew,
        builder: (_, __) => const CampaignFormScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminPushCampaign,
        builder: (_, state) =>
            CampaignDetailScreen(campaignId: state.pathParameters['id']!),
      ),
    ],
  );
  addTearDown(router.dispose);
  tester.view.physicalSize = const Size(1080, 4200);
  addTearDown(tester.view.resetPhysicalSize);
  // A ProviderScope, as in the app, disposes its providers as the tree goes:
  // their timers (the campaign list's refresh) stop before the test ends.
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        clockProvider.overrideWithValue(() => now ?? teamTestNow),
      ],
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
  return router;
}
