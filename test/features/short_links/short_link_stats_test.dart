import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/router/route_paths.dart';

import '../../support/fake_http_adapter.dart';
import 'short_links_test_support.dart';

/// A short link's page: its clicks counted every way the backend counts
/// them, and never a visitor's IP address.
void main() {
  late FakeHttpAdapter adapter;

  /// Noon on Friday 11 December where the test runs: clicks are counted
  /// by the phone's own days, so each one is placed by local time.
  final now = DateTime(2026, 12, 11, 12);
  String at(DateTime local) => local.toUtc().toIso8601String();

  /// Six clicks; the backend also sends each visitor's IP address.
  Map<String, dynamic> stats() => {
    'total_clicks': 6,
    'created_on': '2026-10-01',
    'browsers': {'Chrome': 4, 'Safari': 2},
    'platforms': {'Android': 4, 'iOS': 2},
    'devices': {'Mobile': 5, 'PC': 1},
    'sources': {
      'https://l.instagram.com/?u=abc': 2,
      'https://www.example.org/events': 1,
      'null': 3,
    },
    'ip_address': {'203.0.113.7': 4, '198.51.100.23': 2},
    'city': {'Kochi': 4, 'null': 2},
    'region': {'Kerala': 6},
    'countries': {'India': 6},
    'time_based_data': {
      'all_time': [
        [at(now.subtract(const Duration(minutes: 30))), 1],
        [at(DateTime(2026, 12, 10, 12)), 1],
        [at(DateTime(2026, 12, 10, 13)), 1],
        [at(DateTime(2026, 12, 5, 9)), 1],
        [at(DateTime(2026, 11, 20, 9)), 1],
        [at(DateTime(2026, 10, 1, 9)), 1],
      ],
    },
    'long_url': 'https://forms.gle/abc123',
    'short_url': 'ig-launch',
    'title': 'IG launch form',
    'created_by': 'Test Admin',
    'updated_by': 'Test Admin',
    'updated_at': '2026-12-01',
  };

  setUp(() {
    adapter = FakeHttpAdapter({
      'GET ${shortLinkAnalytics('link-1')}': (_) =>
          FakeResponse(200, okEnvelope(stats())),
    });
  });

  testWidgets('counts clicks over time and by where they came from', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpShortLinks(
      tester,
      adapter,
      location: RoutePaths.adminShortLinkPath('link-1'),
      now: now,
      height: 3000,
    );

    expect(find.text('IG launch form'), findsOneWidget);
    expect(find.text('mulearn.org/r/ig-launch'), findsOneWidget);
    expect(find.text('Opens https://forms.gle/abc123'), findsOneWidget);

    expect(find.bySemanticsLabel('All time, 6'), findsOneWidget);
    expect(find.bySemanticsLabel('Last 7 days, 4'), findsOneWidget);
    expect(find.bySemanticsLabel('Last 30 days, 5'), findsOneWidget);
    expect(find.bySemanticsLabel('Last click, 30 min ago'), findsOneWidget);

    // A bar list row reads "label, clicks, share" (MuBarList merges its
    // rows into one node, so each row's own annotation is checked).
    Finder bar(String label) => find.byWidgetPredicate(
      (w) => w is Semantics && w.properties.label == label,
    );

    // Today, yesterday (two clicks) and the rest of the week.
    expect(bar('Today, 1'), findsOneWidget);
    expect(bar('Yesterday, 2'), findsOneWidget);

    // Sources by site; no referrer reads as direct.
    for (final label in [
      'Direct or unknown, 3, 50%',
      'l.instagram.com, 2, 33%',
      'example.org, 1, 17%',
      'India, 6, 100%',
      'Kerala, 6, 100%',
      'Kochi, 4, 67%',
      'Unknown, 2, 33%',
      'Mobile, 5, 83%',
      'Android, 4, 67%',
      'Chrome, 4, 67%',
    ]) {
      expect(bar(label), findsOneWidget, reason: label);
    }

    // IP addresses are personal data: never on screen, nor read out.
    for (final ip in ['203.0.113.7', '198.51.100.23']) {
      expect(find.textContaining(ip), findsNothing);
      expect(find.bySemanticsLabel(RegExp(RegExp.escape(ip))), findsNothing);
      expect(
        find.byWidgetPredicate(
          (w) => w is Semantics && (w.properties.label ?? '').contains(ip),
        ),
        findsNothing,
      );
    }
    semantics.dispose();
  });

  testWidgets('a link nobody has opened says so', (tester) async {
    adapter.routes['GET ${shortLinkAnalytics('link-1')}'] = (_) => FakeResponse(
      200,
      okEnvelope({
        ...stats(),
        'total_clicks': 0,
        'browsers': <String, int>{},
        'platforms': <String, int>{},
        'devices': <String, int>{},
        'sources': <String, int>{},
        'ip_address': <String, int>{},
        'city': <String, int>{},
        'region': <String, int>{},
        'countries': <String, int>{},
        'time_based_data': {'all_time': <Object>[]},
      }),
    );
    await pumpShortLinks(
      tester,
      adapter,
      location: RoutePaths.adminShortLinkPath('link-1'),
      now: now,
    );

    expect(
      find.text('No clicks yet. Copy the link and share it to start counting.'),
      findsOneWidget,
    );
    expect(find.text('SOURCES'), findsNothing);
  });

  testWidgets('a deleted link reads as not found', (tester) async {
    adapter.routes['GET ${shortLinkAnalytics('link-1')}'] = (_) => FakeResponse(
      400,
      failureEnvelope(message: 'Short URL not found', statusCode: 404),
    );
    await pumpShortLinks(
      tester,
      adapter,
      location: RoutePaths.adminShortLinkPath('link-1'),
      now: now,
    );

    expect(find.text('Link not found'), findsOneWidget);
    expect(find.text('Copy link'), findsNothing);
  });

  testWidgets('Copy link copies the short link', (tester) async {
    final copied = captureClipboard(tester);
    await pumpShortLinks(
      tester,
      adapter,
      location: RoutePaths.adminShortLinkPath('link-1'),
      now: now,
    );

    await tester.tap(find.text('Copy link'));
    await tester.pump();

    expect(copied, ['https://mulearn.org/r/ig-launch']);
    await drainToasts(tester);
  });
}
