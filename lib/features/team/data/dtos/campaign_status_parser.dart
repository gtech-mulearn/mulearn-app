import 'package:mulearn_app/features/team/domain/entities/push_campaign.dart';

/// A campaign status from the backend. An unknown or missing one reads as
/// [CampaignStatus.unknown], which never offers Send or Cancel and doesn't
/// claim the send failed.
CampaignStatus parseCampaignStatus(String? value) =>
    CampaignStatus.values.firstWhere(
      (s) => s.name == value && s != CampaignStatus.unknown,
      orElse: () => CampaignStatus.unknown,
    );
