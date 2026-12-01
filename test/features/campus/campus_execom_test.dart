import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/campus/presentation/screens/campus_execom_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';

const _base = '/api/v1/dashboard/campus';
const _execom = '$_base/execom/';
const _roles = '$_base/execom/roles/';
const _search = '$_base/execom/search/';

/// #191 item 5: the campus's execom, as the dashboard's Execom section shows
/// it; a Campus Lead or Lead Enabler adds and removes roles.
void main() {
  late FakeHttpAdapter adapter;

  FakeResponse ok(Object response, [String message = '']) => FakeResponse(200, {
    'hasError': false,
    'statusCode': 200,
    'message': {
      'general': message.isEmpty ? <String>[] : [message],
    },
    'response': response,
  });

  setUp(() {
    adapter = FakeHttpAdapter({
      'GET $_execom': (_) => ok({
        'data': [
          {
            'id': 'link-1',
            'user_id': 'u-1',
            'full_name': 'Asha Thomas',
            'muid': 'asha@mulearn',
            'profile_pic': null,
            'role_title': 'Secretary',
            'ig_name': null,
          },
          {
            'id': 'link-2',
            'user_id': 'u-2',
            'full_name': 'Ravi Menon',
            'muid': 'ravi@mulearn',
            'profile_pic': null,
            'role_title': 'WEB CampusIGLead',
            'ig_name': 'WEB',
          },
        ],
      }),
      'GET $_roles': (_) => ok({
        'data': ['Secretary', 'Treasurer'],
      }),
      'GET $_search': (o) => ok({
        'data': [
          if ('${o.uri.queryParameters['q']}'.contains('nee'))
            {
              'id': 'u-3',
              'full_name': 'Neethu P',
              'muid': 'neethu@mulearn',
              'profile_pic': null,
            },
        ],
      }),
    });
  });

  Object? bodyOf(RequestOptions r) =>
      r.data is String ? jsonDecode(r.data as String) : r.data;

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> pump(WidgetTester tester, {bool manager = true}) async {
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 11, 13, 9)),
        workspaceAccessProvider.overrideWith(
          (ref) async => WorkspaceAccess(
            mentor: WorkspaceState.hidden,
            campus: WorkspaceState.open,
            enablerCampuses: WorkspaceState.hidden,
            campusLead: manager,
            campusChapters: manager,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: '/x',
      routes: [
        GoRoute(path: '/x', builder: (_, __) => const CampusExecomScreen()),
        GoRoute(
          path: '/u/:muid',
          builder: (_, s) => Text('profile ${s.pathParameters['muid']}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(1080, 4000);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await settle(tester);
  }

  Finder rich(String text) => find.textContaining(text, findRichText: true);

  testWidgets('lists who holds which role, with their IG chapter', (
    tester,
  ) async {
    await pump(tester);

    expect(find.text('2 roles'), findsOneWidget);
    expect(rich('Asha Thomas'), findsOneWidget);
    expect(rich('Secretary'), findsOneWidget);
    expect(find.text('ravi@mulearn · WEB'), findsOneWidget);
  });

  testWidgets('an enabler sees the execom but cannot change it', (
    tester,
  ) async {
    await pump(tester, manager: false);

    expect(rich('Asha Thomas'), findsOneWidget);
    expect(find.text('Add member'), findsNothing);
    expect(find.byType(MuIconButton), findsNothing);
  });

  testWidgets('a member opens their profile', (tester) async {
    await pump(tester);

    await tester.tap(rich('Asha Thomas'));
    await settle(tester);

    expect(find.text('profile asha@mulearn'), findsOneWidget);
  });

  testWidgets('removing a role asks first, then deletes its role link', (
    tester,
  ) async {
    adapter.routes['DELETE ${_execom}link-1/'] = (_) =>
        ok(<String, dynamic>{}, 'Role removed successfully');
    await pump(tester);
    final loads = adapter.requests.where((r) => r.uri.path == _execom).length;

    await tester.tap(find.byTooltip('Remove Asha Thomas as Secretary'));
    await settle(tester);
    expect(find.text('Remove Asha Thomas as Secretary?'), findsOneWidget);
    await tester.tap(find.widgetWithText(MuButton, 'Remove role'));
    await settle(tester);

    expect(
      adapter.requests.where((r) => r.method == 'DELETE').single.uri.path,
      '${_execom}link-1/',
    );
    expect(find.text('Role removed successfully'), findsOneWidget);
    expect(
      adapter.requests.where((r) => r.uri.path == _execom).length,
      greaterThan(loads),
    );
    await tester.pump(const Duration(seconds: 4));
  });

  Future<void> pickNeethu(WidgetTester tester) async {
    await tester.tap(find.widgetWithText(MuButton, 'Add member'));
    await settle(tester);
    await tester.enterText(find.byType(TextField).last, 'nee');
    await tester.pump(const Duration(seconds: 1));
    await settle(tester);
    await tester.tap(rich('Neethu P'));
    await settle(tester);
  }

  testWidgets('adding finds a student and gives them an existing role', (
    tester,
  ) async {
    adapter.routes['POST $_execom'] = (_) =>
        ok(<String, dynamic>{}, 'Role assigned successfully');
    await pump(tester);

    await pickNeethu(tester);
    expect(
      adapter.requests
          .lastWhere((r) => r.uri.path == _search)
          .uri
          .queryParameters,
      {'q': 'nee'},
    );
    await tester.tap(find.widgetWithText(MuFilterChip, 'Treasurer'));
    await settle(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Add to execom'));
    await settle(tester);

    final post = adapter.requests.lastWhere((r) => r.method == 'POST');
    expect(bodyOf(post), {'muid': 'neethu@mulearn', 'role_title': 'Treasurer'});
    expect(find.text('Role assigned successfully'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a new role is created first, then given', (tester) async {
    adapter.routes['POST $_roles'] = (_) =>
        ok({'id': 'r-9', 'title': 'Design Head'}, 'Role created successfully');
    adapter.routes['POST $_execom'] = (_) =>
        ok(<String, dynamic>{}, 'Role assigned successfully');
    await pump(tester);

    await pickNeethu(tester);
    await tester.tap(find.widgetWithText(MuFilterChip, 'New role'));
    await settle(tester);
    await tester.enterText(find.byType(TextField).last, 'Design Head');
    await tester.tap(find.widgetWithText(MuButton, 'Add to execom'));
    await settle(tester);

    final posts = adapter.requests.where((r) => r.method == 'POST').toList();
    expect(posts.map((r) => r.uri.path), [_roles, _execom]);
    expect(bodyOf(posts.first), {'role_title': 'Design Head'});
    expect(bodyOf(posts.last), {
      'muid': 'neethu@mulearn',
      'role_title': 'Design Head',
    });
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a role is required before anything is sent', (tester) async {
    await pump(tester);

    await pickNeethu(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Add to execom'));
    await settle(tester);

    expect(find.text('Choose a role or name a new one.'), findsOneWidget);
    expect(adapter.requests.where((r) => r.method == 'POST'), isEmpty);
  });

  testWidgets("a refused assignment shows the backend's reason in the sheet", (
    tester,
  ) async {
    adapter.routes['POST $_execom'] = (_) => const FakeResponse(400, {
      'hasError': true,
      'statusCode': 400,
      'message': {
        'general': ['User is not a member of your campus'],
      },
      'response': <String, dynamic>{},
    });
    await pump(tester);

    await pickNeethu(tester);
    await tester.tap(find.widgetWithText(MuFilterChip, 'Secretary'));
    await settle(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Add to execom'));
    await settle(tester);

    expect(find.text('User is not a member of your campus'), findsOneWidget);
    expect(
      find.widgetWithText(MuButton, 'Add to execom'),
      findsOneWidget,
      reason: 'still open',
    );
  });

  testWidgets('no execom yet says so', (tester) async {
    adapter.routes['GET $_execom'] = (_) => ok({'data': <Object>[]});
    await pump(tester);

    expect(find.text('No execom yet'), findsOneWidget);
  });
}
