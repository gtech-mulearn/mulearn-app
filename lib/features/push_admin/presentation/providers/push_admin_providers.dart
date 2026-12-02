import 'package:mulearn_app/core/models/reference_option.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/push_admin/data/datasources/push_admin_remote_datasource.dart';
import 'package:mulearn_app/features/push_admin/data/repositories/push_admin_repository_impl.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';
import 'package:mulearn_app/features/push_admin/domain/repositories/push_admin_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'push_admin_providers.g.dart';

@Riverpod(keepAlive: true)
PushAdminRepository pushAdminRepository(Ref ref) =>
    PushAdminRepositoryImpl(PushAdminRemoteDataSource(ref.watch(dioProvider)));

@Riverpod(retry: noRetry)
Future<List<PushCampaign>> pushCampaigns(Ref ref) =>
    ref.watch(pushAdminRepositoryProvider).listCampaigns();

@Riverpod(retry: noRetry)
Future<PushAdminConfig> pushAdminConfig(Ref ref) =>
    ref.watch(pushAdminRepositoryProvider).getConfig();

@Riverpod(retry: noRetry)
Future<PushStats> pushAdminStats(Ref ref, int days) =>
    ref.watch(pushAdminRepositoryProvider).getStats(days: days);

@Riverpod(retry: noRetry)
Future<PushAudiencePage> pushAudienceOptions(
  Ref ref,
  PushAudienceType type, {
  String search = '',
  int pageIndex = 1,
  String? after,
}) async {
  if (type == PushAudienceType.all) {
    return (items: const <ReferenceOption>[], hasNext: false, nextCursor: null);
  }
  if (search.trim().isNotEmpty || pageIndex > 1) {
    ref.keepRecent();
  }
  return ref
      .watch(pushAdminRepositoryProvider)
      .listAudienceOptions(
        type,
        search: search.trim(),
        pageIndex: pageIndex,
        after: after,
      );
}

/// Admin push mutations: compose, test send, send/cancel campaign, settings.
@riverpod
class PushAdminActions extends _$PushAdminActions {
  @override
  FutureOr<void> build() {}

  Future<PushCampaign?> createCampaign(PushCampaignInput input) async {
    PushCampaign? created;
    await _mutate(() async {
      created = await ref
          .read(pushAdminRepositoryProvider)
          .createCampaign(input);
      ref.invalidate(pushCampaignsProvider);
    });
    return created;
  }

  Future<bool> sendCampaign(String id) => _mutate(() async {
    await ref.read(pushAdminRepositoryProvider).sendCampaign(id);
    ref
      ..invalidate(pushCampaignsProvider)
      ..invalidate(pushAdminStatsProvider);
  });

  Future<bool> cancelCampaign(String id) => _mutate(() async {
    await ref.read(pushAdminRepositoryProvider).cancelCampaign(id);
    ref.invalidate(pushCampaignsProvider);
  });

  Future<PushTestResult?> sendTestPush(PushTestInput input) async {
    PushTestResult? result;
    await _mutate(() async {
      result = await ref.read(pushAdminRepositoryProvider).sendTestPush(input);
      ref.invalidate(pushAdminStatsProvider);
    });
    return result;
  }

  Future<bool> updateConfig(Map<String, Object?> patch) => _mutate(() async {
    await ref.read(pushAdminRepositoryProvider).updateConfig(patch);
    ref.invalidate(pushAdminConfigProvider);
  });

  Future<bool> _mutate(Future<void> Function() action) async {
    final link = ref.keepAlive();
    try {
      state = const AsyncLoading();
      final next = await AsyncValue.guard(action);
      if (ref.mounted) {
        state = next;
      }
      return !next.hasError;
    } finally {
      link.close();
    }
  }
}
