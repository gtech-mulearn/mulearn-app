import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/missing_item.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/reload_in_workspace.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/first_line.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_day_state.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_days.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheets_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/why_read_only.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/opens_forms.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/timesheet_labels.dart';

/// The intern's daily timesheets: what can be logged now, a calendar of the
/// month with its logged and missed days, and what was logged in it. A
/// logged day opens its timesheet, one that is still open the form, and one
/// of leave the request.
class InternTimesheetsScreen extends ConsumerStatefulWidget {
  const InternTimesheetsScreen({super.key});

  @override
  ConsumerState<InternTimesheetsScreen> createState() =>
      _InternTimesheetsScreenState();
}

class _InternTimesheetsScreenState extends ConsumerState<InternTimesheetsScreen>
    with
        HidesOutdated<InternTimesheetsScreen>,
        OpensForms<InternTimesheetsScreen> {
  /// The month on show, by its first day; null is the one it is now.
  DateTime? _month;

  TimesheetActions get _timesheets =>
      ref.read(timesheetActionsProvider.notifier);

  @override
  void initState() {
    super.initState();
    // A form that was opened by a link leads here once it has saved.
    final month = firstOfMonth(ref.read(indiaTodayProvider));
    hideIfReloaded(monthTimesheetsProvider(month));
    hideIfReloaded(timesheetDaysProvider);
  }

  /// Loads all of the page again, which shows [month].
  Future<void> _reload(DateTime month) => reloadInWorkspace(ref, () {
    _timesheets.reload();
    ref.invalidate(internOverviewProvider);
    return Future.wait([
      ref.read(monthTimesheetsProvider(month).future),
      ref.read(timesheetDaysProvider.future),
    ]);
  });

  /// Opens the form for [day], and shows the day that was logged there.
  Future<void> _log(DateTime day) async {
    // The form starts from what can be logged by now.
    _timesheets.reload();
    final months = TimesheetDays.openMonths(ref.read(indiaTodayProvider));
    final logged = await openForm<DateTime>(
      RoutePaths.internTimesheetLogPath(isoDay(day)),
      changing: [
        for (final month in months) monthTimesheetsProvider(month),
        timesheetDaysProvider,
      ],
    );
    if (logged == null || !mounted) return;
    final month = firstOfMonth(logged);
    final isNow = month == firstOfMonth(ref.read(indiaTodayProvider));
    setState(() => _month = isNow ? null : month);
  }

  /// Opens [sheet]'s page, which loads it fresh. When it says something else
  /// afterwards, the month loads again, too.
  Future<void> _open(InternTimesheet sheet) async {
    final month = monthTimesheetsProvider(firstOfMonth(sheet.day));
    final before = ref.read(month);
    final page = ref.listenManual(internTimesheetProvider(sheet.id), (_, _) {});
    await context.push<void>(RoutePaths.internTimesheetPath(sheet.id));
    if (!mounted) return;
    final now = page.read();
    page.close();
    if (!now.isMissing) {
      // What it says now isn't known. After a change the month loads again,
      // too.
      if (now.isLoading || now.hasError) {
        return hideIfReloaded(month, since: before);
      }
      if (now.value == sheet) return;
    }
    ref.invalidate(month);
    hideOutdated(month);
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final today = ref.watch(indiaTodayProvider);
    final month = _month ?? firstOfMonth(today);
    final sheets = watchUpToDate(monthTimesheetsProvider(month));
    final loadedDays = watchUpToDate(timesheetDaysProvider);
    final days = loadedDays.value;
    final open = days?.open ?? const <DateTime>[];
    return MuWorkspacePage(
      title: 'Timesheets',
      bottom: open.isEmpty
          ? null
          : MuButton(
              label: open.first == today ? 'Log today' : 'Log yesterday',
              icon: LucideIcons.plus,
              block: true,
              onPressed: () => unawaited(_log(open.first)),
            ),
      body: MuRefresh(
        onRefresh: () => _reload(month),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: muListPadding,
          children: [
            loadedDays.when(
              skipError: true,
              skipLoadingOnReload: true,
              // Keeps the line's place.
              loading: () => Text('', style: mu.text.body),
              // The month below says it, unless it did load.
              error: (error, _) => sheets.hasValue
                  ? MuRetryLine(
                      ApiException.messageFor(error),
                      onRetry: () => _reload(month).ignore(),
                    )
                  : const SizedBox.shrink(),
              data: (days) => Text(
                timesheetStanding(
                  days,
                  readOnly: ref.watch(whyReadOnlyProvider),
                ),
                style: mu.text.body.copyWith(color: mu.colors.ink2),
              ),
            ),
            const SizedBox(height: MuSpacing.space3),
            _Calendar(
              month: month,
              today: today,
              days: days,
              sheets: sheets.value,
              onMonth: (month) => setState(() => _month = month),
              onOpen: (sheet) => unawaited(_open(sheet)),
              onLog: (day) => unawaited(_log(day)),
              onLeave: (leave) =>
                  unawaited(context.push(RoutePaths.internLeavePath(leave.id))),
            ),
            const MuSectionEyebrow('Logged'),
            sheets.when(
              skipError: true,
              skipLoadingOnReload: true,
              loading: () => const SizedBox(
                height: 96,
                child: Center(child: MuDotsLoader()),
              ),
              error: (error, _) => MuRetryLine(
                ApiException.messageFor(error),
                onRetry: () => _reload(month).ignore(),
              ),
              data: (sheets) => sheets.isEmpty
                  ? MuEmptyLine('Nothing in ${formatMonth(month)}.')
                  : _Month(sheets, onOpen: (sheet) => unawaited(_open(sheet))),
            ),
          ],
        ),
      ),
    );
  }
}

