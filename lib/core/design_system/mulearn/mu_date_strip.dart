import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mulearn_app/core/design_system/input/mu_focus_ring.dart';
import 'package:mulearn_app/core/design_system/theme/mu_theme.dart';
import 'package:mulearn_app/core/design_system/tokens/mu_tokens.g.dart';

const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _weekdaysLong = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];
const _monthsLong = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// The Monday of [d]'s week.
DateTime muWeekStart(DateTime d) =>
    DateTime(d.year, d.month, d.day - (d.weekday - 1));

// Days are counted on the calendar, not in elapsed time: a week with a clock
// change is an hour short or long.
DateTime _plusDays(DateTime d, int days) =>
    DateTime(d.year, d.month, d.day + days);

int _daysBetween(DateTime from, DateTime to) => DateTime.utc(
  to.year,
  to.month,
  to.day,
).difference(DateTime.utc(from.year, from.month, from.day)).inDays;

/// Seven days as tall stadium cells (artifact DateStrip): weekday over the
/// date, a dot under it for days with something on ([counts]); the selected day in
/// `night` with a 1.5px `ink-2` outline (in dark, `night` alone barely lifts
/// off the page) and a volt dot; past days faded. Swipe sideways a week at a
/// time; [onWeekChanged] reports the Monday now showing.
///
/// From a keyboard, Tab reaches each day shown and Enter or Space picks it.
/// The arrow keys step a day, into the next or last week at its ends, and
/// Page Down and Page Up turn the week and keep the weekday.
class MuDateStrip extends StatefulWidget {
  /// A strip around [selected].
  const MuDateStrip({
    required this.selected,
    required this.onSelect,
    this.counts = const {},
    this.onWeekChanged,
    super.key,
  });

  /// The chosen day.
  final DateTime selected;

  final ValueChanged<DateTime> onSelect;

  /// How many things happen on each day (keyed by date, time ignored).
  final Map<DateTime, int> counts;

  final ValueChanged<DateTime>? onWeekChanged;

  @override
  State<MuDateStrip> createState() => _MuDateStripState();
}

class _MuDateStripState extends State<MuDateStrip> {
  static const _origin = 5000;
  late final DateTime _anchor = muWeekStart(widget.selected);
  late final PageController _pages = PageController(initialPage: _origin);

  // Hears the keys pressed on a day; never a stop itself.
  final FocusNode _strip = FocusNode(
    debugLabel: 'MuDateStrip',
    canRequestFocus: false,
    skipTraversal: true,
  );

  DateTime _weekAt(int page) => _plusDays(_anchor, 7 * (page - _origin));

  int _pageOf(DateTime day) =>
      _origin + _daysBetween(_anchor, muWeekStart(day)) ~/ 7;

  // Turns to [page]. A key press turns even mid-turn ([evenMidTurn]), so a
  // reversed key turns back; a new selection doesn't fight a swipe that is
  // already landing on its week.
  void _showPage(int page, {required bool evenMidTurn}) {
    if (!_pages.hasClients) return;
    final at = _pages.page ?? _origin.toDouble();
    if (evenMidTurn ? at == page : at.round() == page) return;
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduce) {
      _pages.jumpToPage(page);
    } else {
      _pages.animateToPage(
        page,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    }
  }

