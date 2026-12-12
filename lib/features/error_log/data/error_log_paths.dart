/// `api/dashboard/error_log/urls.py`: every view is `role_required([Admins,
/// Fellow, Tech Team])`. The app only reads: the log's download, raw view,
/// clear and mark-as-patched endpoints are left alone on purpose.
abstract final class ErrorLogPaths {
  const ErrorLogPaths._();

  static const String _base = '/api/v1/dashboard/error-log';

  /// `GET`: every entry of `error.log`, parsed and grouped by error id. Not
  /// paged: the whole file comes at once (mulearnbackend#3516).
  static const String list = '$_base/';

  /// `GET`: `{heatmap, incident_info, affected_users}` for the whole file.
  static const String graph = '$_base/graph/';
}
