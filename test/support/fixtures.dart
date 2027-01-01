import 'dart:convert';
import 'dart:io';

/// Loads `test/fixtures/<name>.json` and returns its `body`: the full
/// backend response envelope `{hasError, statusCode, message, response}`.
///
/// Fixtures under `dev/` were recorded from https://dev.mulearn.org by
/// `tool/record_fixtures.dart` (personal data scrubbed). Fixtures under
/// `serializer/` come from the backend's code, for endpoints that have no
/// data on dev yet: written by hand from a serializer, or what the real view
/// answered on an in-memory database. Each names its source in `_meta`.
Map<String, dynamic> loadFixture(String name) =>
    _read(name)['body'] as Map<String, dynamic>;

Map<String, dynamic> _read(String name) {
  final file = File('test/fixtures/$name.json');
  if (!file.existsSync()) {
    throw StateError('Missing fixture: ${file.path}');
  }
  return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
}

/// What the backend was sent when it gave the answer [loadFixture] returns.
Object? loadFixtureSent(String name) =>
    (_read(name)['_meta'] as Map<String, dynamic>)['sent'];

/// The `response` payload of [loadFixture], for tests that feed a
/// datasource's already-unwrapped value.
Object? loadFixtureResponse(String name) => loadFixture(name)['response'];

/// A copy of a `user-profile` [body] whose `role_verification` rows say
/// [verified] (role title to verified), adding a row for a role it lacks.
///
/// `dev/user_profile_mentor` records a dev account whose Mentor link was
/// never verified, though its application is APPROVED: approval verifies
/// the link (backend `MentorUpdateSerializer`), so a test of an ordinary
/// approved mentor marks it verified here.
Map<String, dynamic> withRolesVerified(
  Map<String, dynamic> body,
  Map<String, bool> verified,
) {
  final copy = jsonDecode(jsonEncode(body)) as Map<String, dynamic>;
  final response = copy['response'] as Map<String, dynamic>;
  final rows = [
    for (final row in response['role_verification'] as List? ?? const [])
      row as Map<String, dynamic>,
  ];
  for (final MapEntry(key: role, value: isVerified) in verified.entries) {
    final row = rows.where((r) => r['role'] == role).firstOrNull;
    if (row != null) {
      row['is_verified'] = isVerified;
    } else {
      rows.add({'role': role, 'is_verified': isVerified});
    }
  }
  response['role_verification'] = rows;
  return copy;
}
