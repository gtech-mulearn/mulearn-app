import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/short_links/presentation/short_links_routes.dart';

import '../../support/fake_http_adapter.dart';

const shortLinksList = '/api/v1/url-shortener/list/';
const shortLinksCreate = '/api/v1/url-shortener/create/';

String shortLinkEdit(String id) => '/api/v1/url-shortener/edit/$id/';
String shortLinkDelete(String id) => '/api/v1/url-shortener/delete/$id/';
String shortLinkAnalytics(String id) =>
    '/api/v1/url-shortener/get-analytics/$id/';

/// Friday 2026-12-11 09:00 UTC.
final shortLinksNow = DateTime.utc(2026, 12, 11, 9);

/// A list row as `ShowShortenUrlsSerializer` sends it.
Map<String, dynamic> linkJson(
  String id, {
  required String title,
  required String code,
  String longUrl = 'https://forms.gle/abc123',
}) => {
  'id': id,
  'title': title,
  'long_url': longUrl,
  'short_url': code,
  'created_by': 'Test Admin',
  'updated_by': 'Test Admin',
  'created_at': '2026-12-01T10:00:00Z',
  'updated_at': '2026-12-01T10:00:00Z',
};

Map<String, dynamic> okEnvelope(Object? response, {String? message}) => {
  'hasError': false,
  'statusCode': 200,
  'message': {
    'general': message == null ? <String>[] : [message],
  },
  'response': response ?? <String, dynamic>{},
};

/// A failure envelope: a general [message], or serializer [fields] errors
/// under `message` (how `CustomResponse(message=serializer.errors)` sends
/// them).
Map<String, dynamic> failureEnvelope({
  String? message,
  Map<String, List<String>> fields = const {},
  int statusCode = 400,
}) => {
  'hasError': true,
  'statusCode': statusCode,
  'message': {
    if (message != null) 'general': [message],
    ...fields,
  },
  'response': <String, dynamic>{},
};

/// A `list/` page of [rows], all on one page.
FakeResponse listPage(List<Map<String, dynamic>> rows) => FakeResponse(
  200,
  okEnvelope({
    'data': rows,
    'pagination': {
      'count': rows.length,
      'totalPages': 1,
      'isNext': false,
      'isPrev': false,
      'nextPage': null,
    },
  }),
);

/// The JSON body a request carried.
Map<String, dynamic> bodyOf(RequestOptions r) =>
    (r.data is String ? jsonDecode(r.data as String) : r.data)
        as Map<String, dynamic>;

/// The requests [adapter] received for [method] [path].
List<RequestOptions> callsTo(
  FakeHttpAdapter adapter,
  String method,
  String path,
) => [
  for (final r in adapter.requests)
    if (r.method.toUpperCase() == method && r.uri.path == path) r,
];

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// Lets a toast run out, so no timer outlives the test.
Future<void> drainToasts(WidgetTester tester) =>
    tester.pump(const Duration(seconds: 7));

/// The Short links routes as the app has them, opened at [location], for
/// an Admin with the Short links tool, on a 360dp-wide phone, with the
/// clock at [now] ([shortLinksNow] by default).
Future<void> pumpShortLinks(
  WidgetTester tester,
  FakeHttpAdapter adapter, {
  String location = RoutePaths.adminShortLinks,
  double height = 780,
  DateTime? now,
}) async {
  final container = ProviderContainer(
    retry: (_, _) => null,
    overrides: [
      dioProvider.overrideWithValue(fakeDio(adapter)),
      clockProvider.overrideWithValue(() => now ?? shortLinksNow),
      workspaceAccessProvider.overrideWith(
        (ref) async => const WorkspaceAccess(
          mentor: WorkspaceState.hidden,
          campus: WorkspaceState.hidden,
          enablerCampuses: WorkspaceState.hidden,
          campusLead: false,
          admin: WorkspaceState.open,
          adminTools: {AdminTool.shortLinks},
        ),
      ),
    ],
  );
  addTearDown(container.dispose);
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(path: '/', builder: (_, _) => const Text('home')),
      ...shortLinksRoutes(),
    ],
  );
  addTearDown(router.dispose);
  tester.view.physicalSize = Size(1080, height * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  await settle(tester);
}

/// What the app puts on the clipboard, in order.
List<String> captureClipboard(WidgetTester tester) {
  final copied = <String>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (call) async {
      if (call.method == 'Clipboard.setData') {
        copied.add((call.arguments as Map)['text'] as String);
      }
      if (call.method == 'Clipboard.getData') {
        return {'text': copied.isEmpty ? null : copied.last};
      }
      return null;
    },
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    ),
  );
  return copied;
}
