import 'package:freezed_annotation/freezed_annotation.dart';

part 'short_link_draft.freezed.dart';

/// A field of the short link form.
enum ShortLinkField { title, code, longUrl }

/// What the short link form sends: `create/` takes all three, `edit/<id>/`
/// only the code and the long link (it ignores `title`, mulearnbackend#3517).
@freezed
abstract class ShortLinkDraft with _$ShortLinkDraft {
  const factory ShortLinkDraft({
    required String title,
    required String code,
    required String longUrl,
  }) = _ShortLinkDraft;

  const ShortLinkDraft._();

  /// `UrlShortener.title` is 100 characters at most. The serializer
  /// redeclares the field without a limit, so the app keeps to it.
  static const titleMax = 100;

  /// `UrlShortener.short_url`: unique, 100 characters at most.
  static const codeMax = 100;

  /// `UrlShortener.long_url`: 500 characters at most (also not checked by
  /// the serializer).
  static const longUrlMax = 500;

  /// Letters, numbers, `/` and `_`, as the backend's message says
  /// (`validate_short_url`), and `-`, which its check lets through. Nothing
  /// that needs escaping in a link.
  static final _codePattern = RegExp(r'^[A-Za-z0-9/_-]+$');

  /// What needs fixing before sending, by field: each message says how.
  ///
  /// [checkTitle] is off when editing (the title can't change).
  /// [checkCodeCharacters] is off when an existing code is kept as it is:
  /// the backend accepted it once and still does, so it isn't questioned.
  Map<ShortLinkField, String> problems({
    bool checkTitle = true,
    bool checkCodeCharacters = true,
  }) {
    final t = title.trim();
    final c = code.trim();
    final u = longUrl.trim();
    final uri = Uri.tryParse(u);
    return {
      if (checkTitle && t.isEmpty)
        ShortLinkField.title: 'Add a title.'
      else if (checkTitle && t.length > titleMax)
        ShortLinkField.title:
            'Keep the title to $titleMax characters or fewer.',
      if (c.isEmpty)
        ShortLinkField.code: 'Add a short code.'
      else if (c.length > codeMax)
        ShortLinkField.code:
            'Keep the short code to $codeMax characters or fewer.'
      else if (checkCodeCharacters && !_codePattern.hasMatch(c))
        ShortLinkField.code: 'Use only letters, numbers, -, _ and /.',
      if (u.isEmpty)
        ShortLinkField.longUrl: 'Add the link it opens.'
      else if (u.length > longUrlMax)
        ShortLinkField.longUrl:
            'Keep the link to $longUrlMax characters or fewer.'
      else if (uri == null ||
          !const {'http', 'https'}.contains(uri.scheme.toLowerCase()) ||
          uri.host.isEmpty)
        ShortLinkField.longUrl: 'Enter a full link, starting with https://.',
    };
  }
}
