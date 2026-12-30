import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logger/logger.dart';
import 'package:mulearn_app/core/network/paged_rows.dart';

/// A list of numbers, ten to a page.
class _Numbers extends AsyncNotifier<PagedRows<int>>
    with PagedRowsNotifier<int> {
  _Numbers(this.server);

  final _Server server;

  @override
  Future<PagedRows<int>> build() => loadRows();

  @override
  Future<PageOf<int>> fetchPage(int pageIndex) => server.page(pageIndex);

  /// 1005 is a newer 5.
  @override
  Object idOf(int row) => row % 1000;
}

class _Server {
  _Server({required this.pages});

  int pages;

  /// Pages that fail.
  final failing = <int>{};

  /// Every page asked for, in order.
  final asked = <int>[];

  /// While set, replies wait for it.
  Completer<void>? hold;

  /// The same, for one page.
  final holds = <int, Completer<void>>{};

  /// Added to the numbers of one page.
  final shifted = <int, int>{};

  /// Added to every number, so a reload can answer with other rows.
  int offset = 0;

  /// Like the backend, it answers with the last page for one after it.
  Future<PageOf<int>> page(int index) async {
    asked.add(index);
    final page = min(index, pages);
    final first = offset + (page - 1) * 10 + (shifted[index] ?? 0);
    final last = pages;
    await hold?.future;
    await holds[index]?.future;
    if (failing.contains(index)) throw StateError('page $index');
    return (
      items: [for (var i = 0; i < 10; i++) first + i],
      hasNext: page < last,
      count: last * 10,
    );
  }
}

