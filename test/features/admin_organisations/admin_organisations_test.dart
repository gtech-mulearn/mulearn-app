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
import 'package:mulearn_app/features/admin_organisations/presentation/admin_organisations_routes.dart';

import '../../support/fake_http_adapter.dart';

const _base = '/api/v1/dashboard/organisation';
const _affiliations = '$_base/affiliation/list/';
const _locations = '/api/v1/register/location/';

String _list(String type, [String? district]) => district == null
    ? '$_base/institutes/$type/'
    : '$_base/institutes/$type/$district/';
String _info(String code) => '$_base/institutes/info/$code/';
String _edit(String code) => '$_base/institutes/edit/$code/';

Map<String, dynamic> _envelope(Object? response, [String message = '']) => {
  'hasError': false,
  'statusCode': 200,
  'message': {
    'general': message.isEmpty ? <String>[] : [message],
  },
  'response': response,
};

Map<String, dynamic> _page(List<Map<String, dynamic>> data) => _envelope({
  'data': data,
  'pagination': {
    'count': data.length,
    'totalPages': 1,
    'isNext': false,
    'isPrev': false,
    'nextPage': null,
  },
});

/// `InstitutionSerializer`: place names, cached totals.
Map<String, dynamic> _row(String id, String title, String code, {int? karma}) =>
    {
      'id': id,
      'title': title,
      'code': code,
      'affiliation': code == 'TCE' ? 'Test University' : null,
      'district': 'Test District',
      'zone': 'Test Zone',
      'state': 'Test State',
      'country': 'Test Country',
      'user_count': 120,
      'total_karma': karma ?? 45000,
    };

/// `InstitutionDetailsAPI`: a list with the organisation's `.values()` row.
Map<String, dynamic> _details(String id, String title, String code) => {
  'id': id,
  'title': title,
  'code': code,
  'affiliation_uuid': code == 'TCE' ? 'aff-1' : null,
  'affiliation_name': code == 'TCE' ? 'Test University' : null,
  'district_uuid': 'dist-1',
  'district_name': 'Test District',
  'zone_uuid': 'zone-1',
  'zone_name': 'Test Zone',
  'state_uuid': 'state-1',
  'state_name': 'Test State',
  'country_uuid': 'country-1',
  'country_name': 'Test Country',
  'karma': 45000,
  'user_count': 120,
};

