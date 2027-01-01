import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';

/// Answers each load of [_value] in turn; a [Completer] keeps it waiting.
late List<FutureOr<Object?> Function()> _answers;
final _value = FutureProvider.autoDispose<Object?>((ref) async {
  ref.onDispose(() => _dropped = true);
  return _answers.removeAt(0)();
});

/// Whether nobody waits for the last load of [_value] any more.
var _dropped = false;

/// Another value of the same page.
late List<FutureOr<Object?> Function()> _otherAnswers;
final _other = FutureProvider.autoDispose<Object?>(
  (ref) async => _otherAnswers.removeAt(0)(),
);

class _Page extends ConsumerStatefulWidget {
  const _Page();

  @override
  ConsumerState<_Page> createState() => _PageState();
}

class _PageState extends ConsumerState<_Page> with HidesOutdated<_Page> {
  void saved() => hideOutdated(_value);

  void maybeSaved({AsyncValue<Object?>? since}) =>
      hideIfReloaded(_value, since: since);

  @override
  Widget build(BuildContext context) => watchUpToDate(_value).when(
    skipError: true,
    skipLoadingOnReload: true,
    loading: () => const Text('loading'),
    error: (error, _) => const Text('failed'),
    data: (value) => Text('$value'),
  );
}

/// A page that opens after something may have changed its value.
class _Opened extends _Page {
  const _Opened();

  @override
  ConsumerState<_Page> createState() => _OpenedState();
}

class _OpenedState extends _PageState {
  @override
  void initState() {
    super.initState();
    maybeSaved();
  }
}

/// Shows both values, each by itself.
class _TwoValues extends ConsumerStatefulWidget {
  const _TwoValues();

  @override
  ConsumerState<_TwoValues> createState() => _TwoValuesState();
}

class _TwoValuesState extends ConsumerState<_TwoValues>
    with HidesOutdated<_TwoValues> {
  void saved() {
    hideOutdated(_value);
    hideOutdated(_other);
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (final (name, provider) in [('one', _value), ('two', _other)])
        watchUpToDate(provider).when(
          skipError: true,
          skipLoadingOnReload: true,
          loading: () => Text('$name is loading'),
          error: (error, _) => Text('$name failed'),
          data: (value) => Text('$name is $value'),
        ),
    ],
  );
}

