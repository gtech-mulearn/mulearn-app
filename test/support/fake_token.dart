import 'dart:convert';

/// An unsigned access token with [claims], like the authserver's: the app only
/// reads them.
String fakeAccessToken(Map<String, Object> claims) {
  String part(Map<String, Object> json) =>
      base64Url.encode(utf8.encode(jsonEncode(json))).replaceAll('=', '');
  return '${part({'alg': 'HS256'})}.${part(claims)}.sig';
}
