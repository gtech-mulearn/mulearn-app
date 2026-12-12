import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/mentor/domain/availability_rules.dart';
import 'package:mulearn_app/features/mentor/domain/entities/availability_slot.dart';
import 'package:mulearn_app/features/mentor/presentation/providers/availability_controller.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/slot_form_sheet.dart';

/// The mentor's weekly availability (M5): slots by weekday, each with a
/// switch to pause it; tap a slot to change or delete it.
class AvailabilityScreen extends ConsumerWidget {
  const AvailabilityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(availabilityControllerProvider);
    return MuWorkspacePage(
      title: 'Weekly availability',
      bottom: MuButton(
        label: 'Add slot',
        icon: LucideIcons.plus,
        block: true,
        onPressed: () => unawaited(showSlotSheet(context)),
      ),
      body: state.when(
        skipError: true,
        skipLoadingOnReload: true,
        loading: () => const Center(
          child: MuDotsLoader(label: 'Loading your availability…'),
        ),
        error: (e, _) => ErrorRetryView(
          error: e,
          onRetry: () => ref.invalidate(availabilityControllerProvider),
        ),
        data: (slots) {
          final days = [
            for (var day = 1; day <= 7; day++)
              if (slots.any((s) => s.weekday == day)) day,
          ];
          return MuRefresh(
            onRefresh: () => ref.refresh(availabilityControllerProvider.future),
            child: slots.isEmpty
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      // The dashboard's availability tab says "No availability set.".
                      MuStateDisplay(
                        variant: MuStateVariant.noResults,
                        title: 'No availability set.',
                        description:
                            'Add the times each week when learners can book you.',
                      ),
                    ],
                  )
                : ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: muListPadding,
                    children: [
                      for (final (i, day) in days.indexed) ...[
                        MuSectionEyebrow(
                          weekdayName(day),
                          top: i == 0 ? 0 : MuSpacing.space6,
                        ),
                        MuFeedGroup(
                          children: [
                            for (final (j, s)
                                in slots.where((s) => s.weekday == day).indexed)
                              _SlotRow(slot: s, divider: j > 0),
                          ],
                        ),
                      ],
                    ],
                  ),
          );
        },
      ),
    );
  }
}

/// One slot: the time, the group and zone, "Paused" when it is; tap to
/// edit. The switch at the end pauses or resumes it at once.
class _SlotRow extends ConsumerWidget {
  const _SlotRow({required this.slot, required this.divider});

  final AvailabilitySlot slot;

  /// A hairline above (every row but the first of a day).
  final bool divider;

  Future<void> _toggle(BuildContext context, WidgetRef ref, bool active) async {
    try {
      await ref
          .read(availabilityControllerProvider.notifier)
          .setActive(slot.id, active: active);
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final c = mu.colors;
    final time =
        '${clockLabel(slot.startMinutes)} – ${clockLabel(slot.endMinutes)}';
    final where = [
      slot.igName ?? 'Any interest group',
      slot.timezone,
    ].join(' · ');
    void edit() => unawaited(showSlotSheet(context, slot: slot));
    void toggle() {
      unawaited(HapticFeedback.selectionClick());
      unawaited(_toggle(context, ref, !slot.isActive));
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        border: divider ? Border(top: BorderSide(color: c.line)) : null,
      ),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              container: true,
              button: true,
              label: [time, where, if (!slot.isActive) 'Paused'].join(', '),
              excludeSemantics: true,
              onTap: edit,
              child: InkWell(
                onTap: edit,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        time,
                        style: mu.text.bodyStrong.copyWith(
                          color: slot.isActive ? c.ink : c.ink3,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        where,
                        style: mu.text.caption,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (!slot.isActive) ...[
                        const SizedBox(height: MuSpacing.space2),
                        const MuPill(
                          'Paused',
                          tone: MuPillTone.warning,
                          icon: LucideIcons.pause,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
          _PauseSwitch(
            label: slot.isActive ? 'Pause $time' : 'Resume $time',
            on: slot.isActive,
            onToggle: toggle,
          ),
        ],
      ),
    );
  }
}

/// A slot's switch, on its own 48dp target and read as a toggle named for
/// what it does. Enter or Space flips it too, and the kit's focus ring shows
/// while a keyboard is on it, as on the kit's buttons.
class _PauseSwitch extends StatefulWidget {
  const _PauseSwitch({
    required this.label,
    required this.on,
    required this.onToggle,
  });

  final String label;
  final bool on;
  final VoidCallback onToggle;

  @override
  State<_PauseSwitch> createState() => _PauseSwitchState();
}

class _PauseSwitchState extends State<_PauseSwitch> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final c = context.mu.colors;
    return Semantics(
      container: true,
      label: widget.label,
      toggled: widget.on,
      excludeSemantics: true,
      onTap: widget.onToggle,
      child: FocusableActionDetector(
        onShowFocusHighlight: (v) => setState(() => _focused = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) => widget.onToggle(),
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onToggle,
          child: SizedBox(
            width: 52 + MuSpacing.space4,
            height: MuSizes.touchMin,
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: DecoratedBox(
                position: DecorationPosition.foreground,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(MuRadii.round),
                  border: _focused
                      ? Border.all(color: c.focusRing, width: 2)
                      : null,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: MuSwitch(
                    value: widget.on,
                    onChanged: (_) => widget.onToggle(),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
