import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link_draft.dart';

void main() {
  ShortLinkDraft draft({
    String title = 'IG launch form',
    String code = 'ig-launch',
    String longUrl = 'https://forms.gle/abc123',
  }) => ShortLinkDraft(title: title, code: code, longUrl: longUrl);

  test('a complete draft has nothing to fix', () {
    expect(draft().problems(), isEmpty);
    expect(draft(code: 'hack/brochure_2026').problems(), isEmpty);
  });

  test('each empty field says what to add', () {
    expect(draft(title: ' ', code: '', longUrl: '').problems(), {
      ShortLinkField.title: 'Add a title.',
      ShortLinkField.code: 'Add a short code.',
      ShortLinkField.longUrl: 'Add the link it opens.',
    });
  });

  test('a code keeps to letters, numbers, -, _ and /', () {
    for (final code in ['ig launch', 'ig.launch', 'ig?x=1', 'café']) {
      expect(
        draft(code: code).problems()[ShortLinkField.code],
        'Use only letters, numbers, -, _ and /.',
        reason: code,
      );
    }
    // An existing code kept as it is isn't questioned.
    expect(
      draft(code: 'old.code').problems(checkCodeCharacters: false),
      isEmpty,
    );
  });

  test('the long link must be a full web address', () {
    for (final url in ['forms.gle/abc', 'ftp://example.org/x', 'https://']) {
      expect(
        draft(longUrl: url).problems()[ShortLinkField.longUrl],
        'Enter a full link, starting with https://.',
        reason: url,
      );
    }
  });

  test('lengths follow the backend model', () {
    final problems = draft(
      title: 'x' * 101,
      code: 'c' * 101,
      longUrl: 'https://example.org/${'p' * 500}',
    ).problems();
    expect(problems.keys, {
      ShortLinkField.title,
      ShortLinkField.code,
      ShortLinkField.longUrl,
    });
  });

  test('editing never checks the title', () {
    expect(draft(title: '').problems(checkTitle: false), isEmpty);
  });

  test('the short link is on mulearn.org/r/', () {
    expect(shortLinkUrl('ig-launch'), 'https://mulearn.org/r/ig-launch');
    expect(shortLinkLabel('hack/brochure'), 'mulearn.org/r/hack/brochure');
  });
}