void main() {
  late ProviderContainer container;

  Future<_PageState> pump(WidgetTester tester) async {
    container = ProviderContainer(retry: (_, _) => null);
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: _Page()),
      ),
    );
    await tester.pump();
    return tester.state(find.byType(_Page));
  }

  testWidgets('a refresh keeps the value, also when it fails', (tester) async {
    final next = Completer<Object>();
    _answers = [() => 'old', () => next.future];
    await pump(tester);
    container.invalidate(_value);
    await tester.pump();
    expect(find.text('old'), findsOneWidget);

    next.completeError(StateError('down'));
    await tester.pump();
    await tester.pump();
    expect(find.text('old'), findsOneWidget);
  });

  testWidgets('after a save the old value gives way to the new one', (
    tester,
  ) async {
    final next = Completer<Object>();
    _answers = [() => 'old', () => next.future];
    final page = await pump(tester);
    container.invalidate(_value);
    page.saved();
    await tester.pump();
    expect(find.text('loading'), findsOneWidget);

    next.complete('new');
    await tester.pump();
    await tester.pump();
    expect(find.text('new'), findsOneWidget);
  });

  testWidgets('and to the error when the new one can’t be loaded', (
    tester,
  ) async {
    _answers = [
      () => 'old',
      () => throw StateError('down'),
      () => throw StateError('still down'),
      () => 'new',
    ];
    final page = await pump(tester);
    container.invalidate(_value);
    page.saved();
    await tester.pump();
    await tester.pump();
    expect(find.text('failed'), findsOneWidget);

    // Another try that fails doesn't bring it back either.
    container.invalidate(_value);
    await tester.pump();
    expect(find.text('old'), findsNothing);
    await tester.pump();
    expect(find.text('failed'), findsOneWidget);

    container.invalidate(_value);
    await tester.pump();
    await tester.pump();
    expect(find.text('new'), findsOneWidget);
  });

  testWidgets('also when loading it had failed before the form closed', (
    tester,
  ) async {
    _answers = [() => 'old', () => throw StateError('down')];
    final page = await pump(tester);
    container.invalidate(_value);
    await tester.pump();
    await tester.pump();
    expect(find.text('old'), findsOneWidget);

    page.saved();
    await tester.pump();
    expect(find.text('failed'), findsOneWidget);
  });

  testWidgets('“nothing there yet” is out of date like any value', (
    tester,
  ) async {
    final next = Completer<Object>();
    _answers = [() => null, () => null, () => next.future];
    final page = await pump(tester);
    expect(find.text('null'), findsOneWidget);
    // But not before something was saved.
    container.invalidate(_value);
    await tester.pump();
    expect(find.text('null'), findsOneWidget);
    await tester.pump();

    container.invalidate(_value);
    page.saved();
    await tester.pump();
    expect(find.text('loading'), findsOneWidget);
    next.complete('new');
    await tester.pump();
    await tester.pump();
    expect(find.text('new'), findsOneWidget);
  });

  testWidgets('a value that is new already stays', (tester) async {
    final later = Completer<Object>();
    _answers = [() => 'new', () => later.future];
    final page = await pump(tester);
    page.saved();
    // A later refresh of it is a refresh like any other.
    container.invalidate(_value);
    await tester.pump();
    expect(find.text('new'), findsOneWidget);
    later.complete('newer');
    await tester.pump();
    await tester.pump();
    expect(find.text('newer'), findsOneWidget);
  });

  group('when it isn’t known whether something was saved', () {
    testWidgets('a value that is loaded again is out of date', (tester) async {
      final next = Completer<Object>();
      _answers = [() => 'old', () => next.future];
      final page = await pump(tester);
      final before = container.read(_value);
      container.invalidate(_value);
      page.maybeSaved(since: before);
      await tester.pump();
      expect(find.text('loading'), findsOneWidget);

      next.complete('new');
      await tester.pump();
      await tester.pump();
      expect(find.text('new'), findsOneWidget);
    });

    testWidgets('also when that has failed by now', (tester) async {
      _answers = [() => 'old', () => throw StateError('down')];
      final page = await pump(tester);
      final before = container.read(_value);
      container.invalidate(_value);
      await tester.pump();
      await tester.pump();
      expect(find.text('old'), findsOneWidget);

      page.maybeSaved(since: before);
      await tester.pump();
      expect(find.text('failed'), findsOneWidget);
    });

    testWidgets('and when it had failed before, too', (tester) async {
      _answers = [
        () => 'old',
        () => throw StateError('down'),
        () => throw StateError('still down'),
      ];
      final page = await pump(tester);
      container.invalidate(_value);
      await tester.pump();
      await tester.pump();
      final before = container.read(_value);
      expect(before.hasError, isTrue);

      container.invalidate(_value);
      await tester.pump();
      await tester.pump();
      page.maybeSaved(since: before);
      await tester.pump();
      expect(find.text('failed'), findsOneWidget);
    });

    testWidgets('one that wasn’t stays, whatever a refresh before said', (
      tester,
    ) async {
      _answers = [() => 'old', () => throw StateError('down')];
      final page = await pump(tester);
      page.maybeSaved(since: container.read(_value));
      await tester.pump();
      expect(find.text('old'), findsOneWidget);

      container.invalidate(_value);
      await tester.pump();
      await tester.pump();
      page
        ..maybeSaved(since: container.read(_value))
        // Without a "since" it is about what loads now.
        ..maybeSaved();
      await tester.pump();
      expect(find.text('old'), findsOneWidget);
    });

    /// Opens a page while something else keeps [_value], which is loaded
    /// again as it opens.
    Future<void> openReloading(WidgetTester tester) async {
      container = ProviderContainer(retry: (_, _) => null);
      addTearDown(container.dispose);
      Widget show(Widget page) => UncontrolledProviderScope(
        container: container,
        child: MaterialApp(home: page),
      );
      await tester.pumpWidget(show(const SizedBox()));
      container.listen(_value, (_, _) {}, onError: (_, _) {});
      await tester.pump();
      expect(container.read(_value).value, 'old');
      container.invalidate(_value);
      await tester.pumpWidget(show(const _Opened()));
    }

    testWidgets('a page that opens doesn’t show what is loaded again', (
      tester,
    ) async {
      final next = Completer<Object>();
      _answers = [() => 'old', () => next.future];
      await openReloading(tester);
      expect(find.text('loading'), findsOneWidget);

      next.complete('new');
      await tester.pump();
      await tester.pump();
      expect(find.text('new'), findsOneWidget);
    });

    testWidgets('and says when that failed', (tester) async {
      _answers = [
        () => 'old',
        () => throw StateError('down'),
        () => 'new',
        () => throw StateError('down again'),
      ];
      await openReloading(tester);
      await tester.pump();
      expect(find.text('failed'), findsOneWidget);

      container.invalidate(_value);
      await tester.pump();
      await tester.pump();
      expect(find.text('new'), findsOneWidget);
      // From here on a refresh is like any other.
      container.invalidate(_value);
      await tester.pump();
      await tester.pump();
      expect(find.text('new'), findsOneWidget);
    });
  });

  testWidgets('a retry after a failed first load shows that it loads', (
    tester,
  ) async {
    final second = Completer<Object>();
    _answers = [() => throw StateError('down'), () => second.future];
    await pump(tester);
    await tester.pump();
    expect(find.text('failed'), findsOneWidget);

    container.invalidate(_value);
    await tester.pump();
    expect(find.text('loading'), findsOneWidget);
    second.complete('here');
    await tester.pump();
    await tester.pump();
    expect(find.text('here'), findsOneWidget);
  });

  testWidgets('several values of a page each wait for their own', (
    tester,
  ) async {
    final (nextOne, nextTwo) = (Completer<Object>(), Completer<Object>());
    _answers = [() => 'old', () => nextOne.future];
    _otherAnswers = [() => 'old too', () => nextTwo.future];
    container = ProviderContainer(retry: (_, _) => null);
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: _TwoValues()),
      ),
    );
    await tester.pump();
    expect(find.text('one is old'), findsOneWidget);
    expect(find.text('two is old too'), findsOneWidget);

    container
      ..invalidate(_value)
      ..invalidate(_other);
    tester.state<_TwoValuesState>(find.byType(_TwoValues)).saved();
    await tester.pump();
    expect(find.text('one is loading'), findsOneWidget);
    expect(find.text('two is loading'), findsOneWidget);

    nextTwo.complete('new');
    await tester.pump();
    await tester.pump();
    expect(find.text('one is loading'), findsOneWidget);
    expect(find.text('two is new'), findsOneWidget);

    nextOne.complete('new');
    await tester.pump();
    await tester.pump();
    expect(find.text('one is new'), findsOneWidget);
  });

  testWidgets('a value that the save didn’t change is kept again after it', (
    tester,
  ) async {
    final later = Completer<Object?>();
    _answers = [() => null, () => null, () => later.future];
    final page = await pump(tester);
    container.invalidate(_value);
    page.saved();
    await tester.pump();
    await tester.pump();
    expect(find.text('null'), findsOneWidget);

    // A later refresh is one like any other, also when it fails.
    container.invalidate(_value);
    await tester.pump();
    expect(find.text('null'), findsOneWidget);
    later.completeError(StateError('down'));
    await tester.pump();
    await tester.pump();
    expect(find.text('null'), findsOneWidget);
  });

  testWidgets('a page that closes stops waiting', (tester) async {
    final next = Completer<Object>();
    _answers = [() => 'old', () => next.future];
    final page = await pump(tester);
    container.invalidate(_value);
    page.saved();
    _dropped = false;
    await tester.pump();
    expect(_dropped, isFalse);

    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const SizedBox()),
    );
    await tester.pump();
    expect(_dropped, isTrue);
  });
}
