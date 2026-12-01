import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/campus/data/dtos/approval_dtos.dart';
import 'package:mulearn_app/features/campus/presentation/screens/campus_approvals_screen.dart';
import 'package:mulearn_app/features/campus/presentation/screens/campus_links_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

const _links = '/api/v1/dashboard/user/unverified-org-links/';
const _events = '/api/v1/dashboard/campus/events/';
const _invites = '/api/v1/dashboard/events/my-invites/';
const _inviteEvent = '9923c2fd-56a4-426d-bfd5-694d3b532a32';
const _inviteId = 'c8496edd-ee2a-4f1c-9f11-8c0cc4cedc94';

/// Plan 4, Task 11 (K4): college links (Campus Lead), campus events (every
/// campus role) and collaboration invites (Campus Lead).
void main() {
  late FakeHttpAdapter adapter;
  late List<Uri> opened;

  Map<String, dynamic> ok([String message = '']) => {
    'hasError': false,
    'statusCode': 200,
    'message': {
      'general': message.isEmpty ? <String>[] : [message],
    },
    'response': <String, dynamic>{},
  };

  setUp(() {
    opened = [];
    adapter = FakeHttpAdapter({
      'GET $_links': (_) =>
          FakeResponse(200, loadFixture('serializer/campus_org_links_one')),
      'GET $_events': (_) =>
          FakeResponse(200, loadFixture('serializer/campus_events_pending')),
      'GET $_invites': (_) =>
          FakeResponse(200, loadFixture('dev/campus_collab_invites_one')),
    });
  });

  Map<String, dynamic> bodyOf(String method, String path) {
    final r = adapter.requests.lastWhere(
      (RequestOptions r) => r.method == method && r.uri.path == path,
    );
    return (r.data is String ? jsonDecode(r.data as String) : r.data)
        as Map<String, dynamic>;
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> pump(WidgetTester tester, {bool campusLead = true}) async {
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 11, 13, 9)),
        openExternalProvider.overrideWithValue((uri) async {
          opened.add(uri);
          return true;
        }),
        workspaceAccessProvider.overrideWith(
          (ref) async => WorkspaceAccess(
            mentor: WorkspaceState.hidden,
            campus: WorkspaceState.open,
            enablerCampuses: campusLead
                ? WorkspaceState.hidden
                : WorkspaceState.open,
            campusLead: campusLead,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: '/a',
      routes: [
        GoRoute(path: '/a', builder: (_, __) => const CampusApprovalsScreen()),
        GoRoute(
          path: RoutePaths.campusLinks,
          builder: (_, __) => const CampusLinksScreen(),
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(1080, 5000);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await settle(tester);
  }

  Future<void> drainToast(WidgetTester tester) =>
      tester.pump(const Duration(seconds: 4));

  test('a college link request carries the contact details the lead '
      'sees on the dashboard', () {
    final row =
        ((loadFixtureResponse('serializer/campus_org_links_one')!
                    as Map)['data']
                as List)
            .first;
    final link = OrgLinkRequestDto.fromJson(
      row as Map<String, dynamic>,
    ).toDomain();
    expect(link.fullName, 'QA Pending Link');
    expect(link.graduationYear, '2028');
    expect(link.email, 'user@example.com');
    expect(link.mobile, '9999999999');
  });

  test('blank contact details are treated as missing', () {
    final link = OrgLinkRequestDto.fromJson(const {
      'id': 'l',
      'email': '  ',
      'mobile': '',
    }).toDomain();
    expect(link.email, isNull);
    expect(link.mobile, isNull);
  });

  test('the recorded collaboration invite parses', () {
    final row =
        (loadFixtureResponse('dev/campus_collab_invites_one')! as List).first;
    final invite = CollabInviteDto.fromJson(
      row as Map<String, dynamic>,
    ).toDomain();
    expect(invite.id, _inviteId);
    expect(invite.eventId, _inviteEvent);
    expect(invite.roleLabel, 'Co-host');
    expect(
      invite.entityName,
      'St. Josephs Colege of Engineering and Technology',
    );
  });

  testWidgets('a campus lead sees all three sections', (tester) async {
    await pump(tester);

    expect(find.textContaining('COLLEGE LINKS'), findsOneWidget);
    expect(find.text('QA Pending Link'), findsOneWidget);
    expect(find.textContaining('CAMPUS EVENTS'), findsOneWidget);
    expect(find.text('Robotics club open day'), findsOneWidget);
    expect(find.textContaining('COLLABORATION INVITES'), findsOneWidget);
    expect(
      find.textContaining('[QA] Collaboration invite check'),
      findsOneWidget,
    );
  });

  testWidgets(
    'an enabler sees campus events only (links and invites are Campus Lead)',
    (tester) async {
      await pump(tester, campusLead: false);

      expect(find.textContaining('CAMPUS EVENTS'), findsOneWidget);
      expect(find.textContaining('COLLEGE LINKS'), findsNothing);
      expect(find.textContaining('COLLABORATION INVITES'), findsNothing);
      expect(
        adapter.requests.where(
          (r) => r.uri.path == _links || r.uri.path == _invites,
        ),
        isEmpty,
      );
    },
  );

  testWidgets('verify asks first and sends verified: true', (tester) async {
    adapter.routes['PATCH ${_links}link-1/'] = (_) => FakeResponse(200, ok());
    await pump(tester);

    await tester.tap(find.widgetWithText(MuButton, 'Verify'));
    await settle(tester);
    expect(
      find.textContaining('Verify QA Pending Link as a member of'),
      findsOneWidget,
    );
    // The confirm's button, on top of the row's.
    await tester.tap(find.widgetWithText(MuButton, 'Verify').last);
    await settle(tester);

    expect(bodyOf('PATCH', '${_links}link-1/'), {'verified': true});
    await drainToast(tester);
  });

  testWidgets('rejecting an event needs a reason before any request', (
    tester,
  ) async {
    adapter.routes['POST /api/v1/dashboard/events/campus/ev-1/reject/'] = (_) =>
        FakeResponse(200, ok('Event rejected.'));
    await pump(tester);

    await tester.tap(find.widgetWithText(MuButton, 'Reject').first);
    await settle(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Reject event'));
    await settle(tester);
    expect(find.text('A rejection reason is required.'), findsOneWidget);
    expect(
      adapter.requests.where((RequestOptions r) => r.method == 'POST'),
      isEmpty,
    );

    await tester.enterText(find.byType(TextField).last, 'Clashes with exams');
    await tester.tap(find.widgetWithText(MuButton, 'Reject event'));
    await settle(tester);
    expect(bodyOf('POST', '/api/v1/dashboard/events/campus/ev-1/reject/'), {
      'reason': 'Clashes with exams',
    });
    await drainToast(tester);
  });

  testWidgets('an event someone already handled says so and refreshes', (
    tester,
  ) async {
    adapter.routes['POST /api/v1/dashboard/events/campus/ev-1/approve/'] =
        (_) => const FakeResponse(400, {
          'hasError': true,
          'statusCode': 400,
          'message': {
            'general': ['Event is not pending campus approval.'],
          },
          'response': <String, dynamic>{},
        });
    await pump(tester);
    final loads = adapter.requests.where((r) => r.uri.path == _events).length;

    await tester.tap(find.widgetWithText(MuButton, 'Approve').first);
    await settle(tester);

    expect(find.text('Event is not pending campus approval.'), findsOneWidget);
    expect(
      adapter.requests.where((r) => r.uri.path == _events).length,
      greaterThan(loads),
    );
    await drainToast(tester);
  });

  testWidgets('accepting an invite posts to its event', (tester) async {
    adapter.routes['POST /api/v1/dashboard/events/manage/$_inviteEvent/collaborators/$_inviteId/accept/'] =
        (_) => FakeResponse(200, ok('Invite accepted.'));
    await pump(tester);

    await tester.tap(find.widgetWithText(MuButton, 'Accept'));
    await settle(tester);

    expect(
      adapter.requests.where((r) => r.uri.path.endsWith('/$_inviteId/accept/')),
      hasLength(1),
    );
    await drainToast(tester);
  });

  testWidgets('nothing to review shows the illustrated empty state', (
    tester,
  ) async {
    adapter.routes['GET $_links'] = (_) =>
        FakeResponse(200, loadFixture('dev/campus_org_links_empty'));
    adapter.routes['GET $_events'] = (_) =>
        FakeResponse(200, loadFixture('dev/campus_events_pending_empty'));
    adapter.routes['GET $_invites'] = (_) => const FakeResponse(200, {
      'hasError': false,
      'statusCode': 200,
      'message': {'general': <String>[]},
      'response': <Object>[],
    });
    await pump(tester);

    expect(find.byType(MuStateDisplay), findsOneWidget);
    expect(find.text('Nothing to review'), findsOneWidget);
  });

  testWidgets('college links ask for the oldest few and show the real total', (
    tester,
  ) async {
    adapter.routes['GET $_links'] = (o) {
      final q = o.uri.queryParameters;
      final perPage = int.parse(q['perPage']!);
      final from = (int.parse(q['pageIndex']!) - 1) * perPage;
      final to = (from + perPage).clamp(0, 57);
      return FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {'general': <String>[]},
        'response': {
          'data': [
            for (var i = from + 1; i <= to; i++)
              {
                'id': 'link-$i',
                'full_name': 'Waiting $i',
                'muid': 'waiting$i@mulearn',
                'org_title': 'Campus',
              },
          ],
          'pagination': {
            'count': 57,
            'totalPages': (57 / perPage).ceil(),
            'isNext': to < 57,
          },
        },
      });
    };
    await pump(tester);

    final q = adapter.requests
        .firstWhere((r) => r.uri.path == _links)
        .uri
        .queryParameters;
    expect(q['perPage'], '3');
    expect(q['sortBy'], 'created_at');
    expect(find.textContaining('COLLEGE LINKS (57)'), findsOneWidget);
    expect(find.text('57'), findsOneWidget); // the stat tile
    expect(find.text('See all 57'), findsOneWidget);

    await tester.tap(find.text('See all 57'));
    await settle(tester);
    expect(find.text('College links'), findsOneWidget);
    await drainToast(tester);
  });

  testWidgets('no "See all" when every link is already shown', (tester) async {
    await pump(tester);
    expect(find.textContaining('See all'), findsNothing);
  });

  testWidgets('tapping a link previews who is asking, with contact links', (
    tester,
  ) async {
    adapter.routes['PATCH ${_links}link-1/'] = (_) => FakeResponse(200, ok());
    await pump(tester);

    await tester.tap(find.text('QA Pending Link'));
    await settle(tester);
    expect(find.text('user@example.com'), findsOneWidget);
    expect(find.text('9999999999'), findsOneWidget);
    expect(find.text('2028'), findsOneWidget);

    await tester.tap(find.text('9999999999'));
    await settle(tester);
    expect(opened.single.toString(), 'tel:9999999999');

    // The preview's button is the confirmation: no second dialog.
    await tester.tap(find.widgetWithText(MuButton, 'Verify this member'));
    await settle(tester);
    expect(bodyOf('PATCH', '${_links}link-1/'), {'verified': true});
    await drainToast(tester);
  });
}
