import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_changes.dart';

/// Something a page loads and shows.
typedef Shown = ProviderListenable<AsyncValue<Object?>>;

/// For a page of the workspace that shows what the intern can change.
///
/// Once something was sent, it shows what that can have changed only when it
/// has loaded again: after a form that it opened, and also when it opens
/// later itself. Whatever the form said about it: the backend can have saved
/// it before its answer got lost.
mixin HidesChanged<W extends ConsumerStatefulWidget> on HidesOutdated<W> {
  /// What the page shows now of what the intern can change.
  List<Shown> get changing;

  @override
  void initState() {
    super.initState();
    hideChanged();
  }

  /// Hides what hasn't loaded since something was sent. A page calls this
  /// when it goes on to show something else.
  void hideChanged() => changing
      .where(ref.read(internChangesProvider.notifier).canBeOutdated)
      .forEach(hideOutdated);

  /// Also remembers what has loaded: a refresh that fails later says nothing
  /// about a change.
  @override
  AsyncValue<T> watchUpToDate<T>(ProviderListenable<AsyncValue<T>> provider) {
    final now = super.watchUpToDate(provider);
    if (!now.isLoading && !now.hasError) {
      ref.read(internChangesProvider.notifier).markLoaded(provider);
    }
    return now;
  }

  /// Opens the form at [path], and returns what it closed with. One that was
  /// left without sending anything changes nothing.
  Future<T?> openForm<T>(String path) async {
    final before = ref.read(internChangesProvider);
    final result = await context.push<T>(path);
    if (mounted && ref.read(internChangesProvider) != before) {
      changing.forEach(hideOutdated);
    }
    return result;
  }
}
