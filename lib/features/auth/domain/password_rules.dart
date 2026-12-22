/// What a new account's password needs (issue #194): eight characters with
/// an uppercase letter, a lowercase letter, a number and a symbol.
///
/// The app's own rule: the backend stores any password it is given, and the
/// dashboard asks only for eight characters (checked 2026-12-22). Letters,
/// numbers and symbols are Unicode-aware, so an `É` counts as uppercase.
enum PasswordRule {
  length('At least 8 characters'),
  uppercase('An uppercase letter'),
  lowercase('A lowercase letter'),
  number('A number'),
  symbol(
    'A symbol, like ! or #',
    // TalkBack's default punctuation level skips the marks themselves.
    spoken: 'A symbol, like an exclamation mark or a hash',
  );

  const PasswordRule(this.label, {String? spoken}) : spoken = spoken ?? label;

  /// The rule as the checklist shows it.
  final String label;

  /// The rule as a screen reader says it.
  final String spoken;

  /// Upper or title case (`ǅ`).
  static final _uppercase = RegExp(r'[\p{Lu}\p{Lt}]', unicode: true);
  static final _lowercase = RegExp(r'\p{Ll}', unicode: true);
  static final _number = RegExp(r'\p{Nd}', unicode: true);

  /// Punctuation or a symbol: not a vowel sign or an accent typed on its
  /// own (marks), nor an invisible format character.
  static final _symbol = RegExp(r'[\p{P}\p{S}]', unicode: true);

  /// Whether [password] meets this rule. Length counts code points: an
  /// accented letter or most emoji count once, a flag (two) or a family
  /// emoji (several) more.
  bool isMetBy(String password) => switch (this) {
    length => password.runes.length >= 8,
    uppercase => _uppercase.hasMatch(password),
    lowercase => _lowercase.hasMatch(password),
    number => _number.hasMatch(password),
    symbol => _symbol.hasMatch(password),
  };

  /// Whether [password] meets every rule.
  static bool allMetBy(String password) =>
      values.every((rule) => rule.isMetBy(password));
}
