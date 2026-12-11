/// The push engine's settings endpoint (`api/push/urls.py`), absolute from
/// the host.
abstract final class PushAdminPaths {
  const PushAdminPaths._();

  /// `GET` (Push Notifications capability) and `PATCH {global?, rules?,
  /// types?}` (verified Admin) -> `{configured, global, rules, types}`.
  static const String config = '/api/v1/push/admin/config/';
}
