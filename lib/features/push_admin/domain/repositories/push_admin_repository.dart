import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';

/// The push engine's settings (`/api/v1/push/admin/config/`). Campaigns, the
/// test push and delivery stats are Outreach's. Failures throw
/// `ApiException`.
abstract interface class PushAdminRepository {
  Future<PushAdminConfig> getConfig();

  /// Saves [patch] and returns the settings as saved.
  Future<PushAdminConfig> updateConfig(Map<String, Object?> patch);
}
