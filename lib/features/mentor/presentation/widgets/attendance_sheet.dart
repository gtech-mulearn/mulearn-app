import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/mentor/domain/entities/session_participant.dart';

/// What the mentor recorded for one participant.
typedef AttendanceResult = ({
  AttendanceStatus attendance,
  int? minutes,
  String? note,
});

/// Attended / Absent, minutes and a progress note (the dashboard's
/// participant editor). Returns null when dismissed.
Future<AttendanceResult?> showAttendanceSheet(
  BuildContext context,
  SessionParticipant participant,
) => showMuSheet<AttendanceResult>(
  context,
  builder: (_) => _AttendanceSheet(participant: participant),
);

class _AttendanceSheet extends StatefulWidget {
  const _AttendanceSheet({required this.participant});

  final SessionParticipant participant;

  @override
  State<_AttendanceSheet> createState() => _AttendanceSheetState();
}

class _AttendanceSheetState extends State<_AttendanceSheet> {
  late AttendanceStatus _attendance;
  late final AttendanceStatus _startAttendance;
  late final TextEditingController _minutes;
  late final TextEditingController _note;
  String? _minutesError;

  @override
  void initState() {
    super.initState();
    final p = widget.participant;
    _attendance = p.attendance == AttendanceStatus.absent
        ? AttendanceStatus.absent
        : AttendanceStatus.attended;
    _startAttendance = _attendance;
    _minutes = TextEditingController(
      text: p.contributedMinutes?.toString() ?? '',
    );
    _note = TextEditingController(text: p.progressNote ?? '');
  }

  @override
  void dispose() {
    _minutes.dispose();
    _note.dispose();
    super.dispose();
  }

  void _save() {
    final text = _minutes.text.trim();
    final minutes = text.isEmpty ? null : int.tryParse(text);
    if (text.isNotEmpty && (minutes == null || minutes <= 0)) {
      // The backend's ParticipantUpdateSerializer message.
      setState(
        () => _minutesError = 'Contributed minutes must be greater than zero.',
      );
      return;
    }
    final note = _note.text.trim();
    Navigator.pop<AttendanceResult>(context, (
      attendance: _attendance,
      minutes: minutes,
      note: note.isEmpty ? null : note,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final content = MuFormSheet(
      title: widget.participant.fullName,
      action: MuButton(label: 'Save', block: true, onPressed: _save),
      children: [
        MuSegmented<AttendanceStatus>(
          values: const [AttendanceStatus.attended, AttendanceStatus.absent],
          selected: _attendance,
          label: (a) => a.label,
          onChanged: (a) => setState(() => _attendance = a),
        ),
        MuTextField(
          label: 'Minutes',
          controller: _minutes,
          error: _minutesError,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          onChanged: (_) {
            if (_minutesError != null) setState(() => _minutesError = null);
          },
        ),
        MuTextField(
          label: 'Progress note',
          controller: _note,
          minLines: 2,
          maxLines: 4,
          textCapitalization: TextCapitalization.sentences,
        ),
      ],
    );
    return MuDiscardGuard(
      controllers: [_minutes, _note],
      dirty: _attendance != _startAttendance,
      child: content,
    );
  }
}
