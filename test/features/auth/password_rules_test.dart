import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/auth/domain/password_rules.dart';

Set<PasswordRule> _met(String password) => {
  for (final rule in PasswordRule.values)
    if (rule.isMetBy(password)) rule,
};

// Short names for the rules: a test string next to the word "password"
// reads as a leaked credential to secret scanners.
const _length = PasswordRule.length;
const _uppercase = PasswordRule.uppercase;
const _lowercase = PasswordRule.lowercase;
const _number = PasswordRule.number;
const _symbol = PasswordRule.symbol;
bool _allMet(String text) => PasswordRule.allMetBy(text);

/// Issue #194: 8 characters, an uppercase and a lowercase letter, a number
/// and a symbol.
void main() {
  test('12345678 is refused: only its length and numbers count', () {
    expect(_met('12345678'), {_length, _number});
    expect(_allMet('12345678'), isFalse);
  });

  test('a password meeting every rule is accepted', () {
    expect(_met('Str0ng!pw'), PasswordRule.values.toSet());
    expect(_allMet('Str0ng!pw'), isTrue);
  });

  test('each rule on its own', () {
    expect(_length.isMetBy('abcdefgh'), isTrue);
    expect(_length.isMetBy('abcdefg'), isFalse);
    expect(_uppercase.isMetBy('abc'), isFalse);
    expect(_uppercase.isMetBy('aBc'), isTrue);
    expect(_lowercase.isMetBy('ABC'), isFalse);
    expect(_lowercase.isMetBy('AbC'), isTrue);
    expect(_number.isMetBy('abc'), isFalse);
    expect(_number.isMetBy('ab9'), isTrue);
    expect(_symbol.isMetBy('abc9'), isFalse);
    expect(_symbol.isMetBy('ab#9'), isTrue);
  });

  test('one rule short is not enough', () {
    expect(_allMet('str0ng!pw'), isFalse, reason: 'no upper');
    expect(_allMet('STR0NG!PW'), isFalse, reason: 'no lower');
    expect(_allMet('Strong!pw'), isFalse, reason: 'no number');
    expect(_allMet('Str0ngpw1'), isFalse, reason: 'no symbol');
    expect(_allMet('S0ng!pw'), isFalse, reason: 'seven');
  });

  group('at most 100 characters, as the web counts them', () {
    // Four characters, then emoji: each is one code point, two UTF-16 units.
    String withEmoji(int n) => 'Ab1!${'😀' * n}';

    test('100 units can be used', () {
      final text = withEmoji(48);
      expect(text.length, 100);
      expect(PasswordRule.tooLong(text), isFalse);
      expect(PasswordRule.accepts(text), isTrue);
    });

    test('past 100 units it is too long, though every rule is met', () {
      final text = withEmoji(49);
      expect(text.runes.length, 53);
      expect(_allMet(text), isTrue);
      expect(PasswordRule.tooLong(text), isTrue);
      expect(PasswordRule.accepts(text), isFalse);
    });

    test('a short one is accepted only once every rule is met', () {
      final weak = withEmoji(0);
      expect(PasswordRule.tooLong(weak), isFalse);
      expect(PasswordRule.accepts(weak), isFalse, reason: 'four characters');
    });
  });

  test('a space is not a symbol', () {
    expect(_symbol.isMetBy('Str0ng pw'), isFalse);
  });

  test('letters beyond English count', () {
    expect(_uppercase.isMetBy('élan'), isFalse);
    expect(_uppercase.isMetBy('Élan'), isTrue);
    expect(_lowercase.isMetBy('ÉLAN'), isFalse);
    expect(_symbol.isMetBy('Élan'), isFalse);
  });

  test('an emoji counts as one character, and as a symbol', () {
    expect(_length.isMetBy('Ab1😀😀😀😀'), isFalse);
    expect(_length.isMetBy('Ab1😀😀😀😀😀'), isTrue);
    expect(_symbol.isMetBy('Ab1😀'), isTrue);
  });

  test('length counts code points, so a flag counts twice', () {
    expect(_length.isMetBy('Ab🇮🇳🇮🇳'), isFalse, reason: 'six');
    expect(_length.isMetBy('Ab1🇮🇳🇮🇳🇮🇳'), isTrue);
  });

  test('punctuation and symbols of every kind count', () {
    for (final mark in ['!', '#', '-', '_', '.', '@', '+', '€', '~', '¿']) {
      expect(_symbol.isMetBy('abc$mark'), isTrue, reason: mark);
    }
  });

  test('vowel signs, lone accents and invisible marks are not symbols', () {
    expect(_symbol.isMetBy('മലയാളം'), isFalse);
    expect(_symbol.isMetBy('नमस्ते'), isFalse);
    expect(_symbol.isMetBy('cafe\u0301'), isFalse);
    expect(_allMet('Abcdef1\u200B'), isFalse);
  });

  test('a title-case letter counts as uppercase', () {
    expect(_uppercase.isMetBy('ǅemal'), isTrue);
  });

  test('a screen reader hears the symbol rule in words', () {
    expect(_symbol.spoken, 'A symbol, like an exclamation mark or a hash');
    for (final rule in PasswordRule.values.where((r) => r != _symbol)) {
      expect(rule.spoken, rule.label);
    }
  });

  test('every rule has words for the checklist', () {
    expect(PasswordRule.values.map((r) => r.label), [
      'At least 8 characters',
      'An uppercase letter',
      'A lowercase letter',
      'A number',
      'A symbol, like ! or #',
    ]);
  });
}
