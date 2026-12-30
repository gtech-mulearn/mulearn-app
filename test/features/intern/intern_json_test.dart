import 'package:flutter_test/flutter_test.dart' hide isTrue;
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';

void main() {
  test('text is trimmed, and nothing when it is empty', () {
    expect(textOrNull('  Looks good. '), 'Looks good.');
    expect(textOrNull(7), '7');
    expect(textOrNull('   '), isNull);
    expect(textOrNull(null), isNull);
  });

  test('a whole number, also from text', () {
    expect(intOrNull(12), 12);
    expect(intOrNull(12.0), 12);
    expect(intOrNull('12'), 12);
    expect(intOrNull('many'), isNull);
    expect(intOrNull(null), isNull);
  });

  test('a decimal, as the backend sends it', () {
    expect(doubleOrNull('7.50'), 7.5);
    expect(doubleOrNull(7), 7.0);
    expect(doubleOrNull(5.25), 5.25);
    expect(doubleOrNull(''), isNull);
    expect(doubleOrNull(null), isNull);
    expect(doubleOrNull('NaN hours'), isNull);
  });

  test('yes is only true', () {
    expect(isTrue(true), true);
    for (final other in [false, null, 1, 'true']) {
      expect(isTrue(other), false, reason: '$other');
    }
  });

  test('a moment, in UTC', () {
    expect(
      instantOrNull('2026-12-30T10:30:00+05:30'),
      DateTime.utc(2026, 12, 30, 5),
    );
    expect(instantOrNull('soon'), isNull);
    expect(instantOrNull(null), isNull);
  });

  test('a person’s name', () {
    expect(personName({'id': 'x', 'full_name': 'Meera Nair'}), 'Meera Nair');
    expect(personName({'id': 'x', 'full_name': ' '}), isNull);
    expect(personName({'id': 'x'}), isNull);
    expect(personName('Meera'), isNull);
    expect(personName(null), isNull);
  });

  test('the objects in a list, without what isn’t one', () {
    expect(
      objectsIn([
        {'id': 1},
        null,
        'x',
        {'id': 2},
      ]),
      [
        {'id': 1},
        {'id': 2},
      ],
    );
    expect(objectsIn(null), isEmpty);
    expect(objectsIn({'id': 1}), isEmpty);
  });
}
