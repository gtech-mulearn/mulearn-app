import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';
import 'package:mulearn_app/core/design_system/theme/mu_theme.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/router/material_pages.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/intern/presentation/intern_routes.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fake_token.dart';
import '../../support/fixtures.dart';

const internBase = '/api/v1/dashboard/intern';

/// 2026-12-30 10:30 in India: when the fixtures were recorded.
final internTestNow = DateTime.utc(2026, 12, 30, 5);

/// A screen with room for all of the workspace's home, whose last parts are
/// only there once they come near the screen.
const internHomeSize = Size(360, 3000);

/// A success envelope around [response].
Map<String, dynamic> internEnvelope(Object? response, {String message = ''}) =>
    {
      'hasError': false,
      'statusCode': 200,
      'message': {
        'general': message.isEmpty ? <String>[] : [message],
      },
      'response': response,
    };

/// What the backend answers when it refuses with a plain message.
FakeResponse internRefusal(String message, {int status = 400}) =>
    FakeResponse(status, {
      'hasError': true,
      'statusCode': status,
      'message': {
        'general': [message],
      },
      'response': <String, dynamic>{},
    });

/// A copy of the fixture [name] whose `response` has [changes] applied.
Map<String, dynamic> internFixture(
  String name, [
  Map<String, dynamic> changes = const {},
]) {
  final body = loadFixture('serializer/$name');
  return {
    ...body,
    'response': {...body['response'] as Map<String, dynamic>, ...changes},
  };
}

/// One of the recorded tasks (`task-otp`, `task-notes`, …) as the backend
/// sends it, in a list or by itself, with [changes] applied.
Map<String, dynamic> internTaskJson(
  String id, [
  Map<String, dynamic> changes = const {},
]) => {..._row('intern_tasks', id), ...changes};

/// A page of a list with [rows]; [count] is how many there are in all.
Map<String, dynamic> internPageOf(
  List<Map<String, dynamic>> rows, {
  bool hasNext = false,
  int? count,
}) => internEnvelope({
  'data': rows,
  'pagination': {
    'count': count ?? rows.length,
    'totalPages': hasNext ? 2 : 1,
    'isNext': hasNext,
    'isPrev': false,
    'nextPage': hasNext ? 2 : null,
  },
});

/// Makes the backend answer with the recorded task [id], [changes] applied,
/// when its page asks for it.
void serveInternTask(
  FakeHttpAdapter adapter,
  String id, [
  Map<String, dynamic> changes = const {},
]) =>
    adapter.routes['GET $internBase/tasks/$id/detail/'] = (_) =>
        FakeResponse(200, internEnvelope(internTaskJson(id, changes)));

/// One of the recorded timesheets (`sheet-dec-28`, …) as the backend sends it,
/// in a list or by itself, with [changes] applied.
Map<String, dynamic> internTimesheetJson(
  String id, [
  Map<String, dynamic> changes = const {},
]) => {..._row('intern_timesheets', id), ...changes};

/// The recorded timesheets, or those of the month that is asked for:
/// December has three, November two.
FakeResponse internTimesheetsOf(RequestOptions request) =>
    FakeResponse(200, switch (request.uri.queryParameters['search']) {
      null => loadFixture('serializer/intern_timesheets'),
      '2026-12' => loadFixture('serializer/intern_timesheets_december'),
      '2026-11' => loadFixture('serializer/intern_timesheets_november'),
      _ => internPageOf(const []),
    });

/// The recorded requests for leave (`leave-wedding` pending, `leave-exam`
/// cancelled, `leave-dentist` rejected, `leave-trip` approved), or those with
/// the status that is asked for.
FakeResponse internLeavesOf(RequestOptions request) {
  final status = request.uri.queryParameters['search'];
  if (status == null) {
    return FakeResponse(200, loadFixture('serializer/intern_leaves'));
  }
  return FakeResponse(
    200,
    internPageOf([
      for (final id in ['wedding', 'exam', 'dentist', 'trip'])
        if (internLeaveJson('leave-$id') case final leave
            when leave['status'] == status)
          leave,
    ]),
  );
}

/// One of the recorded requests for leave, with [changes] applied.
Map<String, dynamic> internLeaveJson(
  String id, [
  Map<String, dynamic> changes = const {},
]) => {..._row('intern_leaves', id), ...changes};

/// Makes the backend answer with the recorded request for leave [id],
/// [changes] applied, when its page asks for it.
void serveInternLeave(
  FakeHttpAdapter adapter,
  String id, [
  Map<String, dynamic> changes = const {},
]) =>
    adapter.routes['GET $internBase/leave/$id/'] = (_) =>
        FakeResponse(200, internEnvelope(internLeaveJson(id, changes)));

/// A recorded monthly review as the backend sends it, in a list or by itself,
/// with [changes] applied: `intern_review` is November's, approved,
/// `intern_review_pending` December's.
Map<String, dynamic> internReviewJson(
  String fixture, [
  Map<String, dynamic> changes = const {},
]) => {
  ...loadFixtureResponse('serializer/$fixture')! as Map<String, dynamic>,
  ...changes,
};

/// The row with [id] of the recorded list [fixture].
Map<String, dynamic> _row(String fixture, String id) {
  final list =
      loadFixtureResponse('serializer/$fixture')! as Map<String, dynamic>;
  return (list['data'] as List<dynamic>)
      .cast<Map<String, dynamic>>()
      .singleWhere((row) => row['id'] == id);
}

/// Makes [route] save, with the recorded [answer]. After that, what is in
/// [lists] can't be loaded any more.
void savesButLoses(
  FakeHttpAdapter adapter,
  String route,
  String answer, {
  required List<String> lists,
}) => adapter.routes[route] = (_) {
  for (final each in lists) {
    adapter.routes[each] = (_) => internRefusal('Down.', status: 500);
  }
  return FakeResponse(200, loadFixture('serializer/$answer'));
};

