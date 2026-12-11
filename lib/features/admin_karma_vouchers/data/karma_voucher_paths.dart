/// The dashboard's karma-voucher endpoints
/// (`api/dashboard/karma_voucher/urls.py`). One view, `VoucherLogAPI`,
/// answers all four, each method gated on the Admins, Fellow or Associate
/// role (`role_required`).
abstract final class KarmaVoucherPaths {
  const KarmaVoucherPaths._();

  /// `GET ?pageIndex=&perPage=&search=&sortBy=`: `{data, pagination}` of
  /// `VoucherLogSerializer` rows.
  static const String list = '/api/v1/dashboard/karma-voucher/';

  /// `POST {user, task, karma, month, week}` (`VoucherLogCreateSerializer`;
  /// `user` is a muid or an email, `task` a hashtag): the new voucher.
  static const String create = '/api/v1/dashboard/karma-voucher/create/';

  /// `PATCH` any of `{new_user, hashtag, new_karma, new_month, new_week}`
  /// (`VoucherLogUpdateSerializer`) on an unclaimed voucher: the saved
  /// voucher.
  static String update(String id) =>
      '/api/v1/dashboard/karma-voucher/update/${Uri.encodeComponent(id)}/';

  /// `DELETE` an unclaimed voucher.
  static String delete(String id) =>
      '/api/v1/dashboard/karma-voucher/delete/${Uri.encodeComponent(id)}/';
}
