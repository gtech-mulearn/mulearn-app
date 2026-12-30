import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/utils/web_link.dart';

void main() {
  test('a web link is http(s) with a host', () {
    for (final link in [
      'https://github.com/mulearn/app/pull/1',
      'http://example.org',
      'HTTPS://Example.org/a?b=c#d',
      '  https://example.org/with-spaces-around \n',
    ]) {
      expect(tryParseWebLink(link), isNotNull, reason: link);
    }
    for (final other in [
      null,
      '',
      'github.com/mulearn/app',
      'https://',
      'https:///path-only',
      'ftp://example.org',
      'javascript:alert(1)',
      'intent://scan/#Intent;end',
      'file:///etc/hosts',
      'tel:+911234567890',
      'https://[bad',
      'https://example.org and more',
      'https://example.org\nhttps://example.com',
    ]) {
      expect(tryParseWebLink(other), isNull, reason: '$other');
    }
  });

  test('is read without the spaces around it', () {
    expect(tryParseWebLink(' https://a.org/b '), Uri.parse('https://a.org/b'));
  });
}
