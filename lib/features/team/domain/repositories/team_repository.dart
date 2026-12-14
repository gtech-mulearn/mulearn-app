import 'package:mulearn_app/core/models/reference_option.dart';
import 'package:mulearn_app/features/team/domain/entities/activity_entry.dart';
import 'package:mulearn_app/features/team/domain/entities/announcement.dart';
import 'package:mulearn_app/features/team/domain/entities/announcement_filter.dart';
import 'package:mulearn_app/features/team/domain/entities/campaign_draft.dart';
import 'package:mulearn_app/features/team/domain/entities/push_campaign.dart';
import 'package:mulearn_app/features/team/domain/entities/push_stats.dart';
import 'package:mulearn_app/features/team/domain/entities/push_test_result.dart';

/// Everything Outreach reads and writes: announcements, push campaigns
/// (with the test push and delivery stats) and the sent history. Failures
/// throw `ApiException`.
abstract interface class TeamRepository {
  /// One page of announcements, narrowed by [filter].
  Future<AnnouncementPage> announcements(
    int page, {
    AnnouncementFilter filter = noAnnouncementFilter,
  });

  Future<void> sendToEveryone({
    required String title,
    required String description,
    String? redirectUrl,
    int? expiresInDays,
  });

  Future<Announcement> updateAnnouncement(
    String id, {
    String? title,
    String? description,
    String? url,
    DateTime? expiresAt,
  });

  Future<void> deleteAnnouncement(String id);

  Future<void> deleteAllAnnouncements();

  Future<List<PushCampaign>> campaigns();

  /// One campaign by id, null when there is none. Reaches campaigns older
  /// than the newest 100 that [campaigns] lists (Sent history opens them).
  Future<PushCampaign?> campaign(String id);

  /// Sends `scheduled_at` as a UTC ISO time with `Z`.
  Future<PushCampaign> createCampaign(CampaignDraft draft);

  Future<void> campaignAction(String id, CampaignAction action);

  /// Pushes [title], [body] and [route] to the caller's own phones only. A
  /// push that reaches none throws `ApiException` saying why.
  Future<PushTestResult> sendTestPush({
    required String title,
    required String body,
    String? route,
  });

  /// Pushes logged over the last [days].
  Future<PushStats> pushStats(int days);

  /// One page of the sent history, narrowed by [action], [actor] (a μID)
  /// and the UTC days [from] and [to] (`YYYY-MM-DD`, both included).
  Future<ActivityPage> activity(
    int pageIndex, {
    String? action,
    String? actor,
    String? from,
    String? to,
  });

  /// One page of what a campaign of [type] can go to, matching [query], as
  /// the dashboard lists them: `id` is what the audience sends (a role's
  /// title, a group's or college's id, a μID) and `title` how it reads (a
  /// college "Title (CODE)", a person "Full name (muid)"). Role titles are
  /// listed once each. [after] is the previous page's `nextCursor` (μIDs
  /// page by keyset). Not for [AudienceType.all] or [AudienceType.custom].
  Future<AudienceOptionsPage> audienceOptions(
    AudienceType type,
    String query, {
    int pageIndex = 1,
    String? after,
  });
}

typedef AudienceOptionsPage = ({
  List<ReferenceOption> items,
  bool hasNext,
  String? nextCursor,
});
