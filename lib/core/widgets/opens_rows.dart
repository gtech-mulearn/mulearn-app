import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/network/missing_item.dart';
import 'package:mulearn_app/core/network/paged_rows.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';

/// For a page with a list ([PagedRowsNotifier]) whose rows open a page of
/// their own.
mixin OpensRows<W extends ConsumerStatefulWidget> on HidesOutdated<W> {
  /// Opens the page of [row] at [path], which loads [item] fresh. If that
  /// changed there or meanwhile, or is gone, its row says so afterwards. A
  /// page that deleted it closes with true.
  ///
  /// [list] is the one on screen and [rows] the notifier that has the row:
  /// its own, or that of a list it is made of. Both are asked for when they
  /// are needed: a search can still change them while the page opens.
  /// [reload] loads all lists again that the row can be in, and what else
  /// depends on it.
  Future<void> openRow<T>(
    T row, {
    required String path,
    required ProviderListenable<AsyncValue<T>> item,
    required ProviderListenable<AsyncValue<Object?>> Function() list,
    required PagedRowsNotifier<T> Function() rows,
    required void Function() reload,
  }) async {
    final before = ref.read(list());
    final page = ref.listenManual(item, (_, _) {});
    final deleted = await context.push<bool>(path) ?? false;
    if (!mounted) return;
    final now = page.read();
    page.close();
    if (deleted || now.isMissing) {
      rows().removeRow(row);
    } else if (now.isLoading || now.hasError) {
      // What it is now isn't known. After a change the list loads again, too:
      // the old rows would show it as it was before.
      final current = ref.read(list());
      if (current.isLoading || !identical(current, before)) {
        return hideIfReloaded(list(), since: before);
      }
      // Nothing was changed, but its page can have shown something newer.
      final seen = now.value;
      if (seen == null || seen == row) return;
      rows().replaceRow(seen);
    } else if (now.value case final newer? when newer != row) {
      rows().replaceRow(newer);
    } else {
      return;
    }
    // It may belong in other lists than before. After a change they load
    // again already. The one on screen can load for another reason, if it is
    // made of several.
    if (!rows().isReloading) reload();
  }
}