/// A recorded intern's account, and the workspace's reads. [verified] false
/// is someone whose Intern role nobody has verified.
FakeHttpAdapter internAdapter({bool verified = true}) => FakeHttpAdapter({
  'GET /api/v1/dashboard/user/info/': (_) =>
      FakeResponse(200, loadFixture('serializer/user_info_intern')),
  'GET /api/v1/dashboard/profile/user-profile/': (_) => FakeResponse(
    200,
    withRolesVerified(loadFixture('serializer/user_profile_intern'), {
      'Intern': verified,
    }),
  ),
  'GET $internBase/overview/status/': (_) =>
      FakeResponse(200, loadFixture('serializer/intern_status')),
  'GET $internBase/tasks/mine/': (_) =>
      FakeResponse(200, loadFixture('serializer/intern_tasks')),
  'GET $internBase/timesheets/': internTimesheetsOf,
  'GET $internBase/timesheets/prefill/': (_) =>
      FakeResponse(200, loadFixture('serializer/intern_timesheet_prefill')),
  'GET $internBase/leave/': internLeavesOf,
  'GET $internBase/leave/balance/': (_) =>
      FakeResponse(200, loadFixture('serializer/intern_leave_balance')),
  'GET $internBase/monthly-reviews/': (_) =>
      FakeResponse(200, loadFixture('serializer/intern_reviews')),
  'GET $internBase/monthly-reviews/prefill/': (_) =>
      FakeResponse(200, loadFixture('serializer/intern_review_month')),
  'GET $internBase/team/members/': (_) =>
      FakeResponse(200, loadFixture('serializer/intern_team')),
  'GET $internBase/leaderboard/': (_) =>
      FakeResponse(200, loadFixture('serializer/intern_leaderboard')),
  'GET $internBase/leaderboard/me/': (_) =>
      FakeResponse(200, loadFixture('serializer/intern_rank')),
  'GET $internBase/overview/activity/': (_) =>
      FakeResponse(200, loadFixture('serializer/intern_karma')),
});

/// Opens the app's own intern routes, gate included, at [location], for the
/// recorded intern: Arjun Menon. [clock] is for a test in which time passes,
/// or that plays at another time.
Future<GoRouter> pumpIntern(
  WidgetTester tester,
  FakeHttpAdapter adapter,
  String location, {
  List<Uri>? opened,
  DateTime Function()? clock,
  Size size = const Size(360, 1400),
  double textScale = 1,
}) async {
  FlavorConfig.initialize(Flavor.dev);
  final tokens = TokenStorage(FakeSecureStorage());
  await tokens.saveTokens(
    accessToken: fakeAccessToken({'id': 'arjun', 'muid': 'arjun@mulearn'}),
    refreshToken: 'r',
  );
  final container = ProviderContainer(
    retry: (_, __) => null,
    overrides: [
      dioProvider.overrideWithValue(fakeDio(adapter)),
      tokenStorageProvider.overrideWithValue(tokens),
      clockProvider.overrideWithValue(clock ?? () => internTestNow),
      openExternalProvider.overrideWithValue((uri) async {
        opened?.add(uri);
        return true;
      }),
    ],
  );
  addTearDown(container.dispose);
  final router = GoRouter(
    initialLocation: location,
    routes: withMaterialPages([
      GoRoute(
        path: '/home',
        builder: (_, __) => const Scaffold(body: Text('app home')),
      ),
      GoRoute(
        path: RoutePaths.publicProfile,
        builder: (_, state) =>
            Scaffold(body: Text('profile of ${state.pathParameters['muid']}')),
      ),
      ...internRoutes(),
    ]),
  );
  addTearDown(router.dispose);
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = size;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        theme: ThemeData(extensions: [MuTheme.light()]),
        routerConfig: router,
      ),
    ),
  );
  await settleIntern(tester);
  return router;
}

/// Long enough for replies to land and for a page to slide in or out.
Future<void> settleIntern(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// Long enough for a toast to leave, animation and all; it covers the top
/// bar.
Future<void> letToastLeave(WidgetTester tester) async {
  for (var i = 0; i < 9; i++) {
    await tester.pump(const Duration(seconds: 1));
  }
}

/// Goes back like the phone's own back button or gesture.
Future<void> goBack(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await settleIntern(tester);
}

/// Leaves the app and comes back to it.
Future<void> leaveAndComeBack(WidgetTester tester) async {
  [
    AppLifecycleState.inactive,
    AppLifecycleState.hidden,
    AppLifecycleState.paused,
    AppLifecycleState.hidden,
    AppLifecycleState.inactive,
    AppLifecycleState.resumed,
  ].forEach(tester.binding.handleAppLifecycleStateChanged);
  await settleIntern(tester);
}

/// Pulls the page down as far as a refresh needs, and lets it load.
Future<void> pullToRefresh(WidgetTester tester, Finder scrollable) async {
  await tester.fling(scrollable, const Offset(0, 1500), 1000);
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  await settleIntern(tester);
}

/// Expects the picture for a page with nothing on it. The one with the tasks
/// is only for a list of tasks.
void expectNothingPictured(WidgetTester tester) => expect(
  tester.widget<MuStateDisplay>(find.byType(MuStateDisplay)).variant,
  MuStateVariant.noResults,
);

/// The requests sent to [path] (method and all), in order.
List<Uri> sentTo(FakeHttpAdapter adapter, String route) => [
  for (final r in adapter.requests)
    if ('${r.method} ${r.uri.path}' == route) r.uri,
];
