import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/features/short_links/presentation/providers/short_links_providers.dart';

import '../../support/fake_http_adapter.dart';
import 'short_links_test_support.dart';

/// The short links list, page by page, as the list screen drives it.
void main() {
  test('a reload that fails while a page is on its way keeps its error and '
      'lets the list load more', () async {
    var reloadFails = false;
    final adapter = FakeHttpAdapter({
      'GET $shortLinksList': (o) {
        final index = int.parse(o.uri.queryParameters['pageIndex']!);
        if (reloadFails && index == 1) {
          return FakeResponse(
            500,
            failureEnvelope(message: 'Something went wrong', statusCode: 500),
          );
        }
        return FakeResponse(
          200,
          okEnvelope({
            'data': [
              for (var n = 1; n <= 20; n++)
                linkJson(
                  'link-$index-$n',
                  title: 'Link $index.$n',
                  code: 'link-$index-$n',
                ),
            ],
            'pagination': {
              'count': 60,
              'totalPages': 3,
              'isNext': index < 3,
              'isPrev': index > 1,
              'nextPage': index < 3 ? index + 1 : null,
            },
          }),
        );
      },
    });
    final c = ProviderContainer(
      retry: (_, __) => null,
      overrides: [dioProvider.overrideWithValue(fakeDio(adapter))],
    );
    addTearDown(c.dispose);
    final provider = shortLinksControllerProvider('');
    final sub = c.listen(provider, (_, __) {});
    addTearDown(sub.close);
    await c.read(provider.future);

    final page = Completer<void>();
    adapter.holds['GET $shortLinksList'] = page.future;
    final loading = c.read(provider.notifier).loadMore();
    await pumpEventQueue();
    expect(c.read(provider).value!.paged.isLoadingMore, isTrue);

    // Pulled to refresh while page 2 is on its way, and the reload fails.
    unawaited(adapter.holds.remove('GET $shortLinksList'));
    reloadFails = true;
    await expectLater(c.refresh(provider.future), throwsA(anything));
    // The reload let go of page 2, which belonged to the rows from before:
    // it kept them on screen with its error, no longer waiting.
    expect(c.read(provider).hasError, isTrue);
    expect(c.read(provider).value!.paged.isLoadingMore, isFalse);

    page.complete();
    await loading;
    // Page 2 lands and is dropped; the list still says it couldn't reload.
    final kept = c.read(provider);
    expect(kept.hasError, isTrue);
    expect(kept.value!.paged.items, hasLength(20));
    expect(kept.value!.paged.isLoadingMore, isFalse);

    reloadFails = false;
    await c.read(provider.notifier).loadMore();
    expect(c.read(provider).value!.paged.items, hasLength(40));
  });

  test(
    'a page from before a reload that ends late lets no page load twice',
    () async {
      final adapter = FakeHttpAdapter({
        'GET $shortLinksList': (o) {
          final index = int.parse(o.uri.queryParameters['pageIndex']!);
          return FakeResponse(
            200,
            okEnvelope({
              'data': [
                for (var n = 1; n <= 20; n++)
                  linkJson(
                    'link-$index-$n',
                    title: 'Link $index.$n',
                    code: 'link-$index-$n',
                  ),
              ],
              'pagination': {
                'count': 60,
                'totalPages': 3,
                'isNext': index < 3,
                'isPrev': index > 1,
                'nextPage': index < 3 ? index + 1 : null,
              },
            }),
          );
        },
      });
      final c = ProviderContainer(
        retry: (_, __) => null,
        overrides: [dioProvider.overrideWithValue(fakeDio(adapter))],
      );
      addTearDown(c.dispose);
      final provider = shortLinksControllerProvider('');
      final sub = c.listen(provider, (_, __) {});
      addTearDown(sub.close);
      await c.read(provider.future);
      int pageTwoAsks() => adapter.requests
          .where((o) => o.uri.queryParameters['pageIndex'] == '2')
          .length;

      // Page 2 is on its way when the list is pulled to refresh.
      final early = Completer<void>();
      adapter.holds['GET $shortLinksList'] = early.future;
      final before = c.read(provider.notifier).loadMore();
      await pumpEventQueue();
      unawaited(adapter.holds.remove('GET $shortLinksList'));
      await c.refresh(provider.future);

      // The fresh list asks for its own page 2, which takes a while.
      final later = Completer<void>();
      adapter.holds['GET $shortLinksList'] = later.future;
      final after = c.read(provider.notifier).loadMore();
      await pumpEventQueue();
      expect(pageTwoAsks(), 2);

      // The page from before the refresh ends first. Scrolling on joins the
      // page 2 still on its way instead of asking for it again.
      early.complete();
      await before;
      unawaited(c.read(provider.notifier).loadMore());
      await pumpEventQueue();
      expect(pageTwoAsks(), 2);

      later.complete();
      await after;
      final items = c.read(provider).value!.paged.items;
      expect(items, hasLength(40));
      expect(items.map((l) => l.id).toSet(), hasLength(40));
    },
  );
}
