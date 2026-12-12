import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/config/feature_flags.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/features/profile/domain/achievement_sections.dart';
import 'package:mulearn_app/features/profile/domain/entities/achievement.dart';
import 'package:mulearn_app/features/profile/domain/entities/achievement_progress.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_achievement.dart';
import 'package:mulearn_app/features/profile/presentation/providers/achievements_controller.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/issue_vc_sheet.dart';

/// Achievements (FEAT-06), matching the web dashboard's tab: on your own
/// profile "Earned", "Eligible" (claim) and "In Progress"; on someone else's,
/// only what they earned. QSeverse-linked badges support View / Issue VC.
class AchievementsTab extends StatefulWidget {
  const AchievementsTab({
    required this.muid,
    required this.userName,
    super.key,
    this.userEmail,
    this.isOwnProfile = true,
    this.scrollable = true,
  });

  final String muid;
  final String userName;
  final String? userEmail;
  final bool isOwnProfile;

  /// False when it sits inside another scroll (the profile page): the lists
  /// lay out in full and don't scroll on their own.
  final bool scrollable;

  @override
  State<AchievementsTab> createState() => _AchievementsTabState();
}

enum _Section { earned, eligible, inProgress }

class _AchievementsTabState extends State<AchievementsTab> {
  _Section _section = _Section.earned;

  @override
  Widget build(BuildContext context) {
    final list = switch (_section) {
      _Section.earned => _EarnedList(widget: widget),
      _Section.eligible => _EligibleList(
        muid: widget.muid,
        userName: widget.userName,
        userEmail: widget.userEmail,
        shrink: !widget.scrollable,
      ),
      _Section.inProgress => _InProgressList(
        muid: widget.muid,
        shrink: !widget.scrollable,
      ),
    };
    if (!widget.isOwnProfile) return _EarnedList(widget: widget);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            MuSpacing.space5,
            MuSpacing.space4,
            MuSpacing.space5,
            0,
          ),
          child: MuSegmented<_Section>(
            values: _Section.values,
            selected: _section,
            label: (s) => switch (s) {
              _Section.earned => 'Earned',
              _Section.eligible => 'Eligible',
              _Section.inProgress => 'In Progress',
            },
            onChanged: (s) => setState(() => _section = s),
          ),
        ),
        if (widget.scrollable) Expanded(child: list) else list,
      ],
    );
  }
}

/// The lists' padding: the last row scrolls clear of the floating nav,
/// however tall the phone's bottom inset makes it.
EdgeInsets _listPadding(BuildContext context) => EdgeInsets.fromLTRB(
  MuSpacing.space5,
  MuSpacing.space4,
  MuSpacing.space5,
  MuNavCapsule.clearanceOf(context),
);

String? _resolveMediaUrl(WidgetRef ref, String? rawPath) {
  final raw = rawPath?.trim() ?? '';
  if (raw.isEmpty) return null;
  if (raw.startsWith('https://') || raw.startsWith('http://')) return raw;

  var base = ref.watch(dioProvider).options.baseUrl.trim();
  if (base.isEmpty && FlavorConfig.isInitialized) {
    base = FlavorConfig.instance.apiBaseUrl;
  }
  base = base.replaceFirst(RegExp(r'/$'), '');
  if (raw.startsWith('/media/')) return '$base$raw';
  if (raw.startsWith('media/')) return '$base/$raw';
  final path = raw.startsWith('/') ? raw : '/media/$raw';
  return '$base$path';
}

String _metricLabel(String? reason) {
  final raw = reason?.trim() ?? '';
  if (raw.isEmpty) return '';
  final lower = raw.toLowerCase();
  if (lower == 'manually granted') return 'Ready to claim!';
  return raw;
}

/// Keeps a short state (message, loader, Retry) above the floating nav, as
/// the lists' own padding does.
class _AboveNav extends StatelessWidget {
  const _AboveNav({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: MuNavCapsule.clearanceOf(context)),
    child: child,
  );
}

/// A list still loading: the dots and what they wait for, where the list's
/// message would sit.
class _Loading extends StatelessWidget {
  const _Loading(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(MuSpacing.space5),
      child: MuDotsLoader(label: label),
    ),
  );
}

class _Empty extends StatelessWidget {
  const _Empty(this.message);

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(MuSpacing.space5),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: context.mu.text.body.copyWith(color: context.mu.colors.ink2),
      ),
    ),
  );
}

