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

  test('a whole link is one, also with spaces in it, as in a browser', () {
    for (final (text, opens) in [
      (' https://a.org/Final Report v2.pdf ', 'Final%20Report%20v2.pdf'),
      ('https://a.org/b https://c.org/d', 'b%20https://c.org/d'),
      ('https://a.org/work.', 'work.'),
      ('https://a.org/b\nc', 'b%20c'),
    ]) {
      expect('${tryParseWholeWebLink(text)}', 'https://a.org/$opens');
    }
    for (final other in [
      null,
      '',
      'a.org/b',
      'see https://a.org',
      'ftp://a.org',
    ]) {
      expect(tryParseWholeWebLink(other), isNull, reason: '$other');
    }
  });

  test('is read without the spaces around it', () {
    expect(tryParseWebLink(' https://a.org/b '), Uri.parse('https://a.org/b'));
  });
}
