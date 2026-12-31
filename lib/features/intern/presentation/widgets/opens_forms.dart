import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_changes.dart';

/// For a page of the workspace that opens a form.
mixin OpensForms<W extends ConsumerStatefulWidget> on HidesOutdated<W> {
  /// Opens the form at [path], and returns what it closed with.
  ///
  /// If something was sent there, this page shows what the form changes, the
  /// [changing] providers, only once they have loaded again. Whatever the
  /// form said about it: the backend can have saved it before its answer got
  /// lost. A form that was left without sending anything changes nothing.
  Future<T?> openForm<T>(
    String path, {
    required List<ProviderListenable<AsyncValue<Object?>>> changing,
  }) async {
    var isSent = false;
    final changes = ref.listenManual(
      internChangesProvider,
      (_, _) => isSent = true,
    );
    final result = await context.push<T>(path);
    if (!mounted) return result;
    changes.close();
    if (isSent) changing.forEach(hideOutdated);
    return result;
  }
}
