/// Dynamic management capability names matching backend `ManagementType`.
///
/// Surfaced on `/api/v1/dashboard/user/info/` under `dynamic_type` for both
/// per-user grants (`DynamicUser`) and role grants (`DynamicRole`).
abstract final class ManagementCapabilities {
  const ManagementCapabilities._();

  static const String pushNotifications = 'Push Notifications';
  static const String achievementManagement = 'Achievement Management';
}
