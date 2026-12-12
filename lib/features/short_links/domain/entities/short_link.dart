import 'package:freezed_annotation/freezed_annotation.dart';

part 'short_link.freezed.dart';

/// Where every short link opens: `https://mulearn.org/r/<code>`.
const shortLinkBase = 'https://mulearn.org/r/';

/// The short link for [code], as people open it.
String shortLinkUrl(String code) => '$shortLinkBase${Uri.encodeFull(code)}';

/// The short link without its scheme, for reading: "mulearn.org/r/ig-launch".
String shortLinkLabel(String code) => 'mulearn.org/r/$code';

/// A `mulearn.org/r/…` link (`UrlShortener`): its [title], its short [code]
/// and the [longUrl] it opens.
@freezed
abstract class ShortLink with _$ShortLink {
  const factory ShortLink({
    required String id,
    required String title,
    required String code,
    required String longUrl,
    String? createdBy,
    String? updatedBy,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ShortLink;

  const ShortLink._();

  /// [shortLinkUrl] for this link.
  String get url => shortLinkUrl(code);

  /// [shortLinkLabel] for this link.
  String get label => shortLinkLabel(code);
}

/// One page of short links, with the total the backend reports.
typedef ShortLinkPage = ({List<ShortLink> items, bool hasNext, int count});
