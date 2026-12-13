import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/mentor/domain/availability_rules.dart';
import 'package:mulearn_app/features/mentor/domain/entities/availability_slot.dart';
import 'package:mulearn_app/features/mentor/domain/entities/session_draft.dart';
import 'package:mulearn_app/features/mentor/presentation/providers/availability_controller.dart';
import 'package:mulearn_app/features/mentor/presentation/providers/mentor_sessions_controller.dart';

/// Add a slot, or edit [slot] (with Delete). Saves itself and closes; the
/// backend's field errors stay on the sheet.
Future<void> showSlotSheet(BuildContext context, {AvailabilitySlot? slot}) =>
    showMuSheet<void>(context, builder: (_) => _SlotSheet(slot: slot));

const _dayShort = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

/// The interest-group choice that leaves the slot open to all of them (no
/// `ig` sent). Group ids are UUIDs, so this can't clash with one.
const _anyIg = 'any';

class _SlotSheet extends ConsumerStatefulWidget {
  const _SlotSheet({this.slot});

  final AvailabilitySlot? slot;

  @override
  ConsumerState<_SlotSheet> createState() => _SlotSheetState();
}

class _SlotSheetState extends ConsumerState<_SlotSheet> {
  late SlotInput _input = widget.slot == null
      ? const SlotInput(
          weekday: 1,
          startMinutes: 600,
          endMinutes: 660,
          timezone: defaultTimezone,
        )
      : SlotInput.from(widget.slot!);
  late final SlotInput _start = _input;
  bool _busy = false;

  /// A delete on its way: it closes the sheet itself.
  bool _deleting = false;
  String? _error;
  Map<String, String> _fieldErrors = const {};

  Future<void> _pickTime({required bool start}) async {
    final minutes = start ? _input.startMinutes : _input.endMinutes;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
    );
    if (picked == null || !mounted) return;
    final value = picked.hour * 60 + picked.minute;
    setState(() {
      if (start) {
        final length = _input.endMinutes - _input.startMinutes;
        _input = _input.copyWith(
          startMinutes: value,
          endMinutes: (value + (length > 0 ? length : 60)).clamp(
            0,
            24 * 60 - 1,
          ),
        );
      } else {
        _input = _input.copyWith(endMinutes: value);
      }
    });
  }

  Future<void> _save() async {
    final problem = _input.problem();
    if (problem != null) {
      setState(() => _error = problem);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _fieldErrors = const {};
    });
    final controller = ref.read(availabilityControllerProvider.notifier);
    try {
      final slot = widget.slot;
      final message = slot == null
          ? await controller.add(_input)
          : await controller.edit(slot.id, _input);
      if (!mounted) return;
      MuToast.show(
        context,
        message: message.isEmpty ? 'Slot saved' : message,
        type: MuToastType.success,
      );
      Navigator.pop(context);
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        if (e is ApiException && e.fieldErrors.isNotEmpty) {
          _fieldErrors = {
            for (final f in e.fieldErrors.entries)
              f.key: f.value.firstOrNull ?? '',
          };
          _error = _fieldErrors['non_field_errors'];
        } else {
          _error = ApiException.messageFor(e);
        }
      });
    }
  }

  Future<void> _delete() async {
    final slot = widget.slot!;
    final ok = await showMuConfirm(
      context,
      title: 'Delete this slot?',
      body:
          '${weekdayName(slot.weekday)}, ${clockLabel(slot.startMinutes)} – ${clockLabel(slot.endMinutes)}',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!ok || !mounted) return;
    setState(() => _deleting = true);
    try {
      final message = await ref
          .read(availabilityControllerProvider.notifier)
          .delete(slot.id);
      if (!mounted) return;
      MuToast.show(
        context,
        message: message.isEmpty ? 'Slot deleted' : message,
        type: MuToastType.success,
      );
      Navigator.pop(context);
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          _deleting = false;
          _error = ApiException.messageFor(e);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    // The slot's own group stays a choice even before (or without) the
    // mentor's list loading, so the field can always name it.
    final loaded = ref.watch(mentorIgsProvider).value ?? const [];
    final ownId = _input.igId;
    final igs = [
      ...loaded,
      if (ownId != null && !loaded.any((ig) => ig.id == ownId))
        IgOption(
          id: ownId,
          name: widget.slot?.igId == ownId
              ? (widget.slot?.igName ?? 'Interest group')
              : 'Interest group',
        ),
    ];
    final slots = ref.watch(availabilityControllerProvider).value ?? const [];
    final overlap = _input.overlapWith(slots, editingId: widget.slot?.id);
    final zones = {...mentorTimezones, _input.timezone}.toList();
    final content = MuFormSheet(
      title: widget.slot == null ? 'Add slot' : 'Edit slot',
      action: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_error != null) ...[
            Text(_error!, style: mu.text.body.copyWith(color: c.danger)),
            const SizedBox(height: MuSpacing.space3),
          ],
          MuButton(
            label: 'Save',
            loadingLabel: 'Please wait…',
            block: true,
            loading: _busy,
            onPressed: _busy ? null : () => unawaited(_save()),
          ),
        ],
      ),
      children: [
        Wrap(
          spacing: MuSpacing.space2,
          runSpacing: MuSpacing.space2,
          children: [
            for (var d = 1; d <= 7; d++)
              MuFilterChip(
                label: _dayShort[d - 1],
                selected: _input.weekday == d,
                onTap: () =>
                    setState(() => _input = _input.copyWith(weekday: d)),
              ),
          ],
        ),
        MuPickField(
          label: 'From',
          value: clockLabel(_input.startMinutes),
          icon: LucideIcons.clock,
          onTap: () => unawaited(_pickTime(start: true)),
        ),
        MuPickField(
          label: 'To',
          value: clockLabel(_input.endMinutes),
          icon: LucideIcons.clock,
          onTap: () => unawaited(_pickTime(start: false)),
        ),
        if (overlap != null)
          Text(
            'Overlaps ${clockLabel(overlap.startMinutes)} – ${clockLabel(overlap.endMinutes)} on ${weekdayName(overlap.weekday)}.',
            style: mu.text.caption.copyWith(color: c.warning),
          ),
        MuSelectField(
          label: 'Interest group',
          value: _input.igId ?? _anyIg,
          error: _fieldErrors['ig'],
          options: [
            const MuOption(_anyIg, 'Any of my interest groups'),
            for (final ig in igs) MuOption(ig.id, ig.name),
          ],
          onChanged: (v) => setState(
            () => _input = _input.copyWith(igId: v == _anyIg ? null : v),
          ),
        ),
        MuSelectField(
          label: 'Time zone',
          value: _input.timezone,
          error: _fieldErrors['timezone'],
          options: [for (final z in zones) MuOption(z, z)],
          onChanged: (v) => setState(
            () => _input = _input.copyWith(timezone: v ?? defaultTimezone),
          ),
        ),
        if (widget.slot != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: MuButton(
              label: 'Delete slot',
              icon: LucideIcons.trash2,
              variant: MuButtonVariant.danger,
              size: MuButtonSize.small,
              onPressed: _busy ? null : () => unawaited(_delete()),
            ),
          ),
      ],
    );
    return MuDiscardGuard(
      dirty: _input != _start,
      saving: _busy,
      busy: _deleting,
      child: content,
    );
  }
}
