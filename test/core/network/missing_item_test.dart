import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/missing_item.dart';

void main() {
  const gone = ApiException(message: 'Gone.', kind: ApiErrorKind.notFound);
  const down = ApiException(message: 'Down.', kind: ApiErrorKind.server);
  AsyncValue<String> failed(Object error) =>
      AsyncValue.error(error, StackTrace.empty);

  test('an item the backend doesn’t have is missing', () {
    expect(failed(gone).isMissing, isTrue);
  });

  test('any other failure says nothing about the item', () {
    expect(failed(down).isMissing, isFalse);
    expect(failed(StateError('odd')).isMissing, isFalse);
    expect(const AsyncValue.data('here').isMissing, isFalse);
    expect(const AsyncValue<String>.loading().isMissing, isFalse);
  });

  test('also when it was there before', () async {
    ApiException? error;
    final item = FutureProvider<String>(
      (ref) async => error == null ? 'here' : throw error,
    );
    final container = ProviderContainer(retry: (_, _) => null);
    addTearDown(container.dispose);
    container.listen(item, (_, _) {}, onError: (_, _) {});
    await container.read(item.future);

    error = gone;
    container.invalidate(item);
    await pumpEventQueue();
    final now = container.read(item);
    expect(now.value, 'here');
    expect(now.isMissing, isTrue);
  });
}