/// Admin workspace: Organisations (docs/admin-workspace.md). Each kind
/// lists on its own; an organisation's page edits its name, location and,
/// for a college, affiliation, never blanking the rest.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() {
    adapter = FakeHttpAdapter({
      'GET ${_list('College')}': (_) =>
          _page([_row('org-1', 'Test College of Engineering', 'TCE')]).reply,
      'GET ${_list('Company')}': (_) =>
          _page([_row('org-2', 'Test Company', 'TCO', karma: 800)]).reply,
      'GET ${_list('Community')}': (_) =>
          _page([_row('org-3', 'Test Community', 'TCM', karma: 300)]).reply,
      'GET ${_info('TCE')}': (_) => _envelope([
        _details('org-1', 'Test College of Engineering', 'TCE'),
      ]).reply,
      'GET ${_info('TCO')}': (_) =>
          _envelope([_details('org-2', 'Test Company', 'TCO')]).reply,
      'GET $_affiliations': (_) => _envelope([
        {'id': 'aff-1', 'title': 'Test University'},
        {'id': 'aff-2', 'title': 'Another University'},
      ]).reply,
      'GET $_locations': (_) => _envelope([
        {
          'id': 'dist-2',
          'location': 'Other District, Test State, Test Country',
        },
      ]).reply,
    });
  });

  List<RequestOptions> gets(String path) => [
    for (final r in adapter.requests)
      if (r.method == 'GET' && r.uri.path == path) r,
  ];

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

  Future<void> drainToast(WidgetTester tester) =>
      tester.pump(const Duration(seconds: 4));

  Future<void> pump(WidgetTester tester, String location) async {
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        workspaceAccessProvider.overrideWith(
          (ref) async => const WorkspaceAccess(
            mentor: WorkspaceState.hidden,
            campus: WorkspaceState.hidden,
            enablerCampuses: WorkspaceState.hidden,
            campusLead: false,
            admin: WorkspaceState.open,
            adminTools: {AdminTool.organisations},
            isVerifiedAdmin: true,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: location,
      routes: adminOrganisationsRoutes(),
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

  /// Opens [title] from the list of [kind] ("Colleges", "Companies").
  Future<void> open(WidgetTester tester, String kind, String title) async {
    await pump(tester, RoutePaths.adminOrganisations);
    await tester.tap(find.text(kind));
    await settle(tester);
    await tester.tap(find.text(title));
    await settle(tester);
  }

  testWidgets('the list shows colleges first, then each kind on its own', (
    tester,
  ) async {
    await pump(tester, RoutePaths.adminOrganisations);

    expect(gets(_list('College')).single.uri.queryParameters, {
      'pageIndex': '1',
      'perPage': '20',
    });
    expect(find.text('Test College of Engineering'), findsOneWidget);
    expect(
      find.text('TCE · Test District, Test State · 120 members'),
      findsOneWidget,
    );
    expect(find.text('45,000'), findsOneWidget);
    expect(find.text('1 college'), findsOneWidget);

    await tester.tap(find.text('Companies'));
    await settle(tester);
    expect(gets(_list('Company')), hasLength(1));
    expect(find.text('Test Company'), findsOneWidget);
    expect(find.text('1 company'), findsOneWidget);

    await tester.tap(find.text('Communities'));
    await settle(tester);
    expect(gets(_list('Community')), hasLength(1));
    expect(find.text('Test Community'), findsOneWidget);
    expect(find.text('Schools'), findsNothing);
  });

  testWidgets('search asks the server within the kind shown', (tester) async {
    await pump(tester, RoutePaths.adminOrganisations);
    await tester.tap(find.text('Companies'));
    await settle(tester);

    await tester.enterText(find.byType(TextField), 'test co');
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);

    expect(gets(_list('Company')).last.uri.queryParameters, {
      'pageIndex': '1',
      'perPage': '20',
      'search': 'test co',
    });
  });

  testWidgets('a row opens the organisation', (tester) async {
    await open(tester, 'Colleges', 'Test College of Engineering');

    expect(gets(_info('TCE')), hasLength(1));
    expect(find.text('TCE'), findsOneWidget);
    expect(find.text('College'), findsOneWidget);
    expect(find.text('120'), findsOneWidget);
    expect(find.text('45,000'), findsOneWidget);
    expect(find.text('Test University'), findsOneWidget);
    expect(
      find.text('Test District, Test State, Test Country'),
      findsOneWidget,
    );
    expect(find.widgetWithText(MuButton, 'Edit details'), findsOneWidget);
  });

  testWidgets('editing a college sends every field: the code and type '
      'unchanged, the new name, district and affiliation', (tester) async {
    adapter.routes['PUT ${_edit('TCE')}'] = (_) =>
        _envelope(null, 'Organization edited successfully').reply;
    await open(tester, 'Colleges', 'Test College of Engineering');

    await tester.tap(find.widgetWithText(MuButton, 'Edit details'));
    await settle(tester);
    expect(find.text('Edit college'), findsOneWidget);
    expect(find.text('Its code, TCE, stays the same.'), findsOneWidget);

    await tester.enterText(
      find.byType(TextField).last,
      'Test College of Engineering and Technology',
    );
    // The affiliation: the sheet's field, over the page's detail row.
    await tester.tap(find.text('Test University').last);
    await settle(tester);
    await tester.tap(find.text('Another University'));
    await settle(tester);
    // The location: a district search.
    await tester.tap(find.text('Test District, Test State, Test Country').last);
    await settle(tester);
    await tester.enterText(find.byType(TextField).last, 'other');
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);
    expect(gets(_locations).last.uri.queryParameters, {'q': 'other'});
    await tester.tap(find.text('Other District, Test State, Test Country'));
    await settle(tester);

    await tester.tap(find.widgetWithText(MuButton, 'Save changes'));
    await settle(tester);

    expect(bodyOf('PUT', _edit('TCE')), {
      'title': 'Test College of Engineering and Technology',
      'code': 'TCE',
      'org_type': 'College',
      'district': 'dist-2',
      'affiliation': 'aff-2',
    });
    expect(find.text('Organisation updated'), findsOneWidget);
    expect(find.text('Edit college'), findsNothing);
    expect(gets(_info('TCE')), hasLength(2));
    await drainToast(tester);
  });

  testWidgets('saving untouched sends back what the organisation has', (
    tester,
  ) async {
    adapter.routes['PUT ${_edit('TCE')}'] = (_) => _envelope(null).reply;
    await open(tester, 'Colleges', 'Test College of Engineering');

    await tester.tap(find.widgetWithText(MuButton, 'Edit details'));
    await settle(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Save changes'));
    await settle(tester);

    expect(bodyOf('PUT', _edit('TCE')), {
      'title': 'Test College of Engineering',
      'code': 'TCE',
      'org_type': 'College',
      'district': 'dist-1',
      'affiliation': 'aff-1',
    });
    await drainToast(tester);
  });

  testWidgets('a company has no affiliation to edit, and none is sent', (
    tester,
  ) async {
    adapter.routes['PUT ${_edit('TCO')}'] = (_) => _envelope(null).reply;
    await open(tester, 'Companies', 'Test Company');

    await tester.tap(find.widgetWithText(MuButton, 'Edit details'));
    await settle(tester);
    expect(find.text('Edit company'), findsOneWidget);
    expect(find.text('Affiliation'), findsNothing);
    await tester.tap(find.widgetWithText(MuButton, 'Save changes'));
    await settle(tester);

    expect(bodyOf('PUT', _edit('TCO')), {
      'title': 'Test Company',
      'code': 'TCO',
      'org_type': 'Company',
      'district': 'dist-1',
    });
    expect(gets(_affiliations), isEmpty);
    await drainToast(tester);
  });

  testWidgets('a blank name is refused before any request', (tester) async {
    await open(tester, 'Colleges', 'Test College of Engineering');

    await tester.tap(find.widgetWithText(MuButton, 'Edit details'));
    await settle(tester);
    await tester.enterText(find.byType(TextField).last, '   ');
    await tester.tap(find.widgetWithText(MuButton, 'Save changes'));
    await settle(tester);

    expect(find.text('Enter the name.'), findsOneWidget);
    expect(adapter.requests.where((r) => r.method == 'PUT'), isEmpty);
  });

  testWidgets("the backend's field errors land on their fields", (
    tester,
  ) async {
    adapter.routes['PUT ${_edit('TCE')}'] = (_) => const FakeResponse(400, {
      'hasError': true,
      'statusCode': 400,
      'message': {
        'district': ['Invalid district'],
      },
      'response': <String, dynamic>{},
    });
    await open(tester, 'Colleges', 'Test College of Engineering');

    await tester.tap(find.widgetWithText(MuButton, 'Edit details'));
    await settle(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Save changes'));
    await settle(tester);

    // Under the Location field, and in the toast.
    expect(find.text('Invalid district'), findsNWidgets(2));
    expect(find.text('Edit college'), findsOneWidget);
    await drainToast(tester);
  });

  testWidgets('a page opened from a link finds its kind, then can be edited', (
    tester,
  ) async {
    for (final type in ['College', 'Company', 'Community', 'School']) {
      adapter.routes['GET ${_list(type, 'dist-1')}'] = (_) => _page([
        if (type == 'College')
          _row('org-1', 'Test College of Engineering', 'TCE'),
        // A code search matches other codes and names that contain it.
        if (type == 'Company') _row('org-9', 'TCE Alumni Company', 'TCEA'),
      ]).reply;
    }
    await pump(tester, RoutePaths.adminOrganisationPath('TCE'));

    for (final type in ['College', 'Company', 'Community', 'School']) {
      expect(gets(_list(type, 'dist-1')).single.uri.queryParameters, {
        'pageIndex': '1',
        'perPage': '100',
        'search': 'TCE',
      }, reason: type);
    }
    expect(find.text('College'), findsOneWidget);
    expect(find.widgetWithText(MuButton, 'Edit details'), findsOneWidget);
  });

  testWidgets('a code past the first page of matches is still found', (
    tester,
  ) async {
    for (final type in ['College', 'Company', 'Community', 'School']) {
      adapter.routes['GET ${_list(type, 'dist-1')}'] = (o) {
        final first = o.uri.queryParameters['pageIndex'] == '1';
        if (type != 'College') return _page([]).reply;
        // A hundred colleges with more karma whose codes contain it.
        return _envelope({
          'data': first
              ? [
                  for (var i = 0; i < 100; i++)
                    _row('org-x$i', 'Other College $i', 'TCE$i'),
                ]
              : [_row('org-1', 'Test College of Engineering', 'TCE')],
          'pagination': {
            'count': 101,
            'totalPages': 2,
            'isNext': first,
            'isPrev': !first,
            'nextPage': first ? 2 : null,
          },
        }).reply;
      };
    }
    await pump(tester, RoutePaths.adminOrganisationPath('TCE'));

    expect(
      [
        for (final r in gets(_list('College', 'dist-1')))
          r.uri.queryParameters['pageIndex'],
      ],
      ['1', '2'],
    );
    expect(find.widgetWithText(MuButton, 'Edit details'), findsOneWidget);
  });

  testWidgets("a kind whose search fails doesn't hide a match in another", (
    tester,
  ) async {
    for (final type in ['College', 'Company', 'Community', 'School']) {
      adapter.routes['GET ${_list(type, 'dist-1')}'] = (o) {
        final first = o.uri.queryParameters['pageIndex'] == '1';
        if (type == 'College') {
          return _page([
            _row('org-1', 'Test College of Engineering', 'TCE'),
          ]).reply;
        }
        if (type != 'Company') return _page([]).reply;
        // More companies whose codes contain it, on a page that fails.
        if (!first) return const FakeResponse(-1, null);
        return _envelope({
          'data': [_row('org-9', 'TCE Alumni Company', 'TCEA')],
          'pagination': {
            'count': 101,
            'totalPages': 2,
            'isNext': true,
            'isPrev': false,
            'nextPage': 2,
          },
        }).reply;
      };
    }
    await pump(tester, RoutePaths.adminOrganisationPath('TCE'));

    expect(gets(_list('Company', 'dist-1')), hasLength(2));
    expect(find.text('College'), findsOneWidget);
    expect(find.widgetWithText(MuButton, 'Edit details'), findsOneWidget);
  });

  testWidgets(
    "a page opened from a link says when it can't find its kind, with Retry",
    (tester) async {
      const message = "Couldn't find its type, so it can't be edited yet.";
      for (final type in ['College', 'Company', 'Community', 'School']) {
        adapter.routes['GET ${_list(type, 'dist-1')}'] = (_) =>
            const FakeResponse(-1, null);
      }
      await pump(tester, RoutePaths.adminOrganisationPath('TCE'));

      expect(find.text(message), findsOneWidget);
      expect(find.widgetWithText(MuButton, 'Edit details'), findsNothing);

      for (final type in ['College', 'Company', 'Community', 'School']) {
        adapter.routes['GET ${_list(type, 'dist-1')}'] = (_) => _page([
          if (type == 'College')
            _row('org-1', 'Test College of Engineering', 'TCE'),
        ]).reply;
      }
      await tester.tap(find.widgetWithText(MuButton, 'Retry'));
      await settle(tester);

      expect(find.text(message), findsNothing);
      expect(find.widgetWithText(MuButton, 'Edit details'), findsOneWidget);
    },
  );

  testWidgets('when the affiliations fail, Retry asks again', (tester) async {
    adapter.routes['GET $_affiliations'] = (_) => const FakeResponse(-1, null);
    await open(tester, 'Colleges', 'Test College of Engineering');

    await tester.tap(find.widgetWithText(MuButton, 'Edit details'));
    await settle(tester);
    expect(find.text("The affiliations couldn't load."), findsOneWidget);

    adapter.routes['GET $_affiliations'] = (_) => _envelope([
      {'id': 'aff-1', 'title': 'Test University'},
    ]).reply;
    await tester.tap(find.widgetWithText(MuButton, 'Retry'));
    await settle(tester);

    expect(find.text("The affiliations couldn't load."), findsNothing);
    expect(gets(_affiliations), hasLength(2));
  });

  testWidgets('an unknown code says so', (tester) async {
    adapter.routes['GET ${_info('NOPE')}'] = (_) => _envelope([]).reply;
    await pump(tester, RoutePaths.adminOrganisationPath('NOPE'));

    expect(find.text('Organisation not found'), findsOneWidget);
    expect(find.widgetWithText(MuButton, 'Edit details'), findsNothing);
  });
}

extension on Map<String, dynamic> {
  FakeResponse get reply => FakeResponse(200, this);
}
