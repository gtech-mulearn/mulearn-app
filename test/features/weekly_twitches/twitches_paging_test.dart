import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/weekly_twitches/domain/entities/twitch.dart';
import 'package:mulearn_app/features/weekly_twitches/domain/repositories/weekly_twitches_repository.dart';
import 'package:mulearn_app/features/weekly_twitches/presentation/providers/weekly_twitches_providers.dart';

/// Answers page 1 at once; holds later pages until the test releases them.
class _Repo implements WeeklyTwitchesRepository {
  final asked = <int>[];
  final held = <int, Completer<TwitchPage>>{};

  /// When set, page 1 waits for it (a refresh still on its way).
  Future<void>? firstPageGate;

  /// When set, page 1 fails (a refresh that didn't get through).
  bool firstPageFails = false;

  static TwitchEpisode _ep(String id) => TwitchEpisode(
    id: id,
    show: TwitchShow.officeHours,
    title: 'Episode $id',
    date: DateTime(2026, 12, 20),
    status: TwitchStatus.upcoming,
  );

  @override
  Future<TwitchPage> episodes(
    TwitchShow show, {
    Set<TwitchStatus> statuses = const {},
    int pageIndex = 1,
    int perPage = 10,
    bool soonestFirst = false,
  }) {
    asked.add(pageIndex);
    if (pageIndex == 1) {
      if (firstPageFails) return Future.error(StateError('offline'));
      final gate = firstPageGate;
      final page = (items: [_ep('p1')], hasNext: true);
      return gate == null ? Future.value(page) : gate.then((_) => page);
    }
    return (held[pageIndex] = Completer()).future;
  }

  @override
  Future<TwitchEpisode> episode(TwitchShow show, String id) =>
      throw UnimplementedError();
}

void main() {
  for (final list in ['coming up', 'past']) {
    test(
      '$list: a page that lands after a refresh leaves the cursor alone',
      () async {
        final repo = _Repo();
        final c = ProviderContainer(
          overrides: [weeklyTwitchesRepositoryProvider.overrideWithValue(repo)],
        );
        addTearDown(c.dispose);
        const show = TwitchShow.officeHours;
        final isComingUp = list == 'coming up';
        final provider = isComingUp
            ? twitchesComingUpProvider(show)
            : twitchesPastProvider(show);
        final sub = c.listen(provider, (_, _) {});
        addTearDown(sub.close);
        Future<void> loadMore() => isComingUp
            ? c.read(twitchesComingUpProvider(show).notifier).loadMore()
            : c.read(twitchesPastProvider(show).notifier).loadMore();

        await c.read(provider.future);
        final stale = loadMore();
        await Future<void>.delayed(Duration.zero);
        expect(repo.asked, [1, 2]);

        c.invalidate(provider);
        await c.read(provider.future);
        repo.held[2]!.complete((items: [_Repo._ep('old')], hasNext: true));
        await stale;
        expect(c.read(provider).value!.items.map((e) => e.id), [
          'p1',
        ], reason: 'the stale page is dropped');

        final fresh = loadMore();
        await Future<void>.delayed(Duration.zero);
        expect(repo.asked.last, 2, reason: 'page 2 is asked for again');
        repo.held[2]!.complete((items: [_Repo._ep('p2')], hasNext: false));
        await fresh;
        expect(c.read(provider).value!.items.map((e) => e.id), ['p1', 'p2']);
      },
    );

    test('$list: after a failed refresh, more reloads page 1', () async {
      final repo = _Repo();
      final c = ProviderContainer(
        overrides: [weeklyTwitchesRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(c.dispose);
      const show = TwitchShow.officeHours;
      final isComingUp = list == 'coming up';
      final provider = isComingUp
          ? twitchesComingUpProvider(show)
          : twitchesPastProvider(show);
      final sub = c.listen(provider, (_, _) {});
      addTearDown(sub.close);

      await c.read(provider.future);
      repo.firstPageFails = true;
      c.invalidate(provider);
      await expectLater(c.read(provider.future), throwsStateError);
      expect(c.read(provider).hasError, isTrue);

      await (isComingUp
          ? c.read(twitchesComingUpProvider(show).notifier).loadMore()
          : c.read(twitchesPastProvider(show).notifier).loadMore());
      await Future<void>.delayed(Duration.zero);
      expect(repo.asked, [1, 1, 1], reason: 'page 1 again, never page 2');
      await expectLater(c.read(provider.future), throwsStateError);
      expect(c.read(provider).hasError, isTrue, reason: 'still failing');

      repo.firstPageFails = false; // back online: the footer's retry works
      await (isComingUp
          ? c.read(twitchesComingUpProvider(show).notifier).loadMore()
          : c.read(twitchesPastProvider(show).notifier).loadMore());
      await c.read(provider.future);
      expect(repo.asked, [1, 1, 1, 1]);
      expect(c.read(provider).hasError, isFalse);
      expect(c.read(provider).value!.items.map((e) => e.id), ['p1']);
    });

    test(
      '$list: nothing more is asked for while a refresh is on its way',
      () async {
        final repo = _Repo();
        final c = ProviderContainer(
          overrides: [weeklyTwitchesRepositoryProvider.overrideWithValue(repo)],
        );
        addTearDown(c.dispose);
        const show = TwitchShow.officeHours;
        final isComingUp = list == 'coming up';
        final provider = isComingUp
            ? twitchesComingUpProvider(show)
            : twitchesPastProvider(show);
        final sub = c.listen(provider, (_, _) {});
        addTearDown(sub.close);
        Future<void> loadMore() => isComingUp
            ? c.read(twitchesComingUpProvider(show).notifier).loadMore()
            : c.read(twitchesPastProvider(show).notifier).loadMore();

        await c.read(provider.future);
        final gate = Completer<void>();
        repo.firstPageGate = gate.future;
        c.invalidate(provider);
        await Future<void>.delayed(Duration.zero);
        expect(c.read(provider).isLoading, isTrue);
        expect(
          c.read(provider).value,
          isNotNull,
          reason: 'old rows still show',
        );

        await loadMore();
        expect(repo.asked, [1, 1], reason: 'no page 2 under a refresh');

        gate.complete();
        await c.read(provider.future);
        final next = loadMore();
        await Future<void>.delayed(Duration.zero);
        expect(repo.asked.last, 2);
        repo.held[2]!.complete((items: [_Repo._ep('p2')], hasNext: false));
        await next;
        expect(c.read(provider).value!.items.map((e) => e.id), ['p1', 'p2']);
      },
    );
  }
}
