import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/features/weekly_twitches/domain/entities/twitch.dart';
import 'package:mulearn_app/features/weekly_twitches/presentation/providers/weekly_twitches_providers.dart';

/// Weekly Twitches: the four weekly shows as chips; under each, what's
/// coming up (soonest first, today's marked) and past episodes. Read-only,
/// like the dashboard's `/dashboard/weekly-twitches`.
class WeeklyTwitchesScreen extends ConsumerStatefulWidget {
  const WeeklyTwitchesScreen({
    this.initial = TwitchShow.officeHours,
    super.key,
  });

  /// The show to open on (`?show=` from a link).
  final TwitchShow initial;

  @override
  ConsumerState<WeeklyTwitchesScreen> createState() =>
      _WeeklyTwitchesScreenState();
}

class _WeeklyTwitchesScreenState extends ConsumerState<WeeklyTwitchesScreen> {
  late TwitchShow _show = widget.initial;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final comingUp = ref.watch(twitchesComingUpProvider(_show));
    final past = ref.watch(twitchesPastProvider(_show));

    return Scaffold(
      backgroundColor: c.chalk,
      body: SafeArea(
        bottom: false,
        child: MuRefresh(
          onRefresh: () => Future.wait([
            ref.refresh(twitchesComingUpProvider(_show).future),
            ref.refresh(twitchesPastProvider(_show).future),
          ]),
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  MuSpacing.space5,
                  MuSpacing.space2,
                  MuSpacing.space5,
                  MuSpacing.space8,
                ),
                sliver: SliverMainAxisGroup(
                  slivers: [
                    SliverList.list(
                      children: [
                        if (Navigator.of(context).canPop()) ...[
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: MuIconButton(
                              icon: LucideIcons.arrowLeft,
                              tooltip: 'Back',
                              onPressed: () => context.pop(),
                            ),
                          ),
                          const SizedBox(height: MuSpacing.space3),
                        ],
                        Semantics(
                          header: true,
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Weekly\n',
                                  style: mu.text.displayLight.copyWith(
                                    fontSize: 36,
                                  ),
                                ),
                                TextSpan(
                                  text: 'Twitches',
                                  style: mu.text.display.copyWith(fontSize: 36),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: MuSpacing.space2),
                        Text(
                          'Four shows every week: talks, campus stories and skill sessions. Open to everyone.',
                          style: mu.text.body.copyWith(color: c.ink2),
                        ),
                        const SizedBox(height: MuSpacing.space4),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          clipBehavior: Clip.none,
                          child: Row(
                            children: [
                              for (final s in TwitchShow.values) ...[
                                MuFilterChip(
                                  label: s.label,
                                  selected: s == _show,
                                  onTap: () => setState(() => _show = s),
                                ),
                                const SizedBox(width: MuSpacing.space2),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: MuSpacing.space2),
                        Text(_show.blurb, style: mu.text.caption),
                        const MuSectionEyebrow(
                          'COMING UP',
                          top: MuSpacing.space5,
                        ),
                      ],
                    ),
                    // Built row by row too: a show can announce a season.
                    comingUp.when(
                      skipError: true,
                      loading: () =>
                          const SliverToBoxAdapter(child: _Loading()),
                      error: (e, _) => SliverToBoxAdapter(
                        child: _Problem(
                          error: e,
                          onRetry: () =>
                              ref.invalidate(twitchesComingUpProvider(_show)),
                        ),
                      ),
                      data: (paged) => paged.items.isEmpty && !paged.hasMore
                          ? SliverToBoxAdapter(
                              // Empty before a refresh that failed: say so,
                              // with a retry, rather than "nothing announced".
                              child: comingUp.hasError && !comingUp.isLoading
                                  ? _Problem(
                                      error: comingUp.error!,
                                      onRetry: () => ref.invalidate(
                                        twitchesComingUpProvider(_show),
                                      ),
                                    )
                                  : MuEmptyLine(
                                      'Nothing announced yet. New ${_show.label} episodes show up here.',
                                    ),
                            )
                          : MuPagedSliverList<TwitchEpisode>(
                              state: _withRefreshError(paged, comingUp),
                              grouped: true,
                              onLoadMore: () => ref
                                  .read(
                                    twitchesComingUpProvider(_show).notifier,
                                  )
                                  .loadMore(),
                              itemBuilder: (_, episode, i) => EpisodeRow(
                                episode: episode,
                                last: i == paged.items.length - 1,
                              ),
                            ),
                    ),
                    const SliverToBoxAdapter(
                      child: MuSectionEyebrow(
                        'PAST EPISODES',
                        top: MuSpacing.space6,
                      ),
                    ),
                    // Years of episodes: built row by row as they scroll in.
                    past.when(
                      skipError: true,
                      loading: () =>
                          const SliverToBoxAdapter(child: _Loading()),
                      error: (e, _) => SliverToBoxAdapter(
                        child: _Problem(
                          error: e,
                          onRetry: () =>
                              ref.invalidate(twitchesPastProvider(_show)),
                        ),
                      ),
                      data: (paged) => paged.items.isEmpty && !paged.hasMore
                          ? SliverToBoxAdapter(
                              child: past.hasError && !past.isLoading
                                  ? _Problem(
                                      error: past.error!,
                                      onRetry: () => ref.invalidate(
                                        twitchesPastProvider(_show),
                                      ),
                                    )
                                  : const MuEmptyLine('No past episodes yet.'),
                            )
                          : MuPagedSliverList<TwitchEpisode>(
                              state: _withRefreshError(paged, past),
                              grouped: true,
                              onLoadMore: () => ref
                                  .read(twitchesPastProvider(_show).notifier)
                                  .loadMore(),
                              itemBuilder: (_, episode, i) => EpisodeRow(
                                episode: episode,
                                last: i == paged.items.length - 1,
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(vertical: MuSpacing.space5),
    child: Center(child: MuDotsLoader()),
  );
}

/// A refresh that failed keeps the rows on screen: its error goes in the
/// footer, whose retry (`loadMore`) then reloads page 1.
PagedState<TwitchEpisode> _withRefreshError(
  PagedState<TwitchEpisode> paged,
  AsyncValue<PagedState<TwitchEpisode>> list,
) => list.hasError && !list.isLoading
    ? paged.copyWith(isLoadingMore: false, loadMoreError: list.error)
    : paged;

class _Problem extends StatelessWidget {
  const _Problem({required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: MuEmptyLine(ApiException.messageFor(error))),
      MuButton(
        label: 'Retry',
        variant: MuButtonVariant.ghost,
        size: MuButtonSize.small,
        onPressed: onRetry,
      ),
    ],
  );
}

const _months = [
  'JAN',
  'FEB',
  'MAR',
  'APR',
  'MAY',
  'JUN',
  'JUL',
  'AUG',
  'SEP',
  'OCT',
  'NOV',
  'DEC',
];

/// An episode as a feed row: its date as a calendar leaf, title, when and
/// who; "Today" when it's on today. Opens the episode.
class EpisodeRow extends StatelessWidget {
  const EpisodeRow({required this.episode, this.last = false, super.key});

  final TwitchEpisode episode;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final e = episode;
    final today = e.status == TwitchStatus.ongoing;
    final who = e.performer ?? e.campus;
    return MuFeedRow(
      leading: Container(
        width: 44,
        height: 48,
        decoration: BoxDecoration(
          color: today ? c.volt : c.surfaceSunk,
          borderRadius: BorderRadius.circular(MuRadii.control),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _months[e.date.month - 1],
              style: mu.text.caption.copyWith(
                fontSize: 10,
                color: today ? c.onVolt : c.ink3,
                height: 1,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '${e.date.day}',
              style: mu.text.bodyStrong.copyWith(
                fontSize: 18,
                color: today ? c.onVolt : c.ink,
                height: 1,
              ),
            ),
          ],
        ),
      ),
      // The day is on the calendar tile; the line below says it only when
      // there's no time to say.
      leadingLabel: e.time == null ? null : formatDay(e.date),
      subject: e.title,
      time: [
        if (e.time != null) formatTime(e.startsAt) else formatDay(e.date),
        ?who,
      ].join(' · '),
      trailing: Icon(
        LucideIcons.chevronRight,
        size: MuSizes.iconSm + 2,
        color: c.ink3,
      ),
      actions: [
        if (today)
          const MuPill('Today', tone: MuPillTone.volt, icon: LucideIcons.radio),
      ],
      divider: !last,
      onTap: () => context.push(RoutePaths.weeklyTwitchPath(e.show.slug, e.id)),
    );
  }
}