/// An empty Earned or Eligible list on your own profile: the message, then
/// what you can still unlock, with how far along you are.
class _EmptyWithLocked extends ConsumerWidget {
  const _EmptyWithLocked({
    required this.message,
    required this.muid,
    required this.shrink,
  });

  final String message;
  final String muid;
  final bool shrink;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(achievementProgressProvider).value ?? const [];
    final earned = ref.watch(userAchievementsProvider(muid)).value ?? const [];
    final eligible = ref.watch(eligibleAchievementsProvider).value ?? const [];
    final locked = inProgressAchievements(
      progress,
      earnedIds: {for (final e in earned) e.achievement.id},
      eligibleIds: {for (final e in eligible) e.achievementId},
    );
    // Nothing to show below (or not loaded yet): the message alone.
    if (locked.isEmpty) return _AboveNav(child: _Empty(message));
    final catalog = ref.watch(achievementCatalogProvider).value ?? const {};
    return ListView(
      shrinkWrap: shrink,
      physics: shrink ? const NeverScrollableScrollPhysics() : null,
      padding: _listPadding(context),
      children: [
        _Empty(message),
        Semantics(
          header: true,
          child: Text('STILL TO UNLOCK', style: context.mu.text.eyebrow),
        ),
        const SizedBox(height: MuSpacing.space3),
        for (final item in locked)
          Padding(
            padding: const EdgeInsets.only(bottom: MuSpacing.space3),
            child: _ProgressCard(
              item: item,
              meta: catalog[item.achievementId],
              iconUrl: _resolveMediaUrl(
                ref,
                catalog[item.achievementId]?.rawIconPath,
              ),
              showProgress: true,
            ),
          ),
      ],
    );
  }
}

class _EarnedList extends ConsumerWidget {
  const _EarnedList({required this.widget});

  final AchievementsTab widget;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(userAchievementsProvider(widget.muid))
        .when(
          loading: () =>
              const _AboveNav(child: _Loading('Loading achievements…')),
          error: (error, _) => _AboveNav(
            child: ErrorRetryView(
              error: error,
              onRetry: () =>
                  ref.invalidate(userAchievementsProvider(widget.muid)),
            ),
          ),
          data: (achievements) {
            if (achievements.isEmpty) {
              return widget.isOwnProfile
                  ? _EmptyWithLocked(
                      message: 'No achievements yet.',
                      muid: widget.muid,
                      shrink: !widget.scrollable,
                    )
                  : const _AboveNav(child: _Empty('No achievements yet.'));
            }
            return ListView.builder(
              shrinkWrap: !widget.scrollable,
              physics: widget.scrollable
                  ? null
                  : const NeverScrollableScrollPhysics(),
              padding: _listPadding(context),
              itemCount: achievements.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: MuSpacing.space3),
                    child: Text(
                      '${achievements.length} EARNED',
                      style: context.mu.text.eyebrow,
                    ),
                  );
                }
                final item = achievements[index - 1];
                return Padding(
                  padding: const EdgeInsets.only(bottom: MuSpacing.space3),
                  child: _AchievementCard(
                    achievement: item,
                    iconUrl: _resolveMediaUrl(
                      ref,
                      item.achievement.rawIconPath,
                    ),
                    muid: widget.muid,
                    userName: widget.userName,
                    userEmail: widget.userEmail,
                    isOwnProfile: widget.isOwnProfile,
                  ),
                );
              },
            );
          },
        );
  }
}

class _EligibleList extends ConsumerWidget {
  const _EligibleList({
    required this.muid,
    required this.userName,
    required this.shrink,
    this.userEmail,
  });

  final bool shrink;
  final String muid;
  final String userName;
  final String? userEmail;

  Future<void> _claim(
    BuildContext context,
    WidgetRef ref,
    AchievementProgress item,
    Achievement? meta, {
    VoidCallback? beforeVcPrompt,
  }) async {
    try {
      final result = await ref
          .read(achievementClaimControllerProvider.notifier)
          .claim(item.achievementId, muid: muid);
      if (!context.mounted) return;
      MuToast.show(context, message: result.message, type: MuToastType.success);
      beforeVcPrompt?.call();

      if (result.vcPending && FeatureFlags.vcIssuance) {
        final earned = await ref.refresh(userAchievementsProvider(muid).future);
        if (!context.mounted) return;
        UserAchievement? matched;
        for (final candidate in earned) {
          if (candidate.achievement.id == item.achievementId) {
            matched = candidate;
            break;
          }
        }
        final target =
            matched ??
            (meta != null && meta.hasVcTemplate
                ? UserAchievement(
                    id: item.achievementId,
                    userId: '',
                    achievement: meta,
                    isIssued: true,
                    vcUrl: '',
                  )
                : null);
        if (target != null && target.achievement.hasVcTemplate) {
          await _promptIssueVcAfterClaim(context, target);
        }
      }
    } on Object catch (e) {
      if (context.mounted) {
        MuToast.show(
          context,
          message: ApiException.messageFor(e),
          type: MuToastType.error,
        );
      }
    }
  }

