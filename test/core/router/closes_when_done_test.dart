import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/closes_when_done.dart';

class _Form extends StatefulWidget {
  const _Form();

  @override
  State<_Form> createState() => _FormState();
}

class _FormState extends State<_Form> with ClosesWhenDone<_Form> {
  @override
  Widget build(BuildContext context) => const Text('Form');
}

/// A page that closes itself once its work is done.
void main() {
  Future<GoRouter> pump(WidgetTester tester, String at) async {
    final router = GoRouter(
      initialLocation: at,
      routes: [
        for (final name in ['hub', 'list', 'other'])
          GoRoute(path: '/$name', builder: (_, _) => Text(name)),
        GoRoute(path: '/form', builder: (_, _) => const _Form()),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    return router;
  }

  /// The form's work is done, with [result] for whoever opened it.
  void finish(WidgetTester tester, [Object? result]) => tester
      .state<_FormState>(find.byType(_Form, skipOffstage: false))
      .closePage(orGoTo: '/list', result: result);

  final form = find.byType(_Form, skipOffstage: false);

  for (final (how, from, to) in [
    ('goes back to where it was opened from', '/hub', '/hub'),
    ('goes to the other place when opened by a link', '/form', '/list'),
  ]) {
    testWidgets(how, (tester) async {
      final router = await pump(tester, from);
      if (from != '/form') unawaited(router.push('/form'));
      await tester.pumpAndSettle();
      finish(tester);
      await tester.pumpAndSettle();

      expect(router.state.uri.path, to);
      expect(form, findsNothing);
    });

    testWidgets('$how, and not before a page on top has closed', (
      tester,
    ) async {
      final router = await pump(tester, from);
      if (from != '/form') unawaited(router.push('/form'));
      await tester.pumpAndSettle();
      unawaited(router.push('/other'));
      await tester.pumpAndSettle();
      finish(tester);
      await tester.pumpAndSettle();
      expect(router.state.uri.path, '/other');

      router.pop();
      await tester.pumpAndSettle();
      expect(router.state.uri.path, to);
      expect(form, findsNothing);
    });
  }

  for (final waits in [false, true]) {
    testWidgets('hands its result to the page it was opened from'
        '${waits ? ', also when it had to wait' : ''}', (tester) async {
      final router = await pump(tester, '/hub');
      Object? result;
      unawaited(router.push('/form').then((value) => result = value));
      await tester.pumpAndSettle();
      if (waits) {
        unawaited(router.push('/other'));
        await tester.pumpAndSettle();
      }
      finish(tester, 'saved');
      await tester.pumpAndSettle();
      if (waits) router.pop();
      await tester.pumpAndSettle();

      expect(router.state.uri.path, '/hub');
      expect(result, 'saved');
    });
  }

  testWidgets('an open page stays while its work isn’t done', (tester) async {
    final router = await pump(tester, '/form');
    unawaited(router.push('/other'));
    await tester.pumpAndSettle();
    router.pop();
    await tester.pumpAndSettle();

    expect(router.state.uri.path, '/form');
  });

  testWidgets('closed with everything else while it waited, it does nothing '
      'more', (tester) async {
    final router = await pump(tester, '/form');
    unawaited(router.push('/other'));
    await tester.pumpAndSettle();
    finish(tester);
    router.go('/hub');
    await tester.pumpAndSettle();

    expect(router.state.uri.path, '/hub');
  });
}
