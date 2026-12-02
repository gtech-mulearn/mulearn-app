import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';

/// Contract for `/api/v1/push/admin/*` operations.
abstract interface class PushAdminRepository {
  Future<List<PushCampaign>> listCampaigns();

  Future<PushCampaign> createCampaign(PushCampaignInput input);

  Future<void> sendCampaign(String id);

  Future<void> cancelCampaign(String id);

  Future<PushTestResult> sendTestPush(PushTestInput input);

  Future<PushAdminConfig> getConfig();

  Future<PushAdminConfig> updateConfig(Map<String, Object?> patch);

  Future<PushStats> getStats({int days = 14});
}
