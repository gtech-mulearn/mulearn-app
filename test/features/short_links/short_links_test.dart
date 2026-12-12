import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/features/short_links/presentation/providers/short_links_providers.dart';
import 'package:mulearn_app/features/short_links/presentation/widgets/short_link_form_sheet.dart';

import '../../support/fake_http_adapter.dart';
import 'short_links_test_support.dart';

/// Admin workspace, Short links: the list (search, copy), creating,
/// editing (the title stays as it is) and deleting (confirmed first).
void main() {
  late FakeHttpAdapter adapter;
  late List<Map<String, dynamic>> rows;

  /// `list/`, filtered the way the backend searches (title, code, link).
  FakeResponse list(RequestOptions o) {
    final q = o.uri.queryParameters['search']?.toLowerCase();
    return listPage([
      for (final r in rows)
        if (q == null ||
            '${r['title']} ${r['short_url']} ${r['long_url']}'
                .toLowerCase()
                .contains(q))
          r,
    ]);
  }

  /// `get-analytics/link-1/` with no clicks yet.
  FakeResponse noClicks(RequestOptions o) => FakeResponse(
    200,
    okEnvelope({
      'total_clicks': 0,
      'created_on': '2026-12-01',
      'browsers': <String, int>{},
      'platforms': <String, int>{},
      'devices': <String, int>{},
      'sources': <String, int>{},
      'ip_address': <String, int>{},
      'city': <String, int>{},
      'region': <String, int>{},
      'countries': <String, int>{},
      'time_based_data': {'all_time': <Object>[]},
      'long_url': rows.first['long_url'],
      'short_url': rows.first['short_url'],
      'title': rows.first['title'],
      'created_by': 'Test Admin',
      'updated_by': 'Test Admin',
      'updated_at': '2026-12-01',
    }),
  );

  Finder fieldOf(String label) => find.descendant(
    of: find.widgetWithText(MuTextField, label),
    matching: find.byType(TextField),
  );

  setUp(() {
    rows = [
      linkJson('link-1', title: 'IG launch form', code: 'ig-launch'),
      linkJson(
        'link-2',
        title: 'Hackathon brochure',
        code: 'hack/brochure',
        longUrl: 'https://example.org/brochure.pdf',
      ),
    ];
    adapter = FakeHttpAdapter({
      'GET $shortLinksList': list,
      'GET ${shortLinkAnalytics('link-1')}': noClicks,
    });
  });

  group('list', () {
    testWidgets('shows each link with its short address, newest first', (
      tester,
    ) async {
      await pumpShortLinks(tester, adapter);

      expect(find.text('2 links'), findsOneWidget);
      expect(find.text('IG launch form'), findsOneWidget);
      expect(find.text('mulearn.org/r/ig-launch'), findsOneWidget);
      expect(find.text('mulearn.org/r/hack/brochure'), findsOneWidget);
      expect(
        callsTo(adapter, 'GET', shortLinksList).single.uri.queryParameters,
        {'pageIndex': '1', 'perPage': '20', 'sortBy': '-created_at'},
      );
    });

    testWidgets('search asks the backend', (tester) async {
      await pumpShortLinks(tester, adapter);

      await tester.enterText(find.byType(TextField), 'brochure');
      await tester.pump(const Duration(seconds: 1));
      await settle(tester);

      expect(
        callsTo(
          adapter,
          'GET',
          shortLinksList,
        ).last.uri.queryParameters['search'],
        'brochure',
      );
      expect(find.text('Hackathon brochure'), findsOneWidget);
      expect(find.text('IG launch form'), findsNothing);
    });

    testWidgets('no link at all reads as an empty list, not an error', (
      tester,
    ) async {
      // `list/` answers a failure while the table is empty.
      adapter.routes['GET $shortLinksList'] = (_) => FakeResponse(
        400,
        failureEnvelope(message: 'No URL related data available'),
      );
      await pumpShortLinks(tester, adapter);

      expect(find.text('No short links yet'), findsOneWidget);
      expect(find.text('Something went wrong'), findsNothing);
    });

    testWidgets('copy puts the full short link on the clipboard', (
      tester,
    ) async {
      final copied = captureClipboard(tester);
      await pumpShortLinks(tester, adapter);

      await tester.tap(find.byTooltip('Copy mulearn.org/r/ig-launch'));
      await tester.pump();

      expect(copied, ['https://mulearn.org/r/ig-launch']);
      expect(find.text('Link copied'), findsOneWidget);
      await drainToasts(tester);
    });

    testWidgets('a row opens the link page', (tester) async {
      await pumpShortLinks(tester, adapter);

      await tester.tap(find.text('IG launch form'));
      await settle(tester);

      expect(
        callsTo(adapter, 'GET', shortLinkAnalytics('link-1')),
        hasLength(1),
      );
      expect(find.text('Short link'), findsOneWidget);
      expect(find.text('Copy link'), findsOneWidget);
    });
  });

  group('create', () {
    Future<void> fill(
      WidgetTester tester, {
      String title = 'Volunteer sign-up',
      String code = 'volunteer',
      String longUrl = 'https://forms.gle/xyz789',
    }) async {
      await tester.tap(find.byTooltip('New short link'));
      await settle(tester);
      await tester.enterText(fieldOf('Title'), title);
      await tester.enterText(fieldOf('Short code'), code);
      await tester.enterText(fieldOf('Long link'), longUrl);
      await tester.pump();
    }

    testWidgets('sends title, code and link, then shows the new link first', (
      tester,
    ) async {
      adapter.routes['POST $shortLinksCreate'] = (o) {
        rows.insert(
          0,
          linkJson('link-3', title: 'Volunteer sign-up', code: 'volunteer'),
        );
        return FakeResponse(
          200,
          okEnvelope(null, message: 'Url created successfully.'),
        );
      };
      await pumpShortLinks(tester, adapter);

      await fill(tester);
      await tester.tap(find.text('Create link'));
      await settle(tester);

      expect(bodyOf(callsTo(adapter, 'POST', shortLinksCreate).single), {
        'title': 'Volunteer sign-up',
        'short_url': 'volunteer',
        'long_url': 'https://forms.gle/xyz789',
      });
      expect(find.text('Short link created'), findsOneWidget);
      expect(callsTo(adapter, 'GET', shortLinksList), hasLength(2));
      expect(
        tester.getTopLeft(find.text('Volunteer sign-up')).dy,
        lessThan(tester.getTopLeft(find.text('IG launch form')).dy),
      );
      await drainToasts(tester);
    });

    testWidgets('a taken code shows under the field, in plain words', (
      tester,
    ) async {
      adapter.routes['POST $shortLinksCreate'] = (_) => FakeResponse(
        400,
        failureEnvelope(
          fields: {
            'short_url': ['url shortener with this short url already exists.'],
          },
        ),
      );
      await pumpShortLinks(tester, adapter);

      await fill(tester, code: 'ig-launch');
      await tester.tap(find.text('Create link'));
      await settle(tester);

      expect(callsTo(adapter, 'POST', shortLinksCreate), hasLength(1));
      expect(
        find.text('That short code is taken. Try another.'),
        findsOneWidget,
      );
      // The sheet stays open with what was typed.
      expect(find.text('New short link'), findsOneWidget);
      expect(callsTo(adapter, 'GET', shortLinksList), hasLength(1));
    });

    testWidgets('a code with spaces is caught before sending', (tester) async {
      adapter.routes['POST $shortLinksCreate'] = (_) =>
          FakeResponse(200, okEnvelope(null));
      await pumpShortLinks(tester, adapter);

      await fill(tester, code: 'ig launch');
      await tester.tap(find.text('Create link'));
      await settle(tester);

      expect(
        find.text('Use only letters, numbers, -, _ and /.'),
        findsOneWidget,
      );
      expect(callsTo(adapter, 'POST', shortLinksCreate), isEmpty);
    });
  });

  group('edit and delete', () {
    Future<void> openEdit(WidgetTester tester) async {
      await pumpShortLinks(
        tester,
        adapter,
        location: RoutePaths.adminShortLinkPath('link-1'),
      );
      await tester.tap(find.text('Edit'));
      await settle(tester);
    }

    testWidgets('the title is read-only and is not sent', (tester) async {
      adapter.routes['PUT ${shortLinkEdit('link-1')}'] = (_) => FakeResponse(
        200,
        okEnvelope(null, message: 'Url Edited Successfully'),
      );
      await openEdit(tester);

      expect(find.text('Edit short link'), findsOneWidget);
      expect(tester.widget<TextField>(fieldOf('Title')).readOnly, isTrue);
      expect(find.text("The title can't be changed yet."), findsOneWidget);

      await tester.enterText(fieldOf('Long link'), 'https://forms.gle/new456');
      await tester.tap(find.text('Save changes'));
      await settle(tester);

      expect(bodyOf(callsTo(adapter, 'PUT', shortLinkEdit('link-1')).single), {
        'short_url': 'ig-launch',
        'long_url': 'https://forms.gle/new456',
      });
      expect(find.text('Changes saved'), findsOneWidget);
      // The page reloads what changed.
      expect(
        callsTo(adapter, 'GET', shortLinkAnalytics('link-1')),
        hasLength(2),
      );
      await drainToasts(tester);
    });

    testWidgets('changing the code warns that the old link stops working', (
      tester,
    ) async {
      await openEdit(tester);

      await tester.enterText(fieldOf('Short code'), 'ig-launch-2026');
      await tester.pump();

      expect(
        find.text(
          'Opens as mulearn.org/r/ig-launch-2026. '
          'mulearn.org/r/ig-launch will stop working.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('a delete goes on if its form is swiped away: Edit waits, then '
        'the page closes', (tester) async {
      adapter.routes['DELETE ${shortLinkDelete('link-1')}'] = (_) {
        rows.removeAt(0);
        return FakeResponse(
          200,
          okEnvelope(null, message: 'Url deleted successfully..'),
        );
      };
      final deleting = Completer<void>();
      adapter.holds['DELETE ${shortLinkDelete('link-1')}'] = deleting.future;
      await openEdit(tester);

      await tester.tap(find.text('Delete link'));
      await settle(tester);
      await tester.tap(find.text('Delete'));
      await settle(tester);
      await tester.drag(find.byType(ShortLinkFormSheet), const Offset(0, 600));
      await settle(tester);
      expect(find.byType(ShortLinkFormSheet), findsNothing);

      // No second form while the delete is on its way: closing the page
      // once it's done would take that form instead.
      await tester.tap(find.text('Edit'));
      await settle(tester);
      expect(find.byType(ShortLinkFormSheet), findsNothing);

      deleting.complete();
      await settle(tester);
      expect(find.text('Short link deleted'), findsOneWidget);
      // Back on the list, without the deleted link.
      expect(find.text('Short links'), findsOneWidget);
      expect(find.text('IG launch form'), findsNothing);
      await drainToasts(tester);
    });

    testWidgets('delete says what happens, and only deletes once confirmed', (
      tester,
    ) async {
      adapter.routes['DELETE ${shortLinkDelete('link-1')}'] = (_) {
        rows.removeAt(0);
        return FakeResponse(
          200,
          okEnvelope(null, message: 'Url deleted successfully..'),
        );
      };
      await openEdit(tester);

      await tester.tap(find.text('Delete link'));
      await settle(tester);
      expect(find.text('Delete this short link?'), findsOneWidget);
      expect(
        find.text(
          'People who open mulearn.org/r/ig-launch will no longer reach '
          "forms.gle. Its click stats are deleted too. This can't be undone.",
        ),
        findsOneWidget,
      );

      await tester.tap(find.text('Cancel'));
      await settle(tester);
      expect(callsTo(adapter, 'DELETE', shortLinkDelete('link-1')), isEmpty);

      await tester.tap(find.text('Delete link'));
      await settle(tester);
      await tester.tap(find.text('Delete'));
      await settle(tester);

      expect(
        callsTo(adapter, 'DELETE', shortLinkDelete('link-1')),
        hasLength(1),
      );
      expect(find.text('Short link deleted'), findsOneWidget);
      // Back on the list, without the deleted link.
      expect(find.text('Short links'), findsOneWidget);
      expect(find.text('IG launch form'), findsNothing);
      expect(find.text('Hackathon brochure'), findsOneWidget);
      await drainToasts(tester);
    });
  });

  test('a page asked for before a reload is dropped when it lands', () async {
    // 45 links, served a page at a time.
    final all = [
      for (var n = 1; n <= 45; n++)
        linkJson('link-$n', title: 'Link $n', code: 'code$n'),
    ];
    adapter.routes['GET $shortLinksList'] = (o) {
      final q = o.uri.queryParameters;
      final index = int.parse(q['pageIndex']!);
      final perPage = int.parse(q['perPage']!);
      final start = (index - 1) * perPage;
      return FakeResponse(
        200,
        okEnvelope({
          'data': all.skip(start).take(perPage).toList(),
          'pagination': {
            'count': all.length,
            'totalPages': (all.length / perPage).ceil(),
            'isNext': start + perPage < all.length,
            'isPrev': index > 1,
            'nextPage': null,
          },
        }),
      );
    };
    final c = ProviderContainer(
      retry: (_, __) => null,
      overrides: [dioProvider.overrideWithValue(fakeDio(adapter))],
    );
    addTearDown(c.dispose);
    final list = shortLinksControllerProvider('');
    final sub = c.listen(list, (_, __) {});
    addTearDown(sub.close);
    int held() => c.read(list).value!.paged.items.length;
    String asked() => adapter.requests
        .lastWhere((r) => r.method == 'GET' && r.uri.path == shortLinksList)
        .uri
        .queryParameters['pageIndex']!;
    int gets() => adapter.requests
        .where((r) => r.method == 'GET' && r.uri.path == shortLinksList)
        .length;
    await c.read(list.future);
    final notifier = c.read(list.notifier);
    await notifier.loadMore();
    expect(held(), 40);

    final stale = Completer<void>();
    adapter.holds['GET $shortLinksList'] = stale.future;
    final loading = notifier.loadMore();
    await pumpEventQueue();
    expect(asked(), '3');

    final reload = Completer<void>();
    adapter.holds['GET $shortLinksList'] = reload.future;
    c.invalidate(list);
    final fresh = c.read(list.future);
    await pumpEventQueue();
    final before = gets();
    // No page while page 1 reloads.
    await notifier.loadMore();
    expect(gets(), before);

    reload.complete();
    await fresh;
    stale.complete();
    await loading;
    // Page 3 was asked for from the list before the reload; on the fresh
    // one it would leave a gap.
    expect(held(), 20);
    expect(c.read(list).value!.paged.isLoadingMore, isFalse);

    await notifier.loadMore();
    expect(asked(), '2');
    expect(held(), 40);
  });
}
