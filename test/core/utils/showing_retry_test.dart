import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/utils/showing_retry.dart';

void main() {
  /// Loads again and again, each time with the next answer.
  late List<FutureOr<String> Function()> answers;
  late ProviderContainer container;
  final value = FutureProvider<String>((ref) async => answers.removeAt(0)());

  /// What a page shows of the provider now.
  String shown() => container
      .read(value)
      .showingRetry
      .when(
        skipError: true,
        skipLoadingOnReload: true,
        loading: () => 'loading',
        error: (error, _) => 'failed',
        data: (value) => value,
      );

  setUp(() {
    container = ProviderContainer(retry: (_, _) => null);
    addTearDown(container.dispose);
  });

  Future<void> load() async {
    container
      ..invalidate(value)
      ..listen(value, (_, _) {}, onError: (_, _) {});
    await pumpEventQueue();
  }

  test('a retry shows that it loads, then how it went', () async {
    final second = Completer<String>();
    answers = [() => throw StateError('down'), () => second.future];
    await load();
    expect(shown(), 'failed');

    await load();
    expect(shown(), 'loading');

    second.completeError(StateError('still down'));
    await pumpEventQueue();
    expect(shown(), 'failed');
  });

  test('a value that is there stays, whatever a reload does', () async {
    final second = Completer<String>();
    answers = [() => 'here', () => second.future];
    await load();
    expect(shown(), 'here');

    await load();
    expect(shown(), 'here');

    second.completeError(StateError('down'));
    await pumpEventQueue();
    expect(shown(), 'here');
  });
}