  Future<void> _promptIssueVcAfterClaim(
    BuildContext context,
    UserAchievement achievement,
  ) async {
    final issueNow = await showMuSheet<bool>(
      context,
      builder: (sheetContext) => MuSheetBody(
        eyebrow: 'Credential ready',
        title: 'Issue Verifiable Credential?',
        body:
            '${achievement.achievement.achievementName} was claimed. '
            'You can issue your QSeverse credential right now.',
        actions: [
          MuButton(
            label: 'Issue VC',
            block: true,
            onPressed: () => Navigator.of(sheetContext).pop(true),
          ),
          MuButton(
            label: 'Later',
            variant: MuButtonVariant.outline,
            block: true,
            onPressed: () => Navigator.of(sheetContext).pop(false),
          ),
        ],
      ),
    );
    if ((issueNow ?? false) && context.mounted) {
      await IssueVcSheet.show(
        context,
        achievement: achievement,
        muid: muid,
        userName: userName,
        userEmail: userEmail,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalog = ref.watch(achievementCatalogProvider).value ?? const {};
    return ref
        .watch(eligibleAchievementsProvider)
        .when(
          loading: () =>
              const _AboveNav(child: _Loading('Checking what you can claim…')),
          error: (error, _) => _AboveNav(
            child: ErrorRetryView(
              error: error,
              onRetry: () => ref.invalidate(eligibleAchievementsProvider),
            ),
          ),
          data: (items) {
            if (items.isEmpty) {
              return _EmptyWithLocked(
                message: 'Nothing to claim yet. Keep earning karma.',
                muid: muid,
                shrink: shrink,
              );
            }
            return ListView(
              shrinkWrap: shrink,
              physics: shrink ? const NeverScrollableScrollPhysics() : null,
              padding: _listPadding(context),
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: MuSpacing.space3),
                  child: Text(
                    '${items.length} READY TO CLAIM',
                    style: context.mu.text.eyebrow,
                  ),
                ),
                for (final item in items) ...[
                  Padding(
                    padding: const EdgeInsets.only(bottom: MuSpacing.space3),
                    child: _ProgressCard(
                      item: item,
                      meta: catalog[item.achievementId],
                      iconUrl: _resolveMediaUrl(
                        ref,
                        catalog[item.achievementId]?.rawIconPath,
                      ),
                      onTap: () => _AchievementDetailSheet.show(
                        context,
                        name: item.name,
                        description: catalog[item.achievementId]?.description,
                        iconUrl: _resolveMediaUrl(
                          ref,
                          catalog[item.achievementId]?.rawIconPath,
                        ),
                        tags: catalog[item.achievementId]?.tags ?? const [],
                        actionLabel: 'Claim achievement',
                        onAction: (sheetContext) => _claim(
                          context,
                          ref,
                          item,
                          catalog[item.achievementId],
                          beforeVcPrompt: () {
                            if (sheetContext.mounted) {
                              Navigator.of(sheetContext).pop();
                            }
                          },
                        ),
                      ),
                      action: MuButton(
                        label: 'Claim',
                        size: MuButtonSize.small,
                        onPressed: () => unawaited(
                          _claim(
                            context,
                            ref,
                            item,
                            catalog[item.achievementId],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            );
          },
        );
  }
}

class _InProgressList extends ConsumerWidget {
  const _InProgressList({required this.muid, required this.shrink});

  final bool shrink;
  final String muid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalog = ref.watch(achievementCatalogProvider).value ?? const {};
    final earned = ref.watch(userAchievementsProvider(muid)).value ?? const [];
    final eligible = ref.watch(eligibleAchievementsProvider).value ?? const [];
    return ref
        .watch(achievementProgressProvider)
        .when(
          loading: () =>
              const _AboveNav(child: _Loading('Loading your progress…')),
          error: (error, _) => _AboveNav(
            child: ErrorRetryView(
              error: error,
              onRetry: () => ref.invalidate(achievementProgressProvider),
            ),
          ),
          data: (progress) {
            final items = inProgressAchievements(
              progress,
              earnedIds: {for (final e in earned) e.achievement.id},
              eligibleIds: {for (final e in eligible) e.achievementId},
            );
            if (items.isEmpty) {
              return const _AboveNav(
                child: _Empty('Nothing in progress right now.'),
              );
            }
            return ListView(
              shrinkWrap: shrink,
              physics: shrink ? const NeverScrollableScrollPhysics() : null,
              padding: _listPadding(context),
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: MuSpacing.space3),
                  child: Text(
                    '${items.length} IN PROGRESS',
                    style: context.mu.text.eyebrow,
                  ),
                ),
                for (final item in items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: MuSpacing.space3),
                    child: _ProgressCard(
                      item: item,
                      meta: catalog[item.achievementId],
                      iconUrl: _resolveMediaUrl(
                        ref,
                        catalog[item.achievementId]?.rawIconPath,
                      ),
                      showProgress: true,
                    ),
                  ),
              ],
            );
          },
        );
  }
}

String _number(num n) => n == n.roundToDouble() ? '${n.toInt()}' : '$n';

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({
    required this.item,
    this.meta,
    this.iconUrl,
    this.action,
    this.onTap,
    this.showProgress = false,
  });

