import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/features/short_links/presentation/providers/short_links_providers.dart';

import '../../support/fake_http_adapter.dart';
import 'short_links_test_support.dart';

/// The short links list, page by page, as the list screen drives it.
void main() {
  test('a page dropped by a reload that fails leaves the list free to load '
      'more', () async {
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

    page.complete();
    await loading;
    // Page 2 belonged to the rows from before the reload, so it's dropped;
    // those rows, kept on screen, no longer wait for it.
    final kept = c.read(provider).value!.paged;
    expect(kept.items, hasLength(20));
    expect(kept.isLoadingMore, isFalse);

    reloadFails = false;
    await c.read(provider.notifier).loadMore();
    expect(c.read(provider).value!.paged.items, hasLength(40));
  });
}
