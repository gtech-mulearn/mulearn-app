import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/campus/data/datasources/campus_remote_datasource.dart';
import 'package:mulearn_app/features/campus/data/repositories/campus_repository_impl.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_event.dart';
import 'package:mulearn_app/features/campus/presentation/screens/campus_events_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';

const _events = '/api/v1/dashboard/campus/events/';
const _types = '/api/v1/dashboard/events/meta/event-type-scope/';

/// #191 item 3: the campus's events, as the dashboard's Events tab lists
/// them, filtered by status and day; each opens its event page.
void main() {
  late FakeHttpAdapter adapter;

  Map<String, dynamic> event(String id, String status) => {
    'id': id,
    'title': 'Event $id',
    'status': status,
    'scope': 'campus',
    'organiser_type': 'campus',
    'start_datetime': '2026-11-20T10:00:00Z',
    'end_datetime': '2026-11-20T12:00:00Z',
    'venue_type': 'physical',
    'venue_city': 'Kochi',
    'interest_count': 12,
    'cover_image': null,
    'tags': ['ai'],
  };

  FakeResponse page(List<Map<String, dynamic>> rows) => FakeResponse(200, {
    'hasError': false,
    'statusCode': 200,
    'message': {'general': <String>[]},
    'response': {
      'data': rows,
      'pagination': {'count': rows.length, 'totalPages': 1, 'isNext': false},
    },
  });

  setUp(() {
    adapter = FakeHttpAdapter({
      'GET $_types': (_) => const FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {
          'general': ['Event types and scopes retrieved.'],
        },
        'response': {
          'event_type': [
            {'value': 'hackathon', 'label': 'Hackathon'},
            {'value': 'workshop', 'label': 'Workshop'},
            {'value': 'others', 'label': 'Others'},
          ],
          'event_scope': [
            {'value': 'maker', 'label': 'Maker'},
          ],
        },
      }),
      'GET $_events': (o) {
        final status = o.uri.queryParameters['status'];
        return page([
          if (status == null || status == 'published') event('e1', 'published'),
          if (status == null || status == 'pending_campus_approval')
            event('e2', 'pending_campus_approval'),
        ]);
      },
    });
  });

  List<Map<String, String>> queries() => [
    for (final r in adapter.requests)
      if (r.uri.path == _events) r.uri.queryParameters,
  ];

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> pump(WidgetTester tester) async {
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 11, 13, 9)),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: '/e',
      routes: [
        GoRoute(path: '/e', builder: (_, __) => const CampusEventsScreen()),
        GoRoute(
          path: '/events/:id',
          builder: (_, s) => Text('event ${s.pathParameters['id']}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await settle(tester);
  }

  test('a day filter sends that day as both ends of the range', () async {
    final repo = CampusRepositoryImpl(CampusRemoteDataSource(fakeDio(adapter)));
    await repo.getEvents(
      pageIndex: 1,
      filter: (
        status: CampusEventStatus.all,
        day: DateTime(2026, 11, 5),
        type: null,
      ),
    );
    expect(queries().single, {
      'pageIndex': '1',
      'perPage': '20',
      'sortBy': '-start_datetime',
      'date_from': '2026-11-05',
      'date_to': '2026-11-05',
    });
  });

  test('every status has a readable label', () {
    expect(
      CampusEventStatus.labelFor('pending_campus_approval'),
      'Pending approval',
    );
    expect(CampusEventStatus.labelFor('rejected'), 'Rejected');
    expect(CampusEventStatus.labelFor('something_new'), 'something_new');
  });

  testWidgets('lists the campus events, newest first, with no status sent', (
    tester,
  ) async {
    await pump(tester);

    expect(find.text('2 events'), findsOneWidget);
    expect(find.textContaining('Event e1', findRichText: true), findsOneWidget);
    expect(find.text('Pending approval'), findsWidgets);
    expect(find.textContaining('Kochi · 12 interested'), findsWidgets);
    expect(queries().first, {
      'pageIndex': '1',
      'perPage': '20',
      'sortBy': '-start_datetime',
    });
  });

  testWidgets('a status chip filters by it', (tester) async {
    await pump(tester);

    await tester.tap(find.widgetWithText(MuFilterChip, 'Published'));
    await settle(tester);

    expect(queries().last['status'], 'published');
    expect(find.text('1 event'), findsOneWidget);
    expect(find.textContaining('Event e2', findRichText: true), findsNothing);
  });

  testWidgets('an event opens its page', (tester) async {
    await pump(tester);

    await tester.tap(find.textContaining('Event e1', findRichText: true));
    await settle(tester);

    expect(find.text('event e1'), findsOneWidget);
  });

  testWidgets('nothing matching says so', (tester) async {
    adapter.routes['GET $_events'] = (_) => page(const []);
    await pump(tester);

    expect(find.text('No events here'), findsOneWidget);
  });

  test(
    'a type filter sends event_type, which campus/events/ matches',
    () async {
      final repo = CampusRepositoryImpl(
        CampusRemoteDataSource(fakeDio(adapter)),
      );
      await repo.getEvents(
        pageIndex: 1,
        filter: (status: CampusEventStatus.all, day: null, type: 'workshop'),
      );
      expect(queries().single['event_type'], 'workshop');
    },
  );

  test("event types come from the backend's own list", () async {
    final repo = CampusRepositoryImpl(CampusRemoteDataSource(fakeDio(adapter)));
    expect(await repo.getEventTypes(), [
      (value: 'hackathon', label: 'Hackathon'),
      (value: 'workshop', label: 'Workshop'),
      (value: 'others', label: 'Others'),
    ]);
  });

  testWidgets('picking a type filters by it, and "Any type" clears it', (
    tester,
  ) async {
    await pump(tester);

    await tester.tap(find.widgetWithText(MuFilterChip, 'Any type'));
    await settle(tester);
    await tester.tap(find.textContaining('Workshop', findRichText: true));
    await settle(tester);
    expect(queries().last['event_type'], 'workshop');
    expect(find.widgetWithText(MuFilterChip, 'Workshop'), findsOneWidget);

    await tester.tap(find.widgetWithText(MuFilterChip, 'Workshop'));
    await settle(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Any type'));
    await settle(tester);
    expect(queries().last.containsKey('event_type'), isFalse);
  });
}
