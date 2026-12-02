import 'package:mulearn_app/core/models/reference_option.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';

typedef PushAudiencePage = ({
  List<ReferenceOption> items,
  bool hasNext,
  String? nextCursor,
});

/// Contract for `/api/v1/push/admin/*` operations and audience pickers.
abstract interface class PushAdminRepository {
  Future<List<PushCampaign>> listCampaigns();

  Future<PushCampaign> createCampaign(PushCampaignInput input);

  Future<void> sendCampaign(String id);

  Future<void> cancelCampaign(String id);

  Future<PushTestResult> sendTestPush(PushTestInput input);

  Future<PushAdminConfig> getConfig();

  Future<PushAdminConfig> updateConfig(Map<String, Object?> patch);

  Future<PushStats> getStats({int days = 14});

  Future<PushAudiencePage> listAudienceOptions(
    PushAudienceType type, {
    String search = '',
    int pageIndex = 1,
    int perPage = 25,
    String? after,
  });
}
