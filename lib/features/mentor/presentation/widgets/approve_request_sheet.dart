import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/mentor/domain/entities/session_enums.dart';
import 'package:mulearn_app/features/mentor/domain/entities/student_request.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/session_labels.dart';

/// What the mentor settled on when approving.
typedef ApproveChoice = ({
  DateTime startsLocal,
  DateTime endsLocal,
  SessionMode mode,
  String meetingLink,
  String venue,
});

/// Approve with the learner's proposal pre-filled; the mentor can move the
/// time, change the mode and add the link. Null when dismissed.
Future<ApproveChoice?> showApproveRequestSheet(
  BuildContext context,
  StudentSessionRequest request,
) => showMuSheet<ApproveChoice>(
  context,
  builder: (_) => _ApproveSheet(request: request),
);

class _ApproveSheet extends StatefulWidget {
  const _ApproveSheet({required this.request});

  final StudentSessionRequest request;

  @override
  State<_ApproveSheet> createState() => _ApproveSheetState();
}

class _ApproveSheetState extends State<_ApproveSheet> {
  late DateTime _starts = widget.request.startsAt.toLocal();
  late DateTime _ends = widget.request.endsAt.toLocal();
  late final SessionMode _startMode = widget.request.mode == SessionMode.unknown
      ? SessionMode.online
      : widget.request.mode;
  late SessionMode _mode = _startMode;
  late final _link = TextEditingController(
    text: widget.request.meetingLink ?? '',
  );
  late final _venue = TextEditingController(text: widget.request.venue ?? '');

  @override
  void initState() {
    super.initState();
    _link.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _link.dispose();
    _venue.dispose();
    super.dispose();
  }

  Future<void> _pick({required bool start}) async {
    final initial = start ? _starts : _ends;
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 1),
      lastDate: DateTime(initial.year + 2),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null || !mounted) return;
    final picked = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    setState(() {
      if (start) {
        final length = _ends.difference(_starts);
        _starts = picked;
        _ends = picked.add(
          length.isNegative ? const Duration(hours: 1) : length,
        );
      } else {
        _ends = picked;
      }
    });
  }

  Future<void> _pasteLink() async {
    final text = (await Clipboard.getData(Clipboard.kTextPlain))?.text?.trim();
    if (text != null && text.isNotEmpty && mounted) _link.text = text;
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.request;
    final needsLink = _mode != SessionMode.offline && _link.text.trim().isEmpty;
    final endsBeforeStart = !_ends.isAfter(_starts);
    final content = MuFormSheet(
      title: 'Approve session request',
      lead:
          'Requested by ${r.requesterName.isEmpty ? r.requesterMuid : r.requesterName}',
      action: MuButton(
        // The dashboard's button.
        label: 'Approve & Schedule',
        block: true,
        onPressed: endsBeforeStart
            ? null
            : () => Navigator.pop<ApproveChoice>(context, (
                startsLocal: _starts,
                endsLocal: _ends,
                mode: _mode,
                meetingLink: _mode == SessionMode.offline ? '' : _link.text,
                venue: _mode == SessionMode.online ? '' : _venue.text,
              )),
      ),
      children: [
        MuPickField(
          label: 'Starts',
          value: formatDayTime(_starts),
          icon: LucideIcons.calendar,
          onTap: () => unawaited(_pick(start: true)),
        ),
        MuPickField(
          label: 'Ends',
          value: formatDayTime(_ends),
          icon: LucideIcons.clock,
          error: endsBeforeStart
              ? 'Session start time must be before end time.'
              : null,
          onTap: () => unawaited(_pick(start: false)),
        ),
        MuSegmented<SessionMode>(
          values: const [
            SessionMode.online,
            SessionMode.offline,
            SessionMode.hybrid,
          ],
          selected: _mode,
          label: sessionModeLabel,
          onChanged: (m) => setState(() => _mode = m),
        ),
        // Keyed: a MuTextField keeps the controller it was built with, so
        // when a mode change puts one field where the other was, an unkeyed
        // venue would still write into the link.
        if (_mode != SessionMode.offline)
          MuTextField(
            key: const ValueKey('meeting-link'),
            label: 'Meeting link',
            controller: _link,
            hint: 'https://meet.google.com/...',
            help: needsLink
                ? 'Add a meeting link so the learner can join.'
                : null,
            keyboardType: TextInputType.url,
            trailing: MuIconButton(
              icon: LucideIcons.clipboardPaste,
              tooltip: 'Paste link',
              variant: MuIconButtonVariant.sunk,
              onPressed: () => unawaited(_pasteLink()),
            ),
          ),
        if (_mode != SessionMode.online)
          MuTextField(
            key: const ValueKey('venue'),
            label: 'Venue',
            controller: _venue,
            hint: 'e.g. Room 1',
          ),
      ],
    );
    return MuDiscardGuard(
      controllers: [_link, _venue],
      dirty:
          _starts != widget.request.startsAt.toLocal() ||
          _ends != widget.request.endsAt.toLocal() ||
          _mode != _startMode,
      child: content,
    );
  }
}
