/// Features that exist in the app but stay off until the backend can
/// support them safely.
abstract final class FeatureFlags {
  const FeatureFlags._();

  /// Issuing a verifiable credential uses the QSeverse DID + VC endpoints
  /// (`/api/v1/integrations/qseverse/issue-vc/` +
  /// `/api/v1/dashboard/achievement/issue-vc/`), matching the web dashboard.
  static const bool vcIssuance = true;
}
