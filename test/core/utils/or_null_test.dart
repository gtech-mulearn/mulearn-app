import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/utils/or_null.dart';

void main() {
  test('what is there stays as it is', () async {
    expect(await Future.value(3).orNull(), 3);
    expect(await Future<int?>.value().orNull(), isNull);
  });

  test('what fails is null, whatever went wrong', () async {
    expect(await Future<int>.error(Exception('down')).orNull(), isNull);
    expect(await Future<int>.error(StateError('gone')).orNull(), isNull);
    expect(
      await Future<int>.delayed(
        Duration.zero,
        () => throw const FormatException(),
      ).orNull(),
      isNull,
    );
  });
}
