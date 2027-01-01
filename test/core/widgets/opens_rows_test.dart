import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paged_rows.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/opens_rows.dart';

typedef _Row = ({int id, String name});

const _one = (id: 1, name: 'one');
const _two = (id: 2, name: 'two');

/// The rows the backend has, or why it doesn't say.
late FutureOr<List<_Row>> Function() _rows;

/// What the page of a row loads.
late FutureOr<_Row> Function() _item;

/// The lists that were asked for, by their search.
final _asked = <String>[];

class _Rows extends AsyncNotifier<PagedRows<_Row>>
    with PagedRowsNotifier<_Row> {
  _Rows(this.search);

  final String search;

  @override
  Future<PagedRows<_Row>> build() => loadRows();

  @override
  Future<PageOf<_Row>> fetchPage(int pageIndex) async {
    _asked.add(search);
    final rows = await _rows();
    return (items: rows, hasNext: false, count: rows.length);
  }

  @override
  Object idOf(_Row row) => row.id;
}

final _list = AsyncNotifierProvider.autoDispose
    .family<_Rows, PagedRows<_Row>, String>(_Rows.new);
final _page = FutureProvider.autoDispose.family<_Row, int>(
  (ref, id) async => _item(),
);

class _List extends ConsumerStatefulWidget {
  const _List();

  @override
  ConsumerState<_List> createState() => _ListState();
}

class _ListState extends ConsumerState<_List>
    with HidesOutdated<_List>, OpensRows<_List> {
  String _search = '';

  void search(String text) => setState(() => _search = text);

  Future<void> open(_Row row) => openRow(
    row,
    path: '/${row.id}',
    item: _page(row.id),
    list: () => _list(_search),
    rows: () => ref.read(_list(_search).notifier),
    reload: () => ref.invalidate(_list),
  );

  @override
  Widget build(BuildContext context) => watchUpToDate(_list(_search)).when(
    skipError: true,
    skipLoadingOnReload: true,
    loading: () => const Text('loading'),
    error: (error, _) => const Text('failed'),
    data: (view) =>
        Column(children: [for (final row in view.paged.items) Text(row.name)]),
  );
}

class _RowPage extends ConsumerWidget {
  const _RowPage(this.id);

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(_page(id));
    return const Text('the page');
  }
}