  final AchievementProgress item;
  final Achievement? meta;
  final String? iconUrl;
  final Widget? action;
  final VoidCallback? onTap;
  final bool showProgress;

  @override
  Widget build(BuildContext context) {
    final current = item.current;
    final required = item.required;
    final description = meta?.description;
    final reasonLabel = _metricLabel(item.reason);
    return _Card(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _AchievementIcon(iconUrl: iconUrl),
              const SizedBox(width: MuSpacing.space3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.name, style: context.mu.text.bodyStrong),
                    if (description != null && description.isNotEmpty)
                      Text(description, style: context.mu.text.caption),
                  ],
                ),
              ),
              if (action != null) ...[
                const SizedBox(width: MuSpacing.space2),
                action!,
              ],
            ],
          ),
          if (showProgress) ...[
            const SizedBox(height: MuSpacing.space3),
            _Track(value: (item.percentage ?? 0) / 100),
            const SizedBox(height: MuSpacing.space1),
            Text(
              current != null && required != null
                  ? '${_number(current)} / ${_number(required)}'
                  : reasonLabel,
              style: context.mu.text.caption.copyWith(
                color: context.mu.colors.ink2,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _AchievementIcon extends StatelessWidget {
  const _AchievementIcon({this.iconUrl, this.size = 44});

  final String? iconUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    final fallback = Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: context.mu.colors.volt,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Icon(
        LucideIcons.award,
        color: context.mu.colors.onVolt,
        size: size * 0.5,
      ),
    );
    final url = iconUrl?.trim() ?? '';
    if (url.isEmpty) return fallback;
    return Container(
      height: size,
      width: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: context.mu.colors.surfaceSunk,
        shape: BoxShape.circle,
      ),
      child: CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.cover,
        placeholder: (_, _) => fallback,
        errorWidget: (_, _, _) => fallback,
      ),
    );
  }
}

/// A surface card for one achievement.
class _Card extends StatelessWidget {
  const _Card({required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    if (onTap == null) {
      return Container(
        padding: const EdgeInsets.all(MuSpacing.space4),
        decoration: BoxDecoration(
          color: context.mu.colors.surface,
          borderRadius: BorderRadius.circular(MuRadii.card),
        ),
        child: child,
      );
    }
    return Material(
      color: context.mu.colors.surface,
      borderRadius: BorderRadius.circular(MuRadii.card),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(MuSpacing.space4),
          child: child,
        ),
      ),
    );
  }
}

/// Progress toward an achievement.
class _Track extends StatelessWidget {
  const _Track({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(MuRadii.round),
    child: SizedBox(
      height: 8,
      child: Stack(
        children: [
          Positioned.fill(
            child: ColoredBox(color: context.mu.colors.surfaceSunk),
          ),
          FractionallySizedBox(
            // Grow from the start edge (the default centres the bar).
            alignment: AlignmentDirectional.centerStart,
            widthFactor: value.clamp(0.0, 1.0),
            child: ColoredBox(color: context.mu.colors.cobalt),
          ),
        ],
      ),
    ),
  );
}

class _AchievementCard extends StatelessWidget {
  const _AchievementCard({
    required this.achievement,
    required this.muid,
    required this.userName,
    required this.isOwnProfile,
    this.iconUrl,
    this.userEmail,
  });