/// The paging of a list that uses [PagedRowsNotifier].
void main() {
  late _Server server;
  late ProviderContainer container;
  late AsyncNotifierProvider<_Numbers, PagedRows<int>> list;

  setUp(() {
    server = _Server(pages: 3);
    list = AsyncNotifierProvider(() => _Numbers(server));
    container = ProviderContainer(retry: (_, _) => null);
    addTearDown(container.dispose);
    container.listen(list, (_, _) {}, onError: (_, _) {});
  });

  PagedRows<int> view() => container.read(list).value!;
  Future<void> loadMore() => container.read(list.notifier).loadMore();

  test('the first page, then the next ones until the last', () async {
    await container.read(list.future);
    expect(view().paged.items, [for (var i = 0; i < 10; i++) i]);
    expect(view().count, 30);
    expect(view().paged.hasMore, isTrue);

    await loadMore();
    await loadMore();
    expect(view().paged.items, [for (var i = 0; i < 30; i++) i]);
    expect(view().paged.hasMore, isFalse);

    await loadMore();
    expect(server.asked, [1, 2, 3], reason: 'nothing follows the last page');
  });

  test('a row that moved to the next page is shown once', () async {
    await container.read(list.future);
    // Two new rows came first, so page 2 starts with 8 and 9 again.
    server.offset = -2;
    await loadMore();

    expect(view().paged.items, [for (var i = 0; i < 18; i++) i]);
  });

  test('also when it changed on the way', () async {
    await container.read(list.future);
    // Page 2 starts with newer versions of 8 and 9.
    server.offset = 998;
    await loadMore();

    expect(view().paged.items, [
      for (var i = 0; i < 10; i++) i,
      for (var i = 10; i < 18; i++) 1000 + i,
    ]);
  });

  test('two calls while a page is on its way ask for it once', () async {
    await container.read(list.future);
    server.hold = Completer();
    final both = Future.wait([loadMore(), loadMore()]);
    await pumpEventQueue();
    expect(view().paged.isLoadingMore, isTrue);
    expect(view().count, 30, reason: 'the header still counts them all');
    server.hold!.complete();
    await both;

    expect(server.asked, [1, 2]);
    expect(view().paged.isLoadingMore, isFalse);
  });

  test(
    'a page that fails keeps the rows, and can be asked for again',
    () async {
      await container.read(list.future);
      server.failing.add(2);
      await loadMore();
      expect(view().paged.items, hasLength(10));
      expect(view().count, 30);
      expect(view().paged.loadMoreError, isStateError);
      expect(view().paged.isLoadingMore, isFalse);
      expect(view().paged.hasMore, isTrue);

      server
        ..failing.clear()
        ..hold = Completer();
      final retry = loadMore();
      expect(view().paged.isLoadingMore, isTrue);
      expect(view().paged.loadMoreError, isNull, reason: 'it tries again');
      server.hold!.complete();
      await retry;
      expect(view().paged.items, [for (var i = 0; i < 20; i++) i]);
    },
  );

  test('a reload drops a page that is still on its way', () async {
    await container.read(list.future);
    await loadMore();
    final late = server.hold = Completer();
    final dropped = loadMore();
    await pumpEventQueue();

    server
      ..hold = null
      ..offset = 100;
    container.invalidate(list);
    await container.read(list.future);
    // Without waiting for the page that was dropped.
    await loadMore();
    expect(server.asked, [1, 2, 3, 1, 2, 3]);
    late.complete();
    await dropped;

    expect(view().paged.items, [for (var i = 0; i < 30; i++) 100 + i]);
    expect(view().paged.isLoadingMore, isFalse);
  });

  group('a reload', () {
    Future<void> reload() {
      container.invalidate(list);
      return container.read(list.future);
    }

    /// Loads the first [pages] of the list.
    Future<void> scrollTo(int pages) async {
      await container.read(list.future);
      for (var page = 2; page <= pages; page++) {
        await loadMore();
      }
      server.asked.clear();
    }

    test('brings back every page that was loaded, all at once', () async {
      await scrollTo(2);
      final reply = server.hold = Completer();
      server.offset = 100;
      container.invalidate(list);
      final fresh = container.read(list.future);
      await pumpEventQueue();
      expect(server.asked, [1, 2], reason: 'page 2 doesn’t wait for page 1');

      reply.complete();
      await fresh;
      expect(view().paged.items, [for (var i = 0; i < 20; i++) 100 + i]);
      expect(view().paged.hasMore, isTrue);
      expect(view().count, 30);
      await loadMore();
      expect(server.asked, [1, 2, 3]);
    });

    test('of a long list brings back five, and scrolling the rest', () async {
      server.pages = 8;
      await scrollTo(7);
      await reload();
      expect(server.asked, [1, 2, 3, 4, 5]);
      expect(view().paged.items, hasLength(50));
      expect(view().paged.hasMore, isTrue);

      await loadMore();
      expect(server.asked.last, 6);
      expect(view().paged.items, [for (var i = 0; i < 60; i++) i]);
    });

    test('of a list that got shorter ends where that ends', () async {
      await scrollTo(3);
      server.pages = 2;
      await reload();
      expect(server.asked, [1, 2, 3]);
      expect(view().paged.items, [for (var i = 0; i < 20; i++) i]);
      expect(view().paged.hasMore, isFalse);
      expect(view().count, 20);

      // It has only two pages now, so that is what the next reload asks for.
      server.asked.clear();
      await reload();
      expect(server.asked, [1, 2]);
    });

    test('of a list with one page left ends there', () async {
      await scrollTo(3);
      server.pages = 1;
      await reload();
      expect(view().paged.items, [for (var i = 0; i < 10; i++) i]);
      expect(view().paged.hasMore, isFalse);
      expect(view().count, 10);
    });

    test('shows a row that moved to the next page on the way once', () async {
      await scrollTo(2);
      // A new row came in between the answers: page 2 starts with 9.
      server.shifted[2] = -1;
      await reload();
      expect(view().paged.items, [for (var i = 0; i < 19; i++) i]);
    });

    test('that misses a page fails, and keeps the rows', () async {
      await scrollTo(3);
      server
        ..failing.add(2)
        // The other pages needn't be waited for.
        ..holds[3] = Completer();
      container.invalidate(list);
      await expectLater(container.read(list.future), throwsStateError);
      expect(container.read(list).hasError, isTrue);
      expect(view().paged.items, [for (var i = 0; i < 30; i++) i]);

      // The next one asks for all of them again.
      server
        ..asked.clear()
        ..failing.clear()
        ..holds.clear();
      await reload();
      expect(server.asked, [1, 2, 3]);
      expect(view().paged.items, [for (var i = 0; i < 30; i++) i]);
    });

    test('overtaken by another doesn’t count', () async {
      await scrollTo(3);
      final slow = server.hold = Completer();
      server.pages = 1;
      container
        ..invalidate(list)
        ..read(list);
      await pumpEventQueue();

      // The first answers after the second, with a list that was shorter.
      server
        ..hold = null
        ..pages = 4;
      await reload();
      slow.complete();
      await pumpEventQueue();
      expect(view().paged.items, [for (var i = 0; i < 30; i++) i]);
      await loadMore();
      expect(server.asked.last, 4, reason: 'after the three that are shown');
      expect(view().paged.items, [for (var i = 0; i < 40; i++) i]);
    });
  });

  test('a reload that fails keeps the rows, no longer waiting', () async {
    await container.read(list.future);
    final late = server.hold = Completer();
    final dropped = loadMore();
    await pumpEventQueue();

    server
      ..hold = null
      ..failing.add(1);
    container.invalidate(list);
    await pumpEventQueue();
    late.complete();
    await dropped;

    final now = container.read(list);
    expect(now.hasError, isTrue);
    expect(now.value!.paged.items, hasLength(10));
    expect(now.value!.paged.isLoadingMore, isFalse);
  });

  group('a page that comes after the list was closed', () {
    final logged = <String>[];
    void log(LogEvent event) => logged.add('${event.message}');

    setUp(() {
      logged.clear();
      Logger.addLogListener(log);
      addTearDown(() => Logger.removeLogListener(log));
    });

    test('is dropped', () async {
      await container.read(list.future);
      final late = server.hold = Completer();
      final more = loadMore();
      await pumpEventQueue();
      container.dispose();
      late.complete();
      await expectLater(more, completes);
      expect(logged, isEmpty, reason: 'nothing went wrong');
    });

    test('is dropped too when it failed', () async {
      await container.read(list.future);
      final late = server.hold = Completer();
      server.failing.add(2);
      final more = loadMore();
      await pumpEventQueue();
      container.dispose();
      late.complete();
      await expectLater(more, completes);
      expect(logged, ['_Numbers: no next page']);
    });
  });

  test('nothing is asked for while the first page loads', () async {
    await container.read(list.future);
    final first = server.hold = Completer();
    container.invalidate(list);
    await pumpEventQueue();
    await loadMore();
    expect(server.asked, [1, 1]);
    first.complete();
    await container.read(list.future);
  });

  group('replacing a row', () {
    void replace(int row) => container.read(list.notifier).replaceRow(row);

    test('puts it in the place of the one with its id', () async {
      await container.read(list.future);
      await loadMore();
      replace(1005);

      expect(view().paged.items, [
        for (var i = 0; i < 20; i++)
          if (i == 5) 1005 else i,
      ]);
      expect(view().paged.hasMore, isTrue);
      expect(view().count, 30);
      expect(server.asked, [1, 2], reason: 'nothing is loaded again');
      await loadMore();
      expect(server.asked, [1, 2, 3], reason: 'the next page is still next');
    });

    test('changes nothing when the list does not have it', () async {
      await container.read(list.future);
      final before = container.read(list);
      replace(77);
      expect(container.read(list), same(before));
    });

    test('changes nothing before the list has loaded', () async {
      final first = Completer<void>();
      server = _Server(pages: 3)..hold = first;
      list = AsyncNotifierProvider(() => _Numbers(server));
      container.listen(list, (_, _) {});
      replace(1005);
      expect(container.read(list).hasValue, isFalse);

      first.complete();
      await container.read(list.future);
      expect(view().paged.items, [for (var i = 0; i < 10; i++) i]);
    });

    test('a list that is loading again goes on doing so', () async {
      await container.read(list.future);
      final reload = server.hold = Completer();
      server.offset = 100;
      container
        ..invalidate(list)
        ..read(list);
      replace(1005);
      expect(container.read(list).isLoading, isTrue);
      expect(view().paged.items, contains(1005));
      await loadMore();
      expect(server.asked, [1, 1], reason: 'no next page meanwhile');

      final fresh = container.read(list.future);
      reload.complete();
      expect((await fresh).paged.items, [for (var i = 0; i < 10; i++) 100 + i]);
      expect(container.read(list).isLoading, isFalse);
      expect(view().paged.items, contains(105));
    });

    for (final fails in [false, true]) {
      final how = fails ? 'fails' : 'lands';
      test('is kept when a next page $how after it', () async {
        await container.read(list.future);
        final next = server.hold = Completer();
        if (fails) server.failing.add(2);
        final loading = loadMore();
        await pumpEventQueue();
        replace(1005);
        next.complete();
        await loading;

        expect(view().paged.items.take(6), [0, 1, 2, 3, 4, 1005]);
        expect(view().paged.items, hasLength(fails ? 10 : 20));
        expect(view().paged.loadMoreError, fails ? isStateError : isNull);
        expect(view().paged.isLoadingMore, isFalse);
      });
    }
  });

  group('removing a row', () {
    void remove(int row) => container.read(list.notifier).removeRow(row);

    test('takes it out, and counts one less', () async {
      await container.read(list.future);
      remove(5);

      expect(view().paged.items, [0, 1, 2, 3, 4, 6, 7, 8, 9]);
      expect(view().count, 29);
      expect(view().paged.hasMore, isTrue);
      expect(server.asked, [1], reason: 'nothing is loaded again');
    });

    test('changes nothing when the list does not have it', () async {
      await container.read(list.future);
      final before = container.read(list);
      remove(77);
      expect(container.read(list), same(before));
    });

    test('a list that is loading again goes on doing so', () async {
      await container.read(list.future);
      final reload = server.hold = Completer();
      container
        ..invalidate(list)
        ..read(list);
      remove(5);
      expect(container.read(list).isLoading, isTrue);
      expect(view().paged.items, isNot(contains(5)));

      final fresh = container.read(list.future);
      reload.complete();
      expect((await fresh).count, 30, reason: 'what the server says counts');
    });
  });

  test('a list that closed meanwhile takes nothing in', () async {
    await container.read(list.future);
    final late = server.hold = Completer();
    final dropped = loadMore();
    await pumpEventQueue();
    container.dispose();
    late.complete();

    await expectLater(dropped, completes);
  });
}
