import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mulearn_app/core/models/reference_option.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';
import 'package:mulearn_app/features/push_admin/domain/repositories/push_admin_repository.dart';
import 'package:mulearn_app/features/push_admin/presentation/providers/push_admin_providers.dart';

class _MockPushAdminRepository extends Mock implements PushAdminRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      const PushCampaignInput(
        title: 't',
        body: 'b',
        audience: PushAudience(type: PushAudienceType.all),
        respectQuietHours: true,
      ),
    );
    registerFallbackValue(const PushTestInput(title: 't', body: 'b'));
  });

  PushCampaign sampleCampaign({
    String id = 'c1',
    PushCampaignStatus status = PushCampaignStatus.draft,
  }) => PushCampaign(
    id: id,
    title: 'Hello',
    body: 'World',
    audience: const PushAudience(type: PushAudienceType.all),
    status: status,
    respectQuietHours: true,
    targetCount: 12,
    sentCount: 0,
    skippedCount: 0,
    failedCount: 0,
    createdAt: DateTime.utc(2026, 12, 2),
  );

  group('PushAdminActions', () {
    late _MockPushAdminRepository repo;
    late ProviderContainer container;

    setUp(() {
      repo = _MockPushAdminRepository();
      container = ProviderContainer(
        retry: (_, __) => null,
        overrides: [pushAdminRepositoryProvider.overrideWithValue(repo)],
      );
    });

    tearDown(() => container.dispose());

    test(
      'createCampaign delegates to repository and returns campaign',
      () async {
        final expected = sampleCampaign();
        when(
          () => repo.createCampaign(any()),
        ).thenAnswer((_) async => expected);
        when(() => repo.listCampaigns()).thenAnswer((_) async => [expected]);

        final result = await container
            .read(pushAdminActionsProvider.notifier)
            .createCampaign(
              const PushCampaignInput(
                title: 'Hello',
                body: 'World',
                audience: PushAudience(type: PushAudienceType.all),
                respectQuietHours: true,
              ),
            );

        expect(result, expected);
        verify(() => repo.createCampaign(any())).called(1);
      },
    );

    test('sendTestPush returns result from repository', () async {
      const expected = PushTestResult(sent: 1);
      when(() => repo.sendTestPush(any())).thenAnswer((_) async => expected);

      final result = await container
          .read(pushAdminActionsProvider.notifier)
          .sendTestPush(const PushTestInput(title: 'T', body: 'B'));

      expect(result, expected);
      expect(container.read(pushAdminActionsProvider).hasError, isFalse);
    });

    test('sendCampaign and cancelCampaign return true on success', () async {
      when(() => repo.sendCampaign('c1')).thenAnswer((_) async {});
      when(() => repo.cancelCampaign('c1')).thenAnswer((_) async {});

      expect(
        await container
            .read(pushAdminActionsProvider.notifier)
            .sendCampaign('c1'),
        isTrue,
      );
      expect(
        await container
            .read(pushAdminActionsProvider.notifier)
            .cancelCampaign('c1'),
        isTrue,
      );
    });

    test('updateConfig returns false and surfaces error on failure', () async {
      when(() => repo.updateConfig(any())).thenThrow(Exception('boom'));

      final ok = await container
          .read(pushAdminActionsProvider.notifier)
          .updateConfig({
            'global': {'kill_switch': true},
          });

      expect(ok, isFalse);
      expect(container.read(pushAdminActionsProvider).hasError, isTrue);
    });

    test('pushAudienceOptions returns options per audience type', () async {
      when(
        () => repo.listAudienceOptions(PushAudienceType.roles, search: 'stu'),
      ).thenAnswer(
        (_) async => (
          items: [const ReferenceOption(id: 'Student', title: 'Student')],
          hasNext: true,
          nextCursor: null,
        ),
      );

      final empty = await container.read(
        pushAudienceOptionsProvider(PushAudienceType.all).future,
      );
      expect(empty.items, isEmpty);
      expect(empty.hasNext, isFalse);

      final page = await container.read(
        pushAudienceOptionsProvider(
          PushAudienceType.roles,
          search: 'stu',
        ).future,
      );
      expect(page.items, [
        const ReferenceOption(id: 'Student', title: 'Student'),
      ]);
      expect(page.hasNext, isTrue);
    });
  });

  test('PushStats.groupedLines aggregates sent, opened, skipped, failed', () {
    const stats = PushStats(
      days: 14,
      devices: 10,
      users: 8,
      rows: [
        PushStatsRow(
          source: 'campaign',
          kind: 'CAMP',
          status: 'sent',
          count: 5,
          opened: 2,
        ),
        PushStatsRow(
          source: 'campaign',
          kind: 'CAMP',
          status: 'skipped_quiet',
          count: 3,
          opened: 0,
        ),
        PushStatsRow(
          source: 'campaign',
          kind: 'CAMP',
          status: 'failed',
          count: 1,
          opened: 0,
        ),
      ],
    );

    final lines = stats.groupedLines();
    expect(lines, hasLength(1));
    expect(lines.first.sent, 5);
    expect(lines.first.opened, 2);
    expect(lines.first.failed, 1);
    expect(lines.first.skipped, {'skipped_quiet': 3});
  });
}
