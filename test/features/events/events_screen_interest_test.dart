import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/events/presentation/screens/events_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'events_test_support.dart';

const _events = '/api/v1/dashboard/events/';
const _gated = 'You need 5,000 karma to access this event.';

/// The events list: which events are asked for, and what happens when
/// "I'm interested" is tapped there.
void main() {
  late FakeHttpAdapter adapter;
  String? refuseWith;

  Map<String, dynamic> firstPage() => loadFixture('dev/events_page1');

  String idOf(int index) {
    final response = firstPage()['response'] as Map<String, dynamic>;
    final rows = response['data'] as List<dynamic>;
    return (rows[index] as Map<String, dynamic>)['id'] as String;
  }

  setUp(() {
    refuseWith = null;
    adapter = FakeHttpAdapter({
      'GET $_events': (o) => FakeResponse(
        200,
        loadFixture(
          '${o.queryParameters['pageIndex']}' == '2'
              ? 'dev/events_page2'
              : 'dev/events_page1',
        ),
      ),
      'GET /api/v1/dashboard/profile/user-profile/': (_) =>
          FakeResponse(200, loadFixture('dev/user_profile')),
    });
    for (var i = 0; i < 3; i++) {
      adapter.routes['POST $_events${idOf(i)}/interest/'] = (_) =>
          FakeResponse(refuseWith == null ? 200 : 400, {
            'hasError': refuseWith != null,
            'statusCode': refuseWith == null ? 200 : 400,
            'message': {
              'general': [?refuseWith],
            },
            'response': <String, dynamic>{},
          });
    }
  });

  Future<void> pump(WidgetTester tester) async {
    final c = await eventsContainer(adapter);
    tester.view.physicalSize = const Size(1080, 20000);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: c,
        child: MaterialApp(
          theme: MuThemeData.light(),
          home: const EventsScreen(),
        ),
      ),
    );
    await settle(tester);
  }

  int listRequests() => adapter.requests
      .where((r) => r.method == 'GET' && r.uri.path == _events)
      .length;

  Finder interestButtons() => find.widgetWithText(MuButton, "I'm interested");

  Future<void> finishToast(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 10));
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('events already running are not filtered out', (tester) async {
    await pump(tester);

    final query = adapter.requests
        .firstWhere((r) => r.uri.path == _events)
        .queryParameters;
    // The server already drops ended events; a start date would also drop
    // the ones that began earlier and are still on.
    expect(query.containsKey('start_date'), isFalse);
    expect(find.text('All events'), findsNothing);
  });

  testWidgets('a refusal is shown, and only that button was busy', (
    tester,
  ) async {
    refuseWith = _gated;
    await pump(tester);

    await tester.tap(interestButtons().first);
    await tester.pump();
    final busy = tester
        .widgetList<MuButton>(find.byType(MuButton))
        .where((b) => b.loading);
    expect(busy, hasLength(1));
    await settle(tester);

    expect(find.text(_gated), findsOneWidget);
    await finishToast(tester);
  });

  testWidgets('success updates that ticket and keeps the loaded list', (
    tester,
  ) async {
    await pump(tester);
    final before = interestButtons().evaluate().length;
    final fetches = listRequests();

    await tester.tap(interestButtons().first);
    await settle(tester);

    expect(find.widgetWithText(MuButton, 'Interested'), findsOneWidget);
    expect(interestButtons().evaluate().length, before - 1);
    expect(listRequests(), fetches, reason: 'no reload back to page 1');
    await finishToast(tester);
  });
}
