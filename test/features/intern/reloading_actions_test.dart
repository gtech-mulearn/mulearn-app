import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reloading_actions.dart';

/// What happened, in order.
final _log = <String>[];

final _actions = NotifierProvider.autoDispose<_Actions, void>(_Actions.new);

class _Actions extends Notifier<void> with ReloadingActions {
  @override
  void build() => ref.onDispose(() => _log.add('gone'));

  @override
  void reload() => _log.add('reload');

  Future<void> change(Future<void> done, {bool more = false}) => thenReload(
    () => done.then((_) => _log.add('changed')),
    also: more ? () => _log.add('more') : null,
  );
}

/// A change, and what is loaded again after it.
void main() {
  setUp(_log.clear);

  test('after a change everything it can have touched loads again', () async {
    final container = ProviderContainer.test();
    await container.read(_actions.notifier).change(Future<void>.value());
    expect(_log, ['changed', 'reload']);
  });

  test('and what else that one change touches', () async {
    final container = ProviderContainer.test();
    await container
        .read(_actions.notifier)
        .change(Future<void>.value(), more: true);
    expect(_log, ['changed', 'reload', 'more']);
  });

  test('also after a failure, which the caller gets', () async {
    final container = ProviderContainer.test();
    final failure = Exception('lost');
    await expectLater(
      container
          .read(_actions.notifier)
          .change(Future<void>.error(failure), more: true),
      throwsA(failure),
    );
    expect(_log, ['reload', 'more']);
  });

  test('it stays until the change is through, though nobody listens', () async {
    final container = ProviderContainer.test();
    final answer = Completer<void>();
    final change = container.read(_actions.notifier).change(answer.future);
    await container.pump();
    expect(_log, isEmpty);

    answer.complete();
    await change;
    await container.pump();
    expect(_log, ['changed', 'reload', 'gone']);
  });

  test('nothing is loaded any more once the app let go of it', () async {
    final container = ProviderContainer();
    final answer = Completer<void>();
    final change = container
        .read(_actions.notifier)
        .change(answer.future, more: true);
    container.dispose();
    answer.complete();
    await change;
    expect(_log, ['gone', 'changed']);
  });
}