  // The day the keyboard is on, if it's on this strip.
  DateTime? _keyboardDay() {
    final on = FocusManager.instance.primaryFocus;
    if (on == null || !on.ancestors.contains(_strip)) return null;
    return on.context?.findAncestorWidgetOfExactType<_Day>()?.day;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    final keys = HardwareKeyboard.instance;
    if (keys.isShiftPressed ||
        keys.isControlPressed ||
        keys.isAltPressed ||
        keys.isMetaPressed) {
      return KeyEventResult.ignored;
    }
    final from = _keyboardDay();
    if (from == null) return KeyEventResult.ignored;
    final forward = Directionality.of(context) == TextDirection.ltr ? 1 : -1;
    final step = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowRight => forward,
      LogicalKeyboardKey.arrowLeft => -forward,
      LogicalKeyboardKey.pageDown => 7,
      LogicalKeyboardKey.pageUp => -7,
      _ => 0,
    };
    if (step == 0) return KeyEventResult.ignored;
    final to = DateTime(from.year, from.month, from.day + step);
    _showPage(_pageOf(to), evenMidTurn: true);
    _focusWhenBuilt(to, ++_asked);
    return KeyEventResult.handled;
  }

  // Counts the keyboard's requests, so a newer one replaces an older.
  int _asked = 0;

  // Whether the keyboard has gone on somewhere else. While its day is
  // scrolled away it falls back to a scope, which isn't leaving.
  bool get _movedOn {
    final now = FocusManager.instance.primaryFocus;
    return now != null &&
        now is! FocusScopeNode &&
        !now.ancestors.contains(_strip);
  }

  // Puts the keyboard on [day] once its week has been built, unless a newer
  // request has replaced this one or the keyboard has moved on.
  void _focusWhenBuilt(DateTime day, int ask, [int tries = 30]) {
    if (ask != _asked || _movedOn) return;
    for (final node in _strip.descendants) {
      final shown = node.context?.findAncestorWidgetOfExactType<_Day>()?.day;
      if (shown == day && node.canRequestFocus) {
        node.requestFocus();
        return;
      }
    }
    if (tries == 0) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusWhenBuilt(day, ask, tries - 1);
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  @override
  void didUpdateWidget(MuDateStrip old) {
    super.didUpdateWidget(old);
    // Jump to the selected day's week when it moves outside the one shown.
    _showPage(_pageOf(widget.selected), evenMidTurn: false);
  }

  @override
  void dispose() {
    _pages.dispose();
    _strip.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _strip,
      includeSemantics: false,
      onKeyEvent: _onKey,
      child: SizedBox(
        height: 68,
        child: PageView.builder(
          controller: _pages,
          onPageChanged: (p) => widget.onWeekChanged?.call(_weekAt(p)),
          itemBuilder: (context, page) {
            final start = _weekAt(page);
            // Stretch: each cell takes the strip's full height, so the dot
            // under the date has room.
            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < 7; i++) ...[
                  if (i > 0) const SizedBox(width: 6),
                  Expanded(child: _cell(context, _plusDays(start, i))),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _cell(BuildContext context, DateTime day) {
    final mu = context.mu;
    final c = mu.colors;
    final today = _day(DateTime.now());
    final on = _day(widget.selected) == day;
    final past = day.isBefore(today);
    final count = widget.counts[day] ?? 0;
    final label = [
      '${_weekdaysLong[day.weekday - 1]} ${day.day} ${_monthsLong[day.month - 1]}',
      if (day == today) 'today',
      if (count == 1) '1 item' else if (count > 1) '$count items',
    ].join(', ');

    void pick() {
      HapticFeedback.selectionClick();
      widget.onSelect(day);
    }

    return _Day(
      day: day,
      child: Semantics(
        button: true,
        selected: on,
        label: label,
        excludeSemantics: true,
        // Excluding the detector's semantics drops its tap, so the day takes
        // it here for screen readers. Tab reaches each day of the week shown
        // and Enter or Space picks it; the ring sits inside the day, which
        // fills the strip's clipped height.
        onTap: pick,
        child: MuFocusRing(
          onActivate: pick,
          inside: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: pick,
            child: Opacity(
              opacity: past && !on ? 0.55 : 1,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                decoration: BoxDecoration(
                  color: on ? c.night : null,
                  borderRadius: BorderRadius.circular(MuRadii.round),
                  border: on
                      ? Border.all(color: c.ink2, width: 1.5)
                      : Border.all(color: c.lineStrong),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Under the date, clear of the weekday.
                    if (count > 0)
                      Positioned(
                        bottom: 8,
                        child: Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: on ? c.volt : c.ink,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    // Lifted a little so the dot below has room.
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _weekdays[day.weekday - 1],
                            style: mu.text.caption.copyWith(
                              color: on ? c.onNight2 : c.ink3,
                            ),
                          ),
                          Text(
                            '${day.day}',
                            style: mu.text.title3.copyWith(
                              fontSize: 15,
                              color: on ? c.onNight : c.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Marks which day a cell is, so the keyboard can find it.
class _Day extends StatelessWidget {
  const _Day({required this.day, required this.child});

  final DateTime day;
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}
