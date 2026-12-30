/// An http(s) link with a host: the only kind the app opens out of text that
/// someone typed. An app handoff, a file or a phone number is none.
bool isWebLink(Uri uri) =>
    (uri.isScheme('https') || uri.isScheme('http')) && uri.host.isNotEmpty;

/// [text] as a web link, or null when it is something else: words around a
/// link, for one, or two links.
Uri? tryParseWebLink(String? text) {
  final link = text?.trim() ?? '';
  if (link.contains(RegExp(r'\s'))) return null;
  final uri = Uri.tryParse(link);
  return uri != null && isWebLink(uri) ? uri : null;
}

/// The address a browser goes to for [text], when all of it is meant to be
/// one link: a space in it is part of the address. Null when it is no web
/// link.
Uri? tryParseWholeWebLink(String? text) =>
    tryParseWebLink(text?.trim().replaceAll(RegExp(r'\s'), '%20'));
