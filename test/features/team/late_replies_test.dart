import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/team/domain/entities/activity_entry.dart';
import 'package:mulearn_app/features/team/domain/entities/announcement.dart';
import 'package:mulearn_app/features/team/domain/entities/announcement_filter.dart';
import 'package:mulearn_app/features/team/domain/entities/campaign_draft.dart';
import 'package:mulearn_app/features/team/domain/entities/push_campaign.dart';
import 'package:mulearn_app/features/team/domain/repositories/team_repository.dart';
import 'package:mulearn_app/features/team/presentation/providers/activity_log_controller.dart';
import 'package:mulearn_app/features/team/presentation/providers/announcements_controller.dart';
import 'package:mulearn_app/features/team/presentation/providers/campaigns_controller.dart';
import 'package:mulearn_app/features/team/presentation/providers/team_repository_provider.dart';

/// PR #167 review: a reply that arrives late must never undo a newer
/// refresh, edit or delete, and deleting must not make a row get skipped.
/// Each reply here is released by hand to force the ordering.
void main() {
  final at = DateTime.utc(2026, 11, 18, 9);

  Announcement ann(int i, {String? title}) => Announcement(
    id: 'a$i',
    title: title ?? 'Announcement $i',
    description: 'd',
    targetType: 'all',
    source: AnnouncementSource.team,
    createdAt: at,
    expiresAt: at,
  );

  ActivityEntry entry(int i) => ActivityEntry(
    id: 'e$i',
    action: 'NOTIF_BROADCAST_CREATE',
    label: 'Created',
    actorName: 'A',
    actorMuid: 'a@mulearn',
    roles: const [],
    createdAt: at,
  );

  PushCampaign campaign(String id) => PushCampaign(
    id: id,
    title: id,
    body: 'b',
    audienceType: AudienceType.all,
    audienceIds: const [],
    status: CampaignStatus.draft,
    respectQuietHours: true,
    targetCount: 0,
    sentCount: 0,
    skippedCount: 0,
    failedCount: 0,
    createdAt: at,
  );

  late _HeldRepository repo;
  late ProviderContainer container;

  setUp(() {
    repo = _HeldRepository();
    container = ProviderContainer(
      overrides: [teamRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
  });

  AnnouncementPage annPage(List<int> ids, {bool more = true}) =>
      (items: [for (final i in ids) ann(i)], hasNext: more, total: 30);

  group('announcements', () {
    Future<AnnouncementsController> loaded() async {
      final first = repo.hold<AnnouncementPage>('announcements 1');
      final sub = container.listen(announcementsControllerProvider, (_, __) {});
      addTearDown(sub.close);
      first.complete(annPage([1, 2]));
      await container.read(announcementsControllerProvider.future);
      return container.read(announcementsControllerProvider.notifier);
    }

    List<String> ids() => [
      for (final a
          in container.read(announcementsControllerProvider).value!.page.items)
        a.id,
    ];

    test('a page that lands after a refresh is dropped', () async {
      final c = await loaded();
      final page2 = repo.hold<AnnouncementPage>('announcements 2');
      final more = c.loadMore();
      final again = repo.hold<AnnouncementPage>('announcements 1');
      final refresh = c.refresh();
      again.complete(annPage([9]));
      await refresh;
      page2.complete(annPage([3, 4]));
      await more;

      expect(ids(), ['a9']);
      expect(
        container
            .read(announcementsControllerProvider)
            .value!
            .page
            .isLoadingMore,
        isFalse,
      );
    });

    test('a page that lands after an edit keeps the edit', () async {
      final c = await loaded();
      final page2 = repo.hold<AnnouncementPage>('announcements 2');
      final more = c.loadMore();
      repo.saved = ann(1, title: 'Edited');
      await c.edit('a1', title: 'Edited');
      page2.complete(annPage([3]));
      await more;

      final items = container
          .read(announcementsControllerProvider)
          .value!
          .page
          .items;
      expect(items.map((a) => a.id), ['a1', 'a2', 'a3']);
      expect(items.first.title, 'Edited');
    });

    test('a deleted row never comes back with a late page', () async {
      final c = await loaded();
      final page2 = repo.hold<AnnouncementPage>('announcements 2');
      final more = c.loadMore();
      // The refill after the delete asks for the current page again.
      final refill = repo.hold<AnnouncementPage>('announcements 1');
      final delete = c.delete('a2');
      refill.complete(annPage([1, 3]));
      await delete;
      page2.complete(annPage([2, 4]));
      await more;

      expect(ids(), isNot(contains('a2')));
    });

    test('a refresh that lands after an edit keeps the edit', () async {
      final c = await loaded();
      final stale = repo.hold<AnnouncementPage>('announcements 1');
      final pull = c.refresh();
      repo.saved = ann(1, title: 'Edited');
      await c.edit('a1', title: 'Edited');
      stale.complete(annPage([1, 2]));
      await pull;

      final items = container
          .read(announcementsControllerProvider)
          .value!
          .page
          .items;
      expect(items.first.title, 'Edited');
    });

    test('a refresh that lands after a delete keeps the row gone', () async {
      final c = await loaded();
      final stale = repo.hold<AnnouncementPage>('announcements 1');
      final pull = c.refresh();
      final refill = repo.hold<AnnouncementPage>('announcements 1');
      final delete = c.delete('a2');
      refill.complete(annPage([1, 3]));
      await delete;
      stale.complete(annPage([1, 2]));
      await pull;

      expect(ids(), isNot(contains('a2')));
    });

    test(
      'Delete all empties the list even if the refresh after it fails',
      () async {
        final c = await loaded();
        final failed = repo.hold<AnnouncementPage>('announcements 1');
        final all = c.deleteAll();
        await Future<void>.delayed(Duration.zero);
        failed.completeError(StateError('offline'));
        await all;

        final state = container.read(announcementsControllerProvider).value!;
        expect(state.page.items, isEmpty);
        expect(state.total, 0);
      },
    );

    test('a failed refill is fetched again before the next page', () async {
      // PR #222 review: after a delete the next page starts one row later;
      // skipping the failed refill skipped the row that moved up.
      final c = await loaded();
      final refill = repo.hold<AnnouncementPage>('announcements 1');
      final delete = c.delete('a1');
      await pumpEventQueue();
      refill.completeError(StateError('offline'));
      await delete;
      final again = repo.hold<AnnouncementPage>('announcements 1');
      final more = c.loadMore();
      again.complete(annPage([2, 3]));
      await more;

      expect(ids(), ['a2', 'a3']);
    });

    test(
      'a refill retry fetches the page that failed, whatever loaded since',
      () async {
        // PR #223 review: a page that landed after the failed refill moved
        // the retry on to the next page, so the moved-up row never showed.
        final c = await loaded();
        final page2 = repo.hold<AnnouncementPage>('announcements 2');
        final more = c.loadMore();
        final refill = repo.hold<AnnouncementPage>('announcements 1');
        final delete = c.delete('a1');
        await pumpEventQueue();
        refill.completeError(StateError('offline'));
        await delete;
        page2.complete(annPage([4, 5]));
        await more;
        final again = repo.hold<AnnouncementPage>('announcements 1');
        final retry = c.loadMore();
        again.complete(annPage([2, 3]));
        await retry;

        expect(ids(), contains('a3'));
      },
    );

    test('a failed refill is retried even after the last page loads', () async {
      // PR #223 review: the last page marked the list complete, so the
      // failed refill was never retried.
      final c = await loaded();
      final page2 = repo.hold<AnnouncementPage>('announcements 2');
      final more = c.loadMore();
      final refill = repo.hold<AnnouncementPage>('announcements 1');
      final delete = c.delete('a1');
      await pumpEventQueue();
      refill.completeError(StateError('offline'));
      await delete;
      page2.complete(annPage([], more: false));
      await more;
      final again = repo.hold<AnnouncementPage>('announcements 1');
      final retry = c.loadMore();
      again.complete(annPage([2, 3], more: false));
      await retry;

      expect(ids(), contains('a3'));
    });

    test('a refill that fails after the last page landed is retried', () async {
      // PR #224 review: the last page closed the list first, and the failed
      // refill didn't reopen it.
      final c = await loaded();
      final page2 = repo.hold<AnnouncementPage>('announcements 2');
      final more = c.loadMore();
      final refill = repo.hold<AnnouncementPage>('announcements 1');
      final delete = c.delete('a1');
      await pumpEventQueue();
      page2.complete(annPage([], more: false));
      await more;
      refill.completeError(StateError('offline'));
      await delete;
      final again = repo.hold<AnnouncementPage>('announcements 1');
      final retry = c.loadMore();
      again.complete(annPage([2, 3], more: false));
      await retry;

      expect(ids(), contains('a3'));
    });

    test(
      'a page asked for during a refresh is dropped when it lands',
      () async {
        // PR #222 review: it counted from the old list, so the new list's
        // page 2 was skipped.
        final c = await loaded();
        final page2 = repo.hold<AnnouncementPage>('announcements 2');
        final first = c.loadMore();
        page2.complete(annPage([3, 4]));
        await first;
        final fresh = repo.hold<AnnouncementPage>('announcements 1');
        final refresh = c.refresh();
        final page3 = repo.hold<AnnouncementPage>('announcements 3');
        final more = c.loadMore();
        fresh.complete(annPage([9]));
        await refresh;
        page3.complete(annPage([5, 6]));
        await more;

        expect(ids(), ['a9']);
        expect(
          container
              .read(announcementsControllerProvider)
              .value!
              .page
              .isLoadingMore,
          isFalse,
        );
      },
    );

    test('deleting refills the page, so no row is skipped', () async {
      final c = await loaded();
      final refill = repo.hold<AnnouncementPage>('announcements 1');
      final delete = c.delete('a1');
      // After the delete the server's page 1 starts at a2 and now has a3.
      refill.complete(annPage([2, 3]));
      await delete;

      expect(ids(), ['a2', 'a3']);
    });

    // #228: after a refill that didn't land, the next load reloads the list
    // from page 1, and only a page 1 that replaces the rows clears that.
    group('reload from page 1 after a failed refill', () {
      AnnouncementsState shown() =>
          container.read(announcementsControllerProvider).value!;

      /// Deletes [id] and fails the refill of [page] that follows.
      Future<void> failRefill(
        AnnouncementsController c,
        String id, {
        int page = 1,
      }) async {
        final refill = repo.hold<AnnouncementPage>('announcements $page');
        final delete = c.delete(id);
        await pumpEventQueue();
        refill.completeError(StateError('offline'));
        await delete;
      }

      /// Runs one loadMore answered with [reply]; returns the page it asked
      /// for.
      Future<String> loadMoreAnswering(
        AnnouncementsController c,
        int page,
        AnnouncementPage reply,
      ) async {
        repo.hold<AnnouncementPage>('announcements $page').complete(reply);
        final asked = repo.calls.length;
        await c.loadMore();
        return repo.calls[asked];
      }

      test('a failed refill of page 2: the next load asks for page 1 and '
          'replaces the rows', () async {
        final c = await loaded();
        await loadMoreAnswering(c, 2, annPage([3, 4]));
        await failRefill(c, 'a3', page: 2);
        expect(ids(), ['a1', 'a2', 'a4']);

        final asked = await loadMoreAnswering(c, 1, annPage([1, 2]));

        expect(asked, 'announcements 1');
        expect(ids(), ['a1', 'a2'], reason: 'page 1 replaced every row');
        // The list now counts from page 1 again.
        expect(
          await loadMoreAnswering(c, 2, annPage([4, 5])),
          'announcements 2',
        );
        expect(ids(), ['a1', 'a2', 'a4', 'a5']);
      });

      test('a failed reload keeps it owed: the next load asks for page 1 '
          'again', () async {
        final c = await loaded();
        await failRefill(c, 'a1');

        final failed = repo.hold<AnnouncementPage>('announcements 1');
        final more = c.loadMore();
        failed.completeError(StateError('offline'));
        await more;
        expect(shown().page.loadMoreError, isA<StateError>());
        expect(shown().page.isLoadingMore, isFalse);
        expect(ids(), ['a2'], reason: 'the rows shown stay');

        expect(
          await loadMoreAnswering(c, 1, annPage([2, 3])),
          'announcements 1',
        );
        expect(ids(), ['a2', 'a3']);
        expect(shown().page.loadMoreError, isNull);
      });

      test("a later refill that succeeds doesn't clear it", () async {
        final c = await loaded();
        await failRefill(c, 'a1');
        final refill = repo.hold<AnnouncementPage>('announcements 1');
        final delete = c.delete('a2');
        refill.complete(annPage([3, 4]));
        await delete;
        expect(ids(), ['a3', 'a4']);

        expect(
          await loadMoreAnswering(c, 1, annPage([3, 4, 5])),
          'announcements 1',
        );
        expect(ids(), ['a3', 'a4', 'a5']);
      });

      test('a refresh that succeeds clears it: the next load asks for '
          'page 2', () async {
        final c = await loaded();
        await failRefill(c, 'a1');
        repo.hold<AnnouncementPage>('announcements 1').complete(annPage([2]));
        await c.refresh();

        expect(
          await loadMoreAnswering(c, 2, annPage([3, 4])),
          'announcements 2',
        );
        expect(ids(), ['a2', 'a3', 'a4']);
      });

      test('a delete made while the reload is on its way stays gone', () async {
        final c = await loaded();
        await failRefill(c, 'a1');
        expect(ids(), ['a2']);

        final reload = repo.hold<AnnouncementPage>('announcements 1');
        final more = c.loadMore();
        final refill = repo.hold<AnnouncementPage>('announcements 1');
        final delete = c.delete('a2');
        await pumpEventQueue();
        // Served before the delete: it still has a2, so it can't replace
        // the rows.
        reload.complete(annPage([2, 3]));
        await more;
        expect(ids(), isEmpty);
        expect(shown().page.isLoadingMore, isFalse);
        refill.complete(annPage([3, 4]));
        await delete;

        expect(ids(), ['a3', 'a4']);
        // Still owed, so the next load reloads from page 1.
        expect(
          await loadMoreAnswering(c, 1, annPage([3, 4])),
          'announcements 1',
        );
        expect(ids(), ['a3', 'a4']);
      });

      test('a refill from before the reload is dropped when it lands after '
          'it', () async {
        final c = await loaded();
        await failRefill(c, 'a1');
        final staleRefill = repo.hold<AnnouncementPage>('announcements 1');
        final delete = c.delete('a2');
        await pumpEventQueue();
        final reload = repo.hold<AnnouncementPage>('announcements 1');
        final more = c.loadMore();
        reload.complete(annPage([3, 4]));
        await more;
        expect(ids(), ['a3', 'a4']);

        staleRefill.complete(annPage([2, 3, 9]));
        await delete;

        expect(ids(), ['a3', 'a4']);
        // Fresh rows replaced the list after that refill started, so no
        // reload is owed for it.
        expect(await loadMoreAnswering(c, 2, annPage([5])), 'announcements 2');
      });

      test('a rebuild clears it', () async {
        final c = await loaded();
        await failRefill(c, 'a1');

        repo.hold<AnnouncementPage>('announcements 1').complete(annPage([1]));
        container.invalidate(announcementsControllerProvider);
        await container.read(announcementsControllerProvider.future);
        final rebuilt = container.read(
          announcementsControllerProvider.notifier,
        );

        expect(
          await loadMoreAnswering(rebuilt, 2, annPage([2])),
          'announcements 2',
        );
      });

      test('Delete all clears it, and a refill from before it that fails '
          "doesn't reopen the list", () async {
        final c = await loaded();
        await failRefill(c, 'a1');
        final refill = repo.hold<AnnouncementPage>('announcements 1');
        final delete = c.delete('a2');
        await pumpEventQueue();
        final refresh = repo.hold<AnnouncementPage>('announcements 1');
        final all = c.deleteAll();
        await pumpEventQueue();
        refresh.completeError(StateError('offline'));
        await all;
        refill.completeError(StateError('offline'));
        await delete;

        expect(shown().page.items, isEmpty);
        expect(shown().page.hasMore, isFalse);
        final asked = repo.calls.length;
        await c.loadMore();
        expect(repo.calls, hasLength(asked), reason: 'nothing to load');
      });

      test('after a failed refill the list stays open past the last page until '
          'the reload succeeds', () async {
        final c = await loaded();
        final page2 = repo.hold<AnnouncementPage>('announcements 2');
        final more = c.loadMore();
        await failRefill(c, 'a1');
        page2.complete(annPage([3], more: false));
        await more;
        expect(shown().page.hasMore, isTrue);

        final failed = repo.hold<AnnouncementPage>('announcements 1');
        final reload = c.loadMore();
        failed.completeError(StateError('offline'));
        await reload;
        expect(shown().page.hasMore, isTrue);

        expect(
          await loadMoreAnswering(c, 1, annPage([2, 3], more: false)),
          'announcements 1',
        );
        expect(ids(), ['a2', 'a3']);
        expect(shown().page.hasMore, isFalse);
      });

      group('the three sequences from #228', () {
        test('1. two deletes refill the same page; the older reply lands '
            'after the newer one failed', () async {
          final c = await loaded();
          final older = repo.hold<AnnouncementPage>('announcements 1');
          final first = c.delete('a1');
          await pumpEventQueue();
          final newer = repo.hold<AnnouncementPage>('announcements 1');
          final second = c.delete('a2');
          await pumpEventQueue();
          newer.completeError(StateError('offline'));
          await second;
          older.complete(annPage([2, 3]));
          await first;

          expect(
            await loadMoreAnswering(c, 1, annPage([3, 4])),
            'announcements 1',
          );
          expect(ids(), ['a3', 'a4']);
        });

        test('2. a refill fails while a refresh runs, and the refresh fails '
            'too', () async {
          final c = await loaded();
          final refill = repo.hold<AnnouncementPage>('announcements 1');
          final delete = c.delete('a1');
          await pumpEventQueue();
          final pull = repo.hold<AnnouncementPage>('announcements 1');
          final refresh = c.refresh();
          refill.completeError(StateError('offline'));
          await delete;
          pull.completeError(StateError('offline'));
          await expectLater(refresh, throwsStateError);

          expect(
            await loadMoreAnswering(c, 1, annPage([2, 3])),
            'announcements 1',
          );
          expect(ids(), ['a2', 'a3']);
        });

        test(
          '2b. a refill dropped by a running refresh, which then fails',
          () async {
            final c = await loaded();
            final refill = repo.hold<AnnouncementPage>('announcements 1');
            final delete = c.delete('a1');
            await pumpEventQueue();
            final pull = repo.hold<AnnouncementPage>('announcements 1');
            final refresh = c.refresh();
            refill.complete(annPage([2, 3]));
            await delete;
            pull.completeError(StateError('offline'));
            await expectLater(refresh, throwsStateError);

            expect(
              await loadMoreAnswering(c, 1, annPage([2, 3])),
              'announcements 1',
            );
            expect(ids(), ['a2', 'a3']);
          },
        );

        test('3. refills fail on two different pages', () async {
          final c = await loaded();
          final page2 = repo.hold<AnnouncementPage>('announcements 2');
          final more = c.loadMore();
          await failRefill(c, 'a1');
          page2.complete(annPage([3, 4]));
          await more;
          await failRefill(c, 'a3', page: 2);
          expect(ids(), ['a2', 'a4']);

          expect(
            await loadMoreAnswering(c, 1, annPage([2, 4])),
            'announcements 1',
          );
          expect(ids(), ['a2', 'a4']);
          expect(
            await loadMoreAnswering(c, 2, annPage([5, 6])),
            'announcements 2',
          );
          expect(ids(), ['a2', 'a4', 'a5', 'a6']);
        });
      });
    });
  });

  test('activity: a page that lands after a refresh is dropped', () async {
    final first = repo.hold<ActivityPage>('activity 1');
    final sub = container.listen(
      activityLogControllerProvider(null),
      (_, __) {},
    );
    addTearDown(sub.close);
    first.complete((items: [entry(1)], hasNext: true));
    await container.read(activityLogControllerProvider(null).future);
    final c = container.read(activityLogControllerProvider(null).notifier);

    final page2 = repo.hold<ActivityPage>('activity 2');
    final more = c.loadMore();
    final again = repo.hold<ActivityPage>('activity 1');
    final refresh = c.refresh();
    again.complete((items: [entry(9)], hasNext: false));
    await refresh;
    page2.complete((items: [entry(2)], hasNext: false));
    await more;

    final state = container.read(activityLogControllerProvider(null)).value!;
    expect(state.items.map((e) => e.id), ['e9']);
    expect(state.isLoadingMore, isFalse);
  });

  test('activity: a page asked for during a refresh is dropped', () async {
    final first = repo.hold<ActivityPage>('activity 1');
    final sub = container.listen(
      activityLogControllerProvider(null),
      (_, __) {},
    );
    addTearDown(sub.close);
    first.complete((items: [entry(1)], hasNext: true));
    await container.read(activityLogControllerProvider(null).future);
    final c = container.read(activityLogControllerProvider(null).notifier);

    final page2 = repo.hold<ActivityPage>('activity 2');
    final more1 = c.loadMore();
    page2.complete((items: [entry(2)], hasNext: true));
    await more1;
    final fresh = repo.hold<ActivityPage>('activity 1');
    final refresh = c.refresh();
    final page3 = repo.hold<ActivityPage>('activity 3');
    final more2 = c.loadMore();
    fresh.complete((items: [entry(9)], hasNext: true));
    await refresh;
    page3.complete((items: [entry(3)], hasNext: false));
    await more2;

    final state = container.read(activityLogControllerProvider(null)).value!;
    expect(state.items.map((e) => e.id), ['e9']);
    expect(state.isLoadingMore, isFalse);
  });

  test('campaigns: an older refresh cannot drop a new campaign', () async {
    final first = repo.hold<List<PushCampaign>>('campaigns');
    final sub = container.listen(campaignsControllerProvider, (_, __) {});
    addTearDown(sub.close);
    first.complete([campaign('old')]);
    await container.read(campaignsControllerProvider.future);
    final c = container.read(campaignsControllerProvider.notifier);

    // A pull-to-refresh starts, then a campaign is created and its own
    // refresh finishes first.
    final stale = repo.hold<List<PushCampaign>>('campaigns');
    final pull = c.refresh();
    repo.created = campaign('new');
    final fresh = repo.hold<List<PushCampaign>>('campaigns');
    final create = c.create(_draft);
    fresh.complete([campaign('new'), campaign('old')]);
    await create;
    stale.complete([campaign('old')]);
    await pull;

    expect(
      container.read(campaignsControllerProvider).value!.map((x) => x.id),
      ['new', 'old'],
    );
  });

  test(
    'campaigns: a failed reload after a send reloads from scratch',
    () async {
      final first = repo.hold<List<PushCampaign>>('campaigns');
      final sub = container.listen(campaignsControllerProvider, (_, __) {});
      addTearDown(sub.close);
      first.complete([campaign('c1')]);
      await container.read(campaignsControllerProvider.future);
      final c = container.read(campaignsControllerProvider.notifier);

      final failed = repo.hold<List<PushCampaign>>('campaigns');
      // The reload from scratch: held open, so the screen shows it loading.
      repo.hold<List<PushCampaign>>('campaigns');
      final send = c.act('c1', CampaignAction.send);
      await Future<void>.delayed(Duration.zero);
      failed.completeError(StateError('offline'));
      await send;
      await Future<void>.delayed(Duration.zero);

      // Not the pre-send draft: the provider reloads instead.
      expect(container.read(campaignsControllerProvider).isLoading, isTrue);
    },
  );
}

const _draft = CampaignDraft(
  title: 't',
  body: 'b',
  audienceType: AudienceType.all,
);

/// A repository whose replies wait until the test completes them, in the
/// order each call was held for.
class _HeldRepository implements TeamRepository {
  final _held = <String, List<Completer<Object?>>>{};

  /// Every announcements page asked for, in order.
  final calls = <String>[];
  Announcement? saved;
  PushCampaign? created;

  Completer<T> hold<T>(String call) {
    final completer = Completer<T>();
    _held.putIfAbsent(call, () => []).add(completer as Completer<Object?>);
    return completer;
  }

  Future<T> _next<T>(String call) {
    final queue = _held[call];
    if (queue == null || queue.isEmpty) {
      throw StateError('No reply held for $call');
    }
    return queue.removeAt(0).future.then((v) => v as T);
  }

  @override
  Future<AnnouncementPage> announcements(
    int page, {
    AnnouncementFilter filter = noAnnouncementFilter,
  }) {
    calls.add('announcements $page');
    return _next('announcements $page');
  }

  @override
  Future<ActivityPage> activity(
    int pageIndex, {
    String? action,
    String? actor,
    String? from,
    String? to,
  }) => _next('activity $pageIndex');

  @override
  Future<List<PushCampaign>> campaigns() => _next('campaigns');

  @override
  Future<void> deleteAnnouncement(String id) async {}

  @override
  Future<void> deleteAllAnnouncements() async {}

  @override
  Future<void> campaignAction(String id, CampaignAction action) async {}

  @override
  Future<PushCampaign> createCampaign(CampaignDraft draft) async => created!;

  @override
  Future<Announcement> updateAnnouncement(
    String id, {
    String? title,
    String? description,
    String? url,
    DateTime? expiresAt,
  }) async => saved!;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
