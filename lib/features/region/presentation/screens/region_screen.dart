import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/region/domain/region.dart';
import 'package:mulearn_app/features/region/presentation/providers/region_providers.dart';

/// A Zonal or District Campus Lead's region at a glance (the dashboard's
/// /zonal and /district pages): rank, members, karma, the top three
/// districts or campuses, students per level, and the way into the
/// region's students and colleges. Read-only, as on the dashboard.
class RegionScreen extends ConsumerWidget {
  const RegionScreen({required this.kind, super.key});

  final RegionKind kind;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final details = ref.watch(regionDetailsProvider(kind));
    return MuWorkspacePage(
      body: details.when(
        skipError: true,
        skipLoadingOnReload: true,
        loading: () =>
            Center(child: MuDotsLoader(label: 'Loading your ${kind.noun}…')),
        error: (e, _) => e is ApiException && e.message == noCollegeMessage
            ? _NoCollege(kind: kind)
            : ErrorRetryView(
                error: e,
                onRetry: () => ref.invalidate(regionDetailsProvider(kind)),
              ),
        data: (d) => MuRefresh(
          onRefresh: () => Future.wait([
            ref.refresh(regionDetailsProvider(kind).future),
            ref.refresh(regionTopProvider(kind).future),
            ref.refresh(regionLevelsProvider(kind).future),
          ]),
          child: ListView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            padding: muListPadding,
            children: [
              _Header(kind: kind, details: d),
              const SizedBox(height: MuSpacing.space5),
              MuStatGrid(
                tiles: [
                  MuStatTile(
                    label: 'Rank',
                    value: d.rank == null ? '—' : '#${d.rank}',
                  ),
                  MuStatTile(label: 'Karma', value: muGrouped(d.karma)),
                  MuStatTile(
                    label: 'Members',
                    value: muGrouped(d.totalMembers),
                  ),
                  MuStatTile(
                    label: 'Active this month',
                    value: muGrouped(d.activeMembers),
                  ),
                ],
              ),
              const SizedBox(height: MuSpacing.space4),
              MuFeedGroup(
                children: [
                  MuFeedRow(
                    leading: const MuFeedIcon(LucideIcons.users),
                    subject: 'Students',
                    time: 'Everyone in your ${kind.noun}, by karma',
                    trailing: const _Chevron(),
                    onTap: () => context.push('${kind.path}/students'),
                  ),
                  MuFeedRow(
                    leading: const MuFeedIcon(LucideIcons.school),
                    subject: 'Colleges',
                    time: 'Each campus, its level and its Campus Lead',
                    trailing: const _Chevron(),
                    divider: false,
                    onTap: () => context.push('${kind.path}/colleges'),
                  ),
                ],
              ),
              MuSectionEyebrow(kind.topTitle),
              _Top(kind: kind),
              const MuSectionEyebrow('Students by level'),
              _Levels(kind: kind),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.kind, required this.details});

  final RegionKind kind;
  final RegionDetails details;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final d = details;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            d.name.isEmpty ? 'Your ${kind.noun}' : d.name,
            style: mu.text.display.copyWith(fontSize: 32),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          [
            if (d.zone != null) d.zone!,
            if (d.lead != null) '${kind.leadTitle}: ${d.lead}',
          ].join(' · ').ifEmpty(kind.leadTitle),
          style: mu.text.caption,
        ),
      ],
    );
  }
}

extension on String {
  String ifEmpty(String fallback) => isEmpty ? fallback : this;
}

class _Top extends ConsumerWidget {
  const _Top({required this.kind});

  final RegionKind kind;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    return ref
        .watch(regionTopProvider(kind))
        .when(
          skipError: true,
          skipLoadingOnReload: true,
          loading: () => const Padding(
            padding: EdgeInsets.all(MuSpacing.space4),
            child: Center(child: MuDotsLoader()),
          ),
          error: (e, _) =>
              Text(ApiException.messageFor(e), style: mu.text.caption),
          data: (top) => top.isEmpty
              ? const MuEmptyLine('No karma earned here yet.')
              : MuFeedGroup(
                  children: [
                    for (var i = 0; i < top.length; i++)
                      MuFeedRow(
                        leading: MuRankDisc(top[i].rank),
                        leadingLabel: 'Rank ${top[i].rank}',
                        subject: top[i].name,
                        trailing: MuFeedAmount(muGrouped(top[i].karma)),
                        trailingLabel: '${muGrouped(top[i].karma)} karma',
                        divider: i < top.length - 1,
                      ),
                  ],
                ),
        );
  }
}

class _Levels extends ConsumerWidget {
  const _Levels({required this.kind});

  final RegionKind kind;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    return ref
        .watch(regionLevelsProvider(kind))
        .when(
          skipError: true,
          skipLoadingOnReload: true,
          loading: () => const Padding(
            padding: EdgeInsets.all(MuSpacing.space4),
            child: Center(child: MuDotsLoader()),
          ),
          error: (e, _) =>
              Text(ApiException.messageFor(e), style: mu.text.caption),
          data: (levels) => levels.every((l) => l.students == 0)
              ? const MuEmptyLine('No students here yet.')
              : MuBarList(
                  items: [
                    for (final l in levels)
                      (
                        label: 'Level ${l.level}',
                        value: l.students,
                        icon: null,
                        note: null,
                      ),
                  ],
                ),
        );
  }
}

/// The backend works the region out from the lead's college; without one
/// it can't, so say why and where to add it.
class _NoCollege extends StatelessWidget {
  const _NoCollege({required this.kind});

  final RegionKind kind;

  @override
  Widget build(BuildContext context) => ListView(
    padding: muListPadding,
    children: [
      MuStateDisplay(
        variant: MuStateVariant.noResults,
        title: 'Add your college',
        description:
            'We work out your ${kind.noun} from your college. Add your '
            "college to see your ${kind.noun}'s numbers.",
        action: MuButton(
          label: 'Open your profile',
          icon: LucideIcons.user,
          onPressed: () => context.go(RoutePaths.profile),
        ),
      ),
    ],
  );
}

class _Chevron extends StatelessWidget {
  const _Chevron();

  @override
  Widget build(BuildContext context) => Icon(
    LucideIcons.chevronRight,
    size: MuSizes.iconSm + 2,
    color: context.mu.colors.ink3,
  );
}