void main() {
  late ProviderContainer container;
  late GoRouter router;

  setUp(() {
    _rows = () => [_one, _two];
    _item = () => _one;
    _asked.clear();
  });

  Future<_ListState> pump(WidgetTester tester) async {
    container = ProviderContainer(retry: (_, _) => null);
    addTearDown(container.dispose);
    router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(path: '/', builder: (_, _) => const _List()),
        GoRoute(path: '/elsewhere', builder: (_, _) => const Text('else')),
        GoRoute(
          path: '/:id',
          builder: (_, state) =>
              _RowPage(int.parse(state.pathParameters['id']!)),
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
    await tester.pumpAndSettle();
    expect(find.text('one'), findsOneWidget);
    return tester.state(find.byType(_List));
  }

  /// Opens row 1's page, does [meanwhile] and comes back.
  Future<void> visit(
    WidgetTester tester,
    _ListState list, {
    void Function()? meanwhile,
  }) async {
    unawaited(list.open(_one));
    await tester.pumpAndSettle();
    expect(find.text('the page'), findsOneWidget);
    meanwhile?.call();
    await tester.pumpAndSettle();
    router.pop();
    await tester.pumpAndSettle();
    expect(find.text('the page'), findsNothing);
  }

  testWidgets('a row that is as it was costs nothing', (tester) async {
    final list = await pump(tester);
    await visit(tester, list);

    expect(find.text('one'), findsOneWidget);
    expect(_asked, ['']);
  });

  testWidgets('a row that changed says so, in every list', (tester) async {
    final list = await pump(tester);
    container.listen(_list('other'), (_, _) {});
    await tester.pumpAndSettle();
    _asked.clear();
    final reload = Completer<List<_Row>>();
    _rows = () => reload.future;
    _item = () => (id: 1, name: 'new');
    await visit(tester, list);

    // At once, not only when the list has loaded again.
    expect(find.text('new'), findsOneWidget);
    expect(find.text('one'), findsNothing);
    expect(find.text('two'), findsOneWidget);
    expect(_asked, unorderedEquals(['', 'other']));

    reload.complete([_two]);
    await tester.pumpAndSettle();
    expect(find.text('new'), findsNothing, reason: 'it left this list');
  });

  testWidgets('a row that is gone is taken out', (tester) async {
    final list = await pump(tester);
    final reload = Completer<List<_Row>>();
    _rows = () => reload.future;
    _item = () => throw const ApiException(
      message: 'No such row.',
      kind: ApiErrorKind.notFound,
    );
    await visit(tester, list);

    expect(find.text('one'), findsNothing);
    expect(find.text('two'), findsOneWidget);
    expect(_asked, ['', '']);
    reload.complete([_two]);
    await tester.pumpAndSettle();
  });

  testWidgets('a row that its page deleted is taken out', (tester) async {
    final list = await pump(tester);
    final reload = Completer<List<_Row>>();
    _rows = () => reload.future;
    unawaited(list.open(_one));
    await tester.pumpAndSettle();
    router.pop(true);
    await tester.pumpAndSettle();

    expect(find.text('one'), findsNothing);
    expect(find.text('two'), findsOneWidget);
    expect(_asked, ['', '']);
    reload.complete([_two]);
    await tester.pumpAndSettle();
    expect(find.text('two'), findsOneWidget);
  });

  testWidgets('a page that could not load says nothing about the row', (
    tester,
  ) async {
    final list = await pump(tester);
    _item = () => throw const ApiException(message: 'Offline.');
    await visit(tester, list);

    expect(find.text('one'), findsOneWidget);
    expect(_asked, ['']);
  });

  for (final (how, item) in [
    (
      'that couldn’t load once more',
      () => throw const ApiException(message: 'Offline.'),
    ),
    ('that still loads once more', () => Completer<_Row>().future),
  ]) {
    testWidgets('a page $how had shown something newer: so does the row', (
      tester,
    ) async {
      final list = await pump(tester);
      final reload = Completer<List<_Row>>();
      _item = () => (id: 1, name: 'new');
      await visit(
        tester,
        list,
        meanwhile: () {
          _rows = () => reload.future;
          _item = item;
          container.invalidate(_page);
        },
      );

      expect(find.text('new'), findsOneWidget);
      expect(find.text('one'), findsNothing);
      expect(_asked, ['', '']);
      // Also when the list can't be loaded.
      reload.completeError(const ApiException(message: 'Offline.'));
      await tester.pumpAndSettle();
      expect(find.text('new'), findsOneWidget);
      expect(find.text('two'), findsOneWidget);
    });
  }

  testWidgets('unless the list loads again, too: something changed', (
    tester,
  ) async {
    final list = await pump(tester);
    final reload = Completer<List<_Row>>();
    await visit(
      tester,
      list,
      meanwhile: () {
        _rows = () => reload.future;
        _item = () => throw const ApiException(message: 'Offline.');
        container
          ..invalidate(_page)
          ..invalidate(_list);
      },
    );

    expect(find.text('one'), findsNothing);
    expect(find.text('loading'), findsOneWidget);
    reload.complete([(id: 1, name: 'new')]);
    await tester.pumpAndSettle();
    expect(find.text('new'), findsOneWidget);
  });

  testWidgets('and also if that failed while the page was open', (
    tester,
  ) async {
    final list = await pump(tester);
    await visit(
      tester,
      list,
      meanwhile: () {
        _rows = () => throw const ApiException(message: 'Offline.');
        _item = () => throw const ApiException(message: 'Offline.');
        container
          ..invalidate(_page)
          ..invalidate(_list)
          // A covered page doesn't load it by itself.
          ..read(_list(''));
      },
    );

    expect(find.text('one'), findsNothing);
    expect(find.text('failed'), findsOneWidget);
  });

  testWidgets('a list that had failed to refresh before keeps its rows', (
    tester,
  ) async {
    final list = await pump(tester);
    _rows = () => throw const ApiException(message: 'Offline.');
    _item = () => throw const ApiException(message: 'Offline.');
    container.invalidate(_list);
    await tester.pumpAndSettle();
    await visit(tester, list);

    expect(find.text('one'), findsOneWidget);
    expect(find.text('failed'), findsNothing);
  });

  testWidgets('a list that loads again already is not asked twice', (
    tester,
  ) async {
    final list = await pump(tester);
    final reload = Completer<List<_Row>>();
    await visit(
      tester,
      list,
      meanwhile: () {
        _rows = () => reload.future;
        _item = () => (id: 1, name: 'new');
        container
          ..invalidate(_page)
          ..invalidate(_list);
      },
    );

    expect(find.text('new'), findsOneWidget);
    expect(_asked, ['', '']);
    reload.complete([(id: 1, name: 'new')]);
    await tester.pumpAndSettle();
    expect(find.text('new'), findsOneWidget);
  });

  testWidgets('the row changes in the list that is on screen then', (
    tester,
  ) async {
    final list = await pump(tester);
    final reload = Completer<List<_Row>>();
    _item = () => (id: 1, name: 'new');
    unawaited(list.open(_one));
    // What was typed just before is searched for now.
    list.search('typed');
    await tester.pumpAndSettle();
    _rows = () => reload.future;
    router.pop();
    await tester.pumpAndSettle();

    expect(find.text('new'), findsOneWidget);
    expect(find.text('one'), findsNothing);
    reload.complete([(id: 1, name: 'new')]);
    await tester.pumpAndSettle();
  });

  testWidgets('the list can be gone by then', (tester) async {
    final list = await pump(tester);
    unawaited(list.open(_one));
    await tester.pumpAndSettle();
    router.go('/elsewhere');
    await tester.pumpAndSettle();
    expect(find.text('else'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
