import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/merged_pages.dart';
import 'package:mulearn_app/core/network/paging.dart';

/// A list with rows of [items], such as "a9": the list it is from, and what
/// it is sorted by, the highest first.
PagedState<String> _list(List<String> items, {bool more = false}) =>
    PagedState(items: items, hasMore: more);

int _highestFirst(String a, String b) =>
    int.parse(b.substring(1)).compareTo(int.parse(a.substring(1)));

MergedPages<String> _merge(List<PagedState<String>> lists) =>
    mergePages(lists, _highestFirst);

void main() {
  group('complete lists', () {
    test('are one, in order', () {
      final (:rows, :next, loaded: _) = _merge([
        _list(['a9', 'a5', 'a1']),
        _list(['b8', 'b2']),
        _list(['c3']),
      ]);
      expect(rows.items, ['a9', 'b8', 'a5', 'c3', 'b2', 'a1']);
      expect(rows.hasMore, isFalse);
      expect(next, isNull);
    });

    test('keep the order of the lists where the rows are alike', () {
      final (:rows, next: _, loaded: _) = _merge([
        _list(['a5', 'a3']),
        _list(['b5', 'b3']),
      ]);
      expect(rows.items, ['a5', 'b5', 'a3', 'b3']);
    });

    test('can be empty', () {
      expect(_merge([_list([]), _list([])]).rows, _list([]));
      expect(
        _merge([
          _list([]),
          _list(['b2']),
        ]).rows,
        _list(['b2']),
      );
      expect(_merge([]).rows, _list([]));
    });
  });

  group('while there is more', () {
    test('rows after the end of a list wait for the rest of it', () {
      final (:rows, :next, loaded: _) = _merge([
        _list(['a9', 'a5'], more: true),
        _list(['b8', 'b6', 'b4', 'b2']),
      ]);
      // A row to come can be "a4" or "a3".
      expect(rows.items, ['a9', 'b8', 'b6', 'a5']);
      expect(rows.hasMore, isTrue);
      expect(next, 0);
    });

    test('the list that ends first goes on', () {
      final (:rows, :next, loaded: _) = _merge([
        _list(['a9', 'a2'], more: true),
        _list(['b8', 'b6'], more: true),
        _list(['c7', 'c4'], more: true),
      ]);
      expect(rows.items, ['a9', 'b8', 'c7', 'b6']);
      expect(next, 1);
    });

    test('a complete one never does, however soon it ends', () {
      final (:rows, :next, loaded: _) = _merge([
        _list(['a9']),
        _list(['b8', 'b3'], more: true),
      ]);
      expect(rows.items, ['a9', 'b8', 'b3']);
      expect(next, 1);
    });

    test('nothing is known before a list without rows so far', () {
      final (:rows, :next, loaded: _) = _merge([
        _list(['a9'], more: true),
        _list([], more: true),
      ]);
      expect(rows.items, isEmpty);
      expect(rows.hasMore, isTrue);
      expect(next, 1);
    });

    test('a list that is only roughly in order goes to its lowest row', () {
      final (:rows, :next, loaded: _) = _merge([
        _list(['a9', 'a4', 'a6'], more: true),
        _list(['b8', 'b5', 'b1']),
      ]);
      expect(rows.items, ['a9', 'b8', 'a6', 'b5', 'a4']);
      expect(next, 0);
    });

    test('it loads, or couldn’t, as the list that goes on does', () {
      final loading = _list(['a5'], more: true).copyWith(isLoadingMore: true);
      final failed = _list(['b7'], more: true).copyWith(loadMoreError: 'down');
      expect(
        _merge([
          loading,
          _list(['b4'], more: true),
        ]).rows,
        _list(['a5'], more: true).copyWith(isLoadingMore: true),
      );
      expect(
        _merge([loading, failed]).rows,
        _list(['b7'], more: true).copyWith(loadMoreError: 'down'),
      );
    });

    test('those that wait are known, too, for a page with the first few', () {
      expect(
        _merge([
          _list(['a9', 'a5'], more: true),
          _list(['b8', 'b4', 'b2']),
          _list([], more: true),
        ]).loaded,
        ['a9', 'b8', 'a5', 'b4', 'b2'],
      );
    });
  });

  group('held up', () {
    const loading = AsyncLoading<int>();
    const failed = AsyncError<int>('down', StackTrace.empty);
    const there = AsyncData(1);
    final rows = _list(['a5'], more: true);

    test('by nothing, they are as they were', () {
      expect(rows.heldUpBy(there), rows);
      final busy = rows.copyWith(isLoadingMore: true);
      expect(busy.heldUpBy(there), busy);
      final stopped = rows.copyWith(loadMoreError: 'no');
      expect(stopped.heldUpBy(there), stopped);
    });

    test('their end says that the lists load, or couldn’t', () {
      expect(rows.heldUpBy(loading), rows.copyWith(isLoadingMore: true));
      expect(rows.heldUpBy(failed), rows.copyWith(loadMoreError: 'down'));
    });

    test('when they are all there, nothing has to be said', () {
      final complete = _list(['a5']);
      expect(complete.heldUpBy(loading), complete);
      expect(complete.heldUpBy(failed), complete);
    });
  });
}
