import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/push_admin/data/datasources/push_admin_remote_datasource.dart';
import 'package:mulearn_app/features/push_admin/data/repositories/push_admin_repository_impl.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';
import 'package:mulearn_app/features/push_admin/domain/repositories/push_admin_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'push_admin_providers.g.dart';

@Riverpod(keepAlive: true)
PushAdminRepository pushAdminRepository(Ref ref) =>
    PushAdminRepositoryImpl(PushAdminRemoteDataSource(ref.watch(dioProvider)));

/// How many push settings saves are on their way. The settings switches
/// wait while any is, on a screen left and opened again meanwhile too.
@Riverpod(keepAlive: true)
class PushSettingsSaves extends _$PushSettingsSaves {
  @override
  int build() => 0;

  void started() => state++;

  void finished() => state--;
}

/// The push engine's settings. Loads on open and on pull-to-refresh; a save
/// shows the settings the backend returns. Nothing polls.
@Riverpod(retry: noRetry)
class PushSettingsController extends _$PushSettingsController {
  /// Bumped by every refresh and save: a reply to an older refresh must not
  /// undo a newer save.
  int _seq = 0;

  /// The last save asked for. Each waits for the one before it, so it is
  /// sent on top of that one and the replies land in order.
  Future<void>? _lastSave;

  @override
  Future<PushAdminConfig> build() =>
      ref.watch(pushAdminRepositoryProvider).getConfig();

  /// Refetches. On failure the loaded settings stay and the error is
  /// rethrown (pull-to-refresh shows it as a toast).
  Future<void> refresh() async {
    final seq = ++_seq;
    final config = await ref.read(pushAdminRepositoryProvider).getConfig();
    if (!ref.mounted || seq != _seq) return;
    state = AsyncData(config);
  }

  /// Saves [patch] (`{'global': {...}}`, `{'rules': {...}}` or
  /// `{'types': {...}}`) and shows the result. Rethrows the backend's error;
  /// the shown settings then stay as they were.
  Future<void> save(Map<String, Object?> patch) async {
    final link = ref.keepAlive();
    final saves = ref.read(pushSettingsSavesProvider.notifier)..started();
    final run = _send(patch, after: _lastSave);
    _lastSave = run;
    try {
      await run;
    } finally {
      if (identical(_lastSave, run)) _lastSave = null;
      saves.finished();
      link.close();
    }
  }

  Future<void> _send(Map<String, Object?> patch, {Future<void>? after}) async {
    // Taken before waiting: these settings may reload, and be closed,
    // before the save ahead is done, and this one still goes out.
    final repository = ref.read(pushAdminRepositoryProvider);
    if (after != null) {
      try {
        await after;
      } on Object {
        // Its own caller says why it failed; this one is sent anyway.
      }
    }
    final config = await repository.updateConfig(patch);
    if (!ref.mounted) return;
    _seq++;
    state = AsyncData(config);
  }
}
