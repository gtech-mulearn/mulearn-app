/// `api/url_shortener/urls.py`: every view is `role_required([Admins,
/// Fellow, Associate])`.
abstract final class ShortLinkPaths {
  const ShortLinkPaths._();

  static const String _base = '/api/v1/url-shortener';

  /// `GET ?pageIndex=&perPage=&search=&sortBy=`: `{data, pagination}`;
  /// search covers title, short_url and long_url.
  static const String list = '$_base/list/';

  /// `POST {title, short_url, long_url}`.
  static const String create = '$_base/create/';

  /// `PUT {short_url, long_url}`; `title` is ignored (mulearnbackend#3517).
  static String edit(String id) => '$_base/edit/$id/';

  /// `DELETE`; the link's clicks go with it.
  static String delete(String id) => '$_base/delete/$id/';

  /// `GET`: the link, its click counts and every click's time.
  static String analytics(String id) => '$_base/get-analytics/$id/';
}
