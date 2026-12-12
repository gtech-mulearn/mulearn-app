import 'package:mulearn_app/features/short_links/domain/entities/short_link.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link_draft.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link_stats.dart';

/// `mulearn.org/r/…` links (`api/url_shortener`): Admins, Fellows and
/// Associates. Throws `ApiException`.
abstract interface class ShortLinksRepository {
  /// Short links matching [search] (title, code or long link), newest
  /// first, one page at a time.
  Future<ShortLinkPage> list({required int pageIndex, String search = ''});

  /// The link [id] and its clicks.
  Future<ShortLinkStats> stats(String id);

  /// Creates a short link.
  Future<void> create(ShortLinkDraft draft);

  /// Changes link [id]'s code and long link (the title can't change,
  /// mulearnbackend#3517).
  Future<void> update(String id, ShortLinkDraft draft);

  /// Deletes link [id] and its click history.
  Future<void> delete(String id);
}
