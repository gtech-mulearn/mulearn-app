/// Outreach endpoints that `TeamPaths` (in core) doesn't list, absolute from
/// the host.
abstract final class OutreachPaths {
  const OutreachPaths._();

  /// `GET ?days=` (1–90, default 14) -> `{days, devices: {devices, users},
  /// rows: [{source, kind, status, n, opened}], variants}`: what the push
  /// log counted (`AdminStatsAPI`, Push Notifications capability).
  static const String pushStats = '/api/v1/push/admin/stats/';
}
