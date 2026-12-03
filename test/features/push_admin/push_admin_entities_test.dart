import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/push_admin/data/dtos/push_admin_dtos.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';

void main() {
  test('an unknown campaign is never sendable nor sent to "everyone"', () {
    // PR #222 review: unknown values parsed as draft and all, so the
    // console offered Send now and Cancel and showed "Everyone".
    final campaign = const PushCampaignDto(
      id: 'c1',
      title: 't',
      body: 'b',
      audience: PushAudienceDto(type: 'segments'),
      status: 'archived',
      respectQuietHours: true,
      createdAt: '2026-12-03T10:00:00Z',
    ).toDomain();

    expect(campaign.status, PushCampaignStatus.failed);
    expect(campaign.audience.type, PushAudienceType.custom);
  });

  test('grouped stats are ordered by total volume, not sent alone', () {
    const stats = PushStats(
      days: 7,
      devices: 1,
      users: 1,
      rows: [
        PushStatsRow(
          source: 'event',
          kind: 'reminder',
          status: 'sent',
          count: 1,
          opened: 0,
        ),
        PushStatsRow(
          source: 'campaign',
          kind: 'manual',
          status: 'failed',
          count: 100,
          opened: 0,
        ),
      ],
    );

    expect(
      [for (final l in stats.groupedLines()) l.source],
      ['campaign', 'event'],
    );
  });
}
