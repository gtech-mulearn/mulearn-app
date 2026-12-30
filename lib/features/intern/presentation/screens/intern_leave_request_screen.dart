import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/closes_when_done.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/widgets/form_errors.dart';
import 'package:mulearn_app/core/widgets/mu_form_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_request.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';
import 'package:mulearn_app/features/intern/presentation/providers/leave_providers.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/leave_labels.dart';

/// Asks the Lead for leave: its type, the first and the last day, and why.
/// Closes with true once the request is sent.
class InternLeaveRequestScreen extends ConsumerStatefulWidget {
  const InternLeaveRequestScreen({super.key});

  @override
  ConsumerState<InternLeaveRequestScreen> createState() =>
      _InternLeaveRequestScreenState();
}

class _InternLeaveRequestScreenState
    extends ConsumerState<InternLeaveRequestScreen>
    with
        ClosesWhenDone<InternLeaveRequestScreen>,
        FormErrors<InternLeaveRequestScreen> {
  final _reason = TextEditingController();
  LeaveType? _type;
  DateTime? _firstDay;
  DateTime? _lastDay;
  bool _sending = false;

  @override
  List<String> get fields => const [
    LeaveRequest.typeField,
    LeaveRequest.firstDayField,
    LeaveRequest.lastDayField,
    LeaveRequest.daysField,
    LeaveRequest.reasonField,
  ];

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _pickFirstDay() async {
    final today = ref.read(indiaTodayProvider);
    final day = await _pick(_firstDay, LeaveRequest.window(today));
    if (day == null) return;
    final latest = LeaveRequest.latestEnd(day, today);
    _setDays(
      day,
      // Leave is often for one day. An end that is picked already stays, as
      // near as it can.
      _within(_lastDay ?? day, (first: day, last: latest)),
    );
  }

  Future<void> _pickLastDay() async {
    final today = ref.read(indiaTodayProvider);
    final day = await _pick(_lastDay ?? _firstDay, switch (_firstDay) {
      final first? => (
        first: first,
        last: LeaveRequest.latestEnd(first, today),
      ),
      null => LeaveRequest.window(today),
    });
    if (day != null) _setDays(_firstDay, day);
  }

  void _setDays(DateTime? first, DateTime? last) {
    setState(() {
      _firstDay = first;
      _lastDay = last;
    });
    // Each of them is about both.
    const [
      LeaveRequest.firstDayField,
      LeaveRequest.lastDayField,
      LeaveRequest.daysField,
    ].forEach(clearError);
  }

  /// Asks for a day in [range]. Null when none was picked.
  Future<DateTime?> _pick(
    DateTime? day,
    ({DateTime first, DateTime last}) range,
  ) async {
    if (_sending) return null;
    final today = ref.read(indiaTodayProvider);
    final picked = await showDatePicker(
      context: context,
      currentDate: today,
      initialDate: _within(day ?? today, range),
      firstDate: range.first,
      lastDate: range.last,
    );
    return mounted ? picked : null;
  }

  static DateTime _within(
    DateTime day,
    ({DateTime first, DateTime last}) range,
  ) => day.isBefore(range.first)
      ? range.first
      : day.isAfter(range.last)
      ? range.last
      : day;

  Future<void> _send() async {
    // Two taps can land before the button is switched off.
    if (_sending) return;
    final (type, first, last) = (_type, _firstDay, _lastDay);
    final reason = _reason.text.trim();
    final problems = {
      if (type == null) LeaveRequest.typeField: 'Pick a type of leave.',
      if (first == null) LeaveRequest.firstDayField: 'Pick the first day.',
      if (last == null) LeaveRequest.lastDayField: 'Pick the last day.',
      if (reason.isEmpty) LeaveRequest.reasonField: 'Say why you need it.',
    };
    if (type == null || first == null || last == null || problems.isNotEmpty) {
      return showErrors(problems);
    }
    setState(() => _sending = true);
    showErrors(const {});
    try {
      await ref
          .read(leaveActionsProvider.notifier)
          .request(
            LeaveRequest(
              type: type,
              firstDay: first,
              lastDay: last,
              reason: reason,
            ),
          );
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _sending = false);
      return showFailure(error);
    }
    if (!mounted) return;
    MuToast.show(
      context,
      message: 'Leave requested. Your Lead decides on it.',
      type: MuToastType.success,
    );
    closePage(orGoTo: RoutePaths.internLeaves, result: true);
  }

  @override
  Widget build(BuildContext context) {
    final (type, first, last) = (_type, _firstDay, _lastDay);
    return MuFormPage(
      title: 'Request leave',
      submitLabel: 'Request leave',
      onSubmit: () => unawaited(_send()),
      sending: _sending,
      controllers: [_reason],
      dirty: type != null || first != null || last != null,
      fields: [
        MuChipField<LeaveType>(
          key: fieldKey(LeaveRequest.typeField),
          label: 'Type',
          values: LeaveType.values,
          labelOf: leaveTypeLabel,
          selected: type,
          onChanged: _sending
              ? null
              : (type) {
                  setState(() => _type = type);
                  clearError(LeaveRequest.typeField);
                },
          help: type == null ? null : leaveTypeMeaning(type),
          error: errorOf(LeaveRequest.typeField),
        ),
        MuPickField(
          key: fieldKey(LeaveRequest.firstDayField),
          label: 'First day',
          value: first == null ? null : formatFullDay(first),
          placeholder: 'Pick a day',
          icon: LucideIcons.calendar,
          onTap: () => unawaited(_pickFirstDay()),
          error: errorOf(LeaveRequest.firstDayField),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MuPickField(
              key: fieldKey(LeaveRequest.lastDayField),
              label: 'Last day',
              value: last == null ? null : formatFullDay(last),
              placeholder: 'Pick a day',
              icon: LucideIcons.calendar,
              onTap: () => unawaited(_pickLastDay()),
              error: errorOf(LeaveRequest.lastDayField),
            ),
            MuFieldNote(
              key: fieldKey(LeaveRequest.daysField),
              help: first == null || last == null
                  ? 'Up to ${LeaveRequest.maxDays} days in a row.'
                  : countOf(daysBetween(first, last) + 1, 'day'),
              error: errorOf(LeaveRequest.daysField),
            ),
          ],
        ),
        MuTextField(
          key: fieldKey(LeaveRequest.reasonField),
          label: 'Reason',
          controller: _reason,
          help: 'Your Lead reads it.',
          enabled: !_sending,
          minLines: 3,
          maxLines: 6,
          textCapitalization: TextCapitalization.sentences,
          onChanged: (_) => clearError(LeaveRequest.reasonField),
          error: errorOf(LeaveRequest.reasonField),
        ),
      ],
    );
  }
}
