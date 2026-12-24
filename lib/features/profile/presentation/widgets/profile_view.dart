import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_profile.dart';
import 'package:mulearn_app/features/profile/presentation/providers/editable_profile_controller.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/achievements_tab.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/edit_profile_sheet.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/profile_header.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/profile_karma_tab.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/profile_sheet.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/share_profile_sheet.dart';

enum _Section { karma, achievements }

/// A profile, own or someone else's (artifact: Screen patterns → User
/// profiles): the poster hero, the sheet over it with who they are,
/// then Karma or Achievements under a switch that pins below the status bar.
///
/// One scroll for the whole page: the sections are plain columns, so there
/// are no nested scroll views to overlap or to size by hand.
class ProfileView extends ConsumerStatefulWidget {
  const ProfileView({required this.profile, this.isOwn = true, super.key});

  final UserProfile profile;
  final bool isOwn;

  @override
  ConsumerState<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends ConsumerState<ProfileView>
    with SingleTickerProviderStateMixin {
  _Section _section = _Section.karma;
  final _heroKey = GlobalKey();
  final _topKey = GlobalKey();
  final _nameKey = GlobalKey();

  /// Once the name (or, failing that, the whole hero) reaches the status bar,
  /// a backdrop in the sheet's colour fades in behind it, so neither the
  /// name nor the sheet slides under the clock.
  bool _underStatusBar = false;

  /// The backdrop fading in or out; the status-bar icons follow it.
  late final _backdrop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 180),
  );

  /// Past the hero, the status bar sits on the page's own ground (the
  /// backdrop, then the pinned switch), not on the cobalt hero.
  bool _pastHero = false;

  /// Space above the section switch: section spacing at rest, growing to
  /// the status-bar height as the switch reaches the top and pins.
  double _barPad = MuSpacing.space4;

  @override
  void dispose() {
    _backdrop.dispose();
    super.dispose();
  }

  /// On a scroll, and when the page changes size under a still scroll (a
  /// cover photo loads, the name wraps anew, the phone turns).
  bool _onScroll(ScrollMetrics metrics, int depth, double top) {
    if (depth != 0) return false;
    final hero = _heroKey.currentContext?.size?.height ?? 300;
    // Hero + sheet; past it the pinned section bar paints its own band.
    final both = _topKey.currentContext?.size?.height ?? double.infinity;
    final y = metrics.pixels;
    final pastHero = y > _nameStart(hero) - top;
    final under = pastHero && y < both - top;
    // Where the switch sits relative to the screen top, before it pins.
    final switchTop = both - y;
    // The status bar can be shorter than the resting space (split screen,
    // or no inset at all): the resting space is then the most it needs.
    final double most = math.max(top, MuSpacing.space4);
    final pad = (top - switchTop.clamp(0.0, top)).clamp(MuSpacing.space4, most);
    if (under != _underStatusBar ||
        pastHero != _pastHero ||
        (pad - _barPad).abs() > 0.5) {
      if (under != _underStatusBar) {
        under ? _backdrop.forward() : _backdrop.reverse();
      }
      setState(() {
        _underStatusBar = under;
        _pastHero = pastHero;
        _barPad = pad;
      });
    }
    // Past the hero only the sheet is under the clock, and the backdrop is
    // its colour: it is there at once. Fading in from nothing would leave
    // the icons white on the sheet for half the fade (after a fling, or on
    // the way back up from the pinned band).
    if (under && y >= hero && _backdrop.value < 1) _backdrop.value = 1;
    return false;
  }

  /// How far down the hero the name starts; the hero's height if unknown.
  double _nameStart(double hero) {
    final name = _nameKey.currentContext?.findRenderObject();
    final box = _heroKey.currentContext?.findRenderObject();
    if (name is! RenderBox || box is! RenderBox || !name.attached) return hero;
    return name.localToGlobal(Offset.zero, ancestor: box).dy;
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile;
    final isOwn = widget.isOwn;
    final top = MediaQuery.paddingOf(context).top;
    final email = isOwn
        ? ref.watch(editableProfileControllerProvider).value?.email
        : null;

    return ListenableBuilder(
      listenable: _backdrop,
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        // White status-bar icons over the cobalt hero and on a dark page;
        // dark ones once a light page's ground is behind them: the backdrop
        // past its midway, or the pinned band past the sheet.
        value:
            !context.mu.isDark &&
                (_backdrop.value > 0.5 || (_pastHero && !_underStatusBar))
            ? SystemUiOverlayStyle.dark
            : SystemUiOverlayStyle.light,
        child: child!,
      ),
      child: Stack(
        children: [
          NotificationListener<ScrollMetricsNotification>(
            onNotification: (n) => _onScroll(n.metrics, n.depth, top),
            child: NotificationListener<ScrollNotification>(
              onNotification: (n) => _onScroll(n.metrics, n.depth, top),
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      key: _topKey,
                      children: [
                        ProfileHeader(
                          key: _heroKey,
                          nameKey: _nameKey,
                          profile: profile,
                          isOwn: isOwn,
                          onEdit: isOwn
                              ? () => EditProfileSheet.show(context, profile)
                              : null,
                          onShare: isOwn
                              ? () => ShareProfileSheet.show(context, profile)
                              : null,
                        ),
                        // The sheet overlaps the hero: its rounded top is drawn up into
                        // the hero's bottom padding, so nothing leaves a gap below.
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              top: -ProfileHeader.sheetOverlap,
                              left: 0,
                              right: 0,
                              height: ProfileHeader.sheetOverlap + 1,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: ProfileSheet.colorOf(context),
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(MuRadii.panel),
                                  ),
                                ),
                              ),
                            ),
                            ProfileSheet(
                              profile: profile,
                              isOwn: isOwn,
                              onKarma: () =>
                                  setState(() => _section = _Section.karma),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: _SectionBar(
                      color: context.mu.colors.chalk,
                      top: _barPad,
                      selected: _section,
                      onChanged: (s) => setState(() => _section = s),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: switch (_section) {
                      _Section.karma => ProfileKarmaTab(
                        profile: profile,
                        publicMuid: isOwn ? null : profile.muid,
                      ),
                      _Section.achievements => AchievementsTab(
                        muid: profile.muid,
                        userName: profile.fullName,
                        userEmail: (email?.isEmpty ?? true) ? null : email,
                        isOwnProfile: isOwn,
                        scrollable: false,
                      ),
                    },
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: top,
            child: IgnorePointer(
              child: FadeTransition(
                key: const Key('profile-status-backdrop'),
                opacity: _backdrop,
                child: ColoredBox(color: ProfileSheet.colorOf(context)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The Karma | Achievements switch. [top] is the band above it: section
/// spacing at rest, the status-bar height once pinned, so it paints over
/// the status bar instead of letting the sheet show through.
class _SectionBar extends SliverPersistentHeaderDelegate {
  _SectionBar({
    required this.color,
    required this.top,
    required this.selected,
    required this.onChanged,
  });

  /// Passed in: a pinned header is only redrawn when [shouldRebuild] says so,
  /// so a theme read inside [build] would go stale.
  final Color color;
  final double top;
  final _Section selected;
  final ValueChanged<_Section> onChanged;

  static const double _bar = 64;

  @override
  double get minExtent => _bar + top;

  @override
  double get maxExtent => _bar + top;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return ColoredBox(
      color: color,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          MuSpacing.space5,
          top + MuSpacing.space2,
          MuSpacing.space5,
          MuSpacing.space2,
        ),
        child: MuSegmented<_Section>(
          values: _Section.values,
          selected: selected,
          label: (s) => s == _Section.karma ? 'Karma' : 'Achievements',
          onChanged: onChanged,
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _SectionBar old) =>
      old.color != color || old.top != top || old.selected != selected;
}