  final UserAchievement achievement;
  final String? iconUrl;
  final String muid;
  final String userName;
  final String? userEmail;
  final bool isOwnProfile;

  @override
  Widget build(BuildContext context) {
    final data = achievement.achievement;
    final vcUrl = achievement.vcUrl?.trim() ?? '';
    final isQseverseLinked = data.hasVcTemplate;
    final canView = achievement.isIssued && vcUrl.isNotEmpty;
    final canIssue =
        FeatureFlags.vcIssuance && isOwnProfile && isQseverseLinked && !canView;

    void openVc() => unawaited(
      IssueVcSheet.show(
        context,
        achievement: achievement,
        muid: muid,
        userName: userName,
        userEmail: userEmail,
      ),
    );

    void openDetails() => unawaited(
      _AchievementDetailSheet.show(
        context,
        name: data.achievementName,
        description: data.description,
        iconUrl: iconUrl,
        tags: data.tags,
      ),
    );

    return _Card(
      onTap: (canView || canIssue) ? openVc : openDetails,
      child: Row(
        children: [
          _AchievementIcon(iconUrl: iconUrl),
          const SizedBox(width: MuSpacing.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.achievementName, style: context.mu.text.bodyStrong),
                if (data.description != null && data.description!.isNotEmpty)
                  Text(data.description!, style: context.mu.text.caption),
              ],
            ),
          ),
          if (canView || canIssue) ...[
            const SizedBox(width: MuSpacing.space2),
            MuButton(
              label: canView ? 'View' : 'Issue',
              variant: MuButtonVariant.ghost,
              size: MuButtonSize.small,
              onPressed: openVc,
            ),
          ],
        ],
      ),
    );
  }
}

class _AchievementDetailSheet extends StatefulWidget {
  const _AchievementDetailSheet({
    required this.name,
    this.description,
    this.iconUrl,
    this.tags = const [],
    this.actionLabel,
    this.onAction,
  });

  final String name;
  final String? description;
  final String? iconUrl;
  final List<String> tags;
  final String? actionLabel;
  final Future<void> Function(BuildContext sheetContext)? onAction;

  static Future<void> show(
    BuildContext context, {
    required String name,
    String? description,
    String? iconUrl,
    List<String> tags = const [],
    String? actionLabel,
    Future<void> Function(BuildContext sheetContext)? onAction,
  }) => showMuSheet<void>(
    context,
    builder: (_) => _AchievementDetailSheet(
      name: name,
      description: description,
      iconUrl: iconUrl,
      tags: tags,
      actionLabel: actionLabel,
      onAction: onAction,
    ),
  );

  @override
  State<_AchievementDetailSheet> createState() =>
      _AchievementDetailSheetState();
}

class _AchievementDetailSheetState extends State<_AchievementDetailSheet> {
  bool _busy = false;

  Future<void> _handleAction() async {
    final action = widget.onAction;
    if (action == null || _busy) return;
    setState(() => _busy = true);
    try {
      await action(context);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final desc = widget.description?.trim() ?? '';
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        MuSpacing.space5,
        0,
        MuSpacing.space5,
        MuSpacing.space5,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(child: _AchievementIcon(iconUrl: widget.iconUrl, size: 72)),
          const SizedBox(height: MuSpacing.space4),
          Semantics(
            header: true,
            child: Text(
              widget.name,
              textAlign: TextAlign.center,
              style: mu.text.title2,
            ),
          ),
          const SizedBox(height: MuSpacing.space2),
          Text(
            desc.isNotEmpty
                ? desc
                : "This achievement doesn't have a description yet.",
            textAlign: TextAlign.center,
            style: mu.text.body.copyWith(color: c.ink2),
          ),
          if (widget.tags.isNotEmpty) ...[
            const SizedBox(height: MuSpacing.space4),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: MuSpacing.space2,
              runSpacing: MuSpacing.space2,
              children: [for (final tag in widget.tags) MuPill(tag)],
            ),
          ],
          if (widget.actionLabel != null && widget.onAction != null) ...[
            const SizedBox(height: MuSpacing.space5),
            MuButton(
              label: widget.actionLabel!,
              block: true,
              loading: _busy,
              onPressed: _handleAction,
            ),
          ],
        ],
      ),
    );
  }
}
