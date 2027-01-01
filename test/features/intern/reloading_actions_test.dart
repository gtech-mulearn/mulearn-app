import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_changes.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reloading_actions.dart';

/// What happened, in order.
final _log = <String>[];

final _actions = NotifierProvider.autoDispose<_Actions, void>(_Actions.new);

class _Actions extends Notifier<void> with ReloadingActions {
  @override
  void build() => ref.onDispose(() => _log.add('gone'));

  @override
  void reload() => _log.add('reload');

  Future<void> change(
    Future<void> done, {
    Future<bool> Function()? isDone,
    bool more = false,
  }) => thenReload(
    () => done.then((_) => _log.add('changed')),
    isDone: isDone,
    also: more ? () => _log.add('more') : null,
  );
}

/// A change, and what is loaded again after it.
void main() {
  // Today is looked at again when the app comes back.
  TestWidgetsFlutterBinding.ensureInitialized();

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

  test('each is told once, when all of that has begun', () async {
    final container = ProviderContainer.test()
      ..listen(internChangesProvider, (_, count) => _log.add('told $count'));
    final actions = container.read(_actions.notifier);
    await actions.change(Future<void>.value(), more: true);
    expect(_log, ['changed', 'reload', 'more', 'told 1']);

    // The backend can have done it, though the answer got lost.
    _log.clear();
    await expectLater(
      actions.change(Future<void>.error(Exception('lost'))),
      throwsException,
    );
    expect(_log, ['reload', 'told 2']);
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

  test('what goes by the day goes by the one it is now', () async {
    var now = DateTime.utc(2026, 12, 30, 12);
    final container = ProviderContainer.test(
      overrides: [clockProvider.overrideWithValue(() => now)],
    )..listen(indiaTodayProvider, (_, _) {});
    expect(container.read(indiaTodayProvider), DateTime(2026, 12, 30));

    now = DateTime.utc(2026, 12, 31, 12);
    await container.read(_actions.notifier).change(Future<void>.value());
    expect(container.read(indiaTodayProvider), DateTime(2026, 12, 31));
  });

  group('a refusal', () {
    /// Tries a change that fails with [failure], where looking whether it is
    /// done already gives [found].
    Future<void> attempt(
      ApiException failure, {
      Future<bool> Function()? found,
    }) => ProviderContainer.test()
        .read(_actions.notifier)
        .change(
          Future<void>.error(failure),
          isDone: found == null
              ? null
              : () {
                  _log.add('looks');
                  return found();
                },
        );

    for (final status in [400, 409]) {
      final refusal = ApiException(message: 'No.', statusCode: status);

      test('($status) is fine once it is done already', () async {
        await attempt(refusal, found: () async => true);
        // What the look-up found is loaded, too.
        expect(_log, ['looks', 'reload']);
      });

      test('($status) is told when it isn’t', () async {
        await expectLater(
          attempt(refusal, found: () async => false),
          throwsA(same(refusal)),
        );
        expect(_log, ['looks', 'reload']);
      });

      test('($status) is told when that can’t be found out', () async {
        for (final error in [
          const ApiException(message: 'Down.', statusCode: 500),
          const FormatException('odd'),
        ]) {
          await expectLater(
            attempt(refusal, found: () async => throw error),
            throwsA(same(refusal)),
          );
        }
      });

      test('($status) is told when there is no way to know', () async {
        await expectLater(attempt(refusal), throwsA(same(refusal)));
        expect(_log, ['reload']);
      });
    }

    for (final status in [null, 401, 403, 404, 429, 500]) {
      test('isn’t meant by $status, so nobody looks', () async {
        final failure = ApiException(message: 'No.', statusCode: status);
        await expectLater(
          attempt(failure, found: () async => true),
          throwsA(same(failure)),
        );
        expect(_log, ['reload']);
      });
    }
  });
}