/// The month as a calendar. Its days are plain while it isn't known what
/// was logged.
class _Calendar extends StatelessWidget {
  const _Calendar({
    required this.month,
    required this.today,
    required this.days,
    required this.sheets,
    required this.onMonth,
    required this.onOpen,
    required this.onLog,
    required this.onLeave,
  });

  final DateTime month;
  final DateTime today;

  /// Null while it isn't known.
  final TimesheetDays? days;

  /// Those of [month]; null while they aren't known.
  final List<InternTimesheet>? sheets;
  final ValueChanged<DateTime> onMonth;
  final ValueChanged<InternTimesheet> onOpen;
  final ValueChanged<DateTime> onLog;
  final ValueChanged<InternLeave> onLeave;

  static const _plain = (mark: MuDayMark.plain, meaning: null, onTap: null);

  MuCalendarDay _dayOf(DateTime day) {
    final sheets = this.sheets;
    if (sheets == null) return _plain;
    final sheet = sheets.where((sheet) => sheet.day == day).firstOrNull;
    if (sheet != null) {
      return (
        mark: MuDayMark.done,
        meaning: 'logged, ${hoursLabel(sheet.hours)}',
        onTap: () => onOpen(sheet),
      );
    }
    return switch (days?.stateOf(day, isLogged: false)) {
      TimesheetDayState.open => (
        mark: MuDayMark.open,
        meaning: 'can be logged',
        onTap: () => onLog(day),
      ),
      TimesheetDayState.onLeave => (
        mark: MuDayMark.off,
        meaning: 'on leave',
        onTap: switch (days?.leaveOn(day)) {
          final leave? => () => onLeave(leave),
          null => null,
        },
      ),
      TimesheetDayState.missed => (
        mark: MuDayMark.missed,
        meaning: 'missed',
        onTap: null,
      ),
      _ => _plain,
    };
  }

  @override
  Widget build(BuildContext context) {
    final added = days?.addedOn;
    return MuMonthCalendar(
      month: month,
      today: today,
      // On the day someone is added, they can log the day before.
      first: added == null ? null : addDays(added, -1),
      last: today,
      onMonth: onMonth,
      dayOf: _dayOf,
      legend: const {
        MuDayMark.done: 'Logged',
        MuDayMark.open: 'Can be logged',
        MuDayMark.missed: 'Missed',
        MuDayMark.off: 'On leave',
      },
    );
  }
}

/// What was logged in a month: how much, and each day.
class _Month extends StatelessWidget {
  const _Month(this.sheets, {required this.onOpen});

  final List<InternTimesheet> sheets;
  final ValueChanged<InternTimesheet> onOpen;

  @override
  Widget build(BuildContext context) {
    final hours = sheets.fold<double>(0, (sum, sheet) => sum + sheet.hours);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '${countOf(sheets.length, 'day')}, ${hoursLabel(hours)}',
          style: context.mu.text.caption,
        ),
        const SizedBox(height: MuSpacing.space2),
        MuFeedGroup(
          children: [
            for (final (i, sheet) in sheets.indexed)
              MuFeedRow(
                leading: sheet.reviewNote == null
                    ? const MuFeedIcon(
                        LucideIcons.clipboardCheck,
                        tone: MuFeedTone.done,
                      )
                    : const MuFeedIcon(
                        LucideIcons.messageSquare,
                        tone: MuFeedTone.event,
                      ),
                subject: formatDay(sheet.day),
                body: firstLine(sheet.description, max: 90),
                time: [
                  hoursLabel(sheet.hours),
                  if (sheet.tasks.isNotEmpty)
                    countOf(sheet.tasks.length, 'task'),
                  if (sheet.reviewNote != null) 'With a note',
                  if (!sheet.isCurrentTeam) ?sheet.team?.name,
                ].join(' · '),
                divider: i < sheets.length - 1,
                onTap: () => onOpen(sheet),
              ),
          ],
        ),
      ],
    );
  }
}
