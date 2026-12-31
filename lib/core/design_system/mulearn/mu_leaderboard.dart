import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart' show OrdinalSortKey;
import 'package:mulearn_app/core/design_system/foundation/mu_avatar.dart';
import 'package:mulearn_app/core/design_system/foundation/mu_keep_words.dart';
import 'package:mulearn_app/core/design_system/input/mu_focus_ring.dart';
import 'package:mulearn_app/core/design_system/theme/mu_theme.dart';
import 'package:mulearn_app/core/design_system/tokens/mu_tokens.g.dart';

/// Someone on the leaderboard.
class MuRankEntry {
  /// An entry: name, karma, and where they're from.
  const MuRankEntry({
    required this.name,
    required this.karma,
    this.subtitle,
    this.photoUrl,
  });

  /// Full name.
  final String name;

  /// Total karma in the board's period.
  final int karma;

  /// Campus or institution.
  final String? subtitle;

  /// Photo.
  final String? photoUrl;

  /// The name as the board shows it: the viewer's own says so.
  String _shownName({required bool isMe}) => isMe ? 'You · $name' : name;

  /// What a screen reader says for this entry at [rank].
  String _spoken(int rank, {required bool isMe}) => [
    'Rank $rank',
    _shownName(isMe: isMe),
    ?subtitle,
    '${muGrouped(karma)} karma',
  ].join(', ');
}

/// "12,480".
String muGrouped(int n) {
  final s = n.abs().toString();
  final b = StringBuffer(n < 0 ? '-' : '');
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
    b.write(s[i]);
  }
  return b.toString();
}

/// A podium place's block: round on top, nearly square at its foot.
const _placeCorners = BorderRadius.vertical(
  top: Radius.circular(20),
  bottom: Radius.circular(6),
);

/// The top three on podium blocks (2 · 1 · 3) with giant rank numerals:
/// #1 volt, #2 cobalt, #3 night.
class MuPodium extends StatelessWidget {
  /// A podium of exactly three [top] entries in rank order.
  const MuPodium({required this.top, this.myRank, this.onOpen, super.key});

  /// Ranks 1, 2, 3.
  final List<MuRankEntry> top;

  /// The viewer's own rank, if it is known.
  final int? myRank;

  /// Opens a person.
  final ValueChanged<MuRankEntry>? onOpen;

  @override
  Widget build(BuildContext context) {
    assert(top.length == 3, 'a podium has three places');
    final mu = context.mu;
    final c = mu.colors;
    Widget place(int rank, int flex, double height, Color fill, Color fg) {
      final e = top[rank - 1];
      final isMe = rank == myRank;
      final open = onOpen;
      final press = open == null ? null : () => open(e);
      return Expanded(
        flex: flex,
        child: Semantics(
          container: true,
          button: press != null,
          label: e._spoken(rank, isMe: isMe),
          // The first is read first, although it stands in the middle.
          sortKey: OrdinalSortKey(rank.toDouble()),
          excludeSemantics: true,
          // Excluding the detector's semantics drops its tap, so the place
          // takes it here for screen readers. Tab reaches each place and
          // Enter or Space opens it; the ring runs round the face, the name
          // and the block.
          onTap: press,
          child: MuFocusRing(
            onActivate: press,
            enabled: press != null,
            outside: true,
            borderRadius: _placeCorners,
            child: GestureDetector(
              onTap: press,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  MuAvatar(
                    name: e.name,
                    url: e.photoUrl,
                    size: MuSizes.avatarMd,
                  ),
                  const SizedBox(height: 6),
                  MuKeepWords(
                    child: Text(
                      e._shownName(isMe: isMe),
                      style: mu.text.label,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Text(
                    muGrouped(e.karma),
                    style: mu.text.codeSm.copyWith(color: c.ink3),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    height: height,
                    width: double.infinity,
                    alignment: Alignment.topCenter,
                    padding: const EdgeInsets.only(top: 10),
                    decoration: BoxDecoration(
                      color: fill,
                      borderRadius: _placeCorners,
                    ),
                    child: Text(
                      '$rank',
                      // As large as its block, which doesn't grow with the
                      // text.
                      textScaler: TextScaler.noScaling,
                      style: mu.text.poster.copyWith(
                        fontSize: 54,
                        height: 1,
                        color: fg,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        place(2, 100, 112, c.cobalt, c.onCobalt),
        const SizedBox(width: MuSpacing.space2),
        place(1, 115, 150, c.volt, c.onVolt),
        const SizedBox(width: MuSpacing.space2),
        place(3, 100, 88, c.night, c.onNight),
      ],
    );
  }
}

/// A leaderboard row with a karma bar scaled to the board's #1, so the gap
/// is visible, not just stated. The viewer's own row is tinted.
class MuRankRow extends StatelessWidget {
  /// A row at [rank]; [maxKarma] is #1's karma.
  const MuRankRow({
    required this.rank,
    required this.entry,
    required this.maxKarma,
    this.isMe = false,
    this.onTap,
    super.key,
  });

  /// Position.
  final int rank;

  /// Who.
  final MuRankEntry entry;

  /// The board's top karma (bar scale).
  final int maxKarma;

  /// The viewer's own row.
  final bool isMe;

  /// Opens the person.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final share = maxKarma <= 0
        ? 0.0
        : (entry.karma / maxKarma).clamp(0.0, 1.0);
    final row = Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMe ? MuSpacing.space4 : 0,
        vertical: MuSpacing.space3,
      ),
      decoration: isMe
          ? BoxDecoration(
              color: c.cobaltTint,
              borderRadius: BorderRadius.circular(14),
            )
          : null,
      child: Row(
        children: [
          SizedBox(
            width: 34,
            child: MuKeepWords(
              child: Text(
                '$rank',
                style: mu.text.title3.copyWith(
                  fontSize: 18,
                  color: isMe ? c.cobaltText : c.ink3,
                ),
              ),
            ),
          ),
          MuAvatar(
            name: entry.name,
            url: entry.photoUrl,
            size: MuSizes.avatarMd,
            ring: false,
          ),
          const SizedBox(width: MuSpacing.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Names wrap: none is ever cut off or split.
                    Expanded(
                      child: MuKeepWords(
                        child: Text(
                          entry._shownName(isMe: isMe),
                          style: mu.text.bodyStrong,
                        ),
                      ),
                    ),
                    const SizedBox(width: MuSpacing.space2),
                    Text(
                      muGrouped(entry.karma),
                      style: mu.text.code.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                if (entry.subtitle != null)
                  Text(entry.subtitle!, style: mu.text.caption),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: SizedBox(
                    height: 4,
                    // Expand, so the fill gets the bar's 4 px height (a
                    // loose stack sizes a childless ColoredBox to 0).
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Positioned.fill(
                          child: ColoredBox(color: c.surfaceSunk),
                        ),
                        FractionallySizedBox(
                          // Grow from the start edge (the default centres the bar).
                          alignment: AlignmentDirectional.centerStart,
                          widthFactor: share,
                          child: ColoredBox(color: c.cobalt),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    return Semantics(
      container: true,
      button: onTap != null,
      label: entry._spoken(rank, isMe: isMe),
      excludeSemantics: true,
      // Excluding the detector's semantics drops its tap, so the row takes
      // it here for screen readers. Tab reaches the row and Enter or Space
      // opens it; the ring hugs the row, round like your own row's tint.
      onTap: onTap,
      child: MuFocusRing(
        onActivate: onTap,
        enabled: onTap != null,
        outside: true,
        radius: 14,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: row,
        ),
      ),
    );
  }
}
