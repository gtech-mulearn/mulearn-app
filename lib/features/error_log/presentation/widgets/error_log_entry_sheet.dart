import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/error_log/domain/entities/error_log_entry.dart';

/// [entry] as plain text for a bug report: times in UTC, as the server
/// logged them.
String errorLogDetails(ErrorLogEntry entry) {
  final request = [?entry.method, ?entry.path].join(' ');
  return [
    [?entry.type, ?entry.message].join(': '),
    if (request.isNotEmpty) request,
    'Times: ${entry.count}',
    if (entry.lastSeen case final t?) 'Last seen: ${t.toIso8601String()}',
    if (entry.firstSeen case final t?) 'First seen: ${t.toIso8601String()}',
    if (entry.id.isNotEmpty) 'Error ID: ${entry.id}',
    if (entry.traceback case final tb?) '\n$tb',
  ].where((line) => line.isNotEmpty).join('\n');
}

/// Everything the log says about one error, with Copy details for a bug
/// report. Read-only.
class ErrorLogEntrySheet extends StatelessWidget {
  const ErrorLogEntrySheet({required this.entry, super.key});

  final ErrorLogEntry entry;

  static Future<void> show(BuildContext context, ErrorLogEntry entry) =>
      showMuSheet<void>(
        context,
        builder: (_) => ErrorLogEntrySheet(entry: entry),
      );

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: errorLogDetails(entry)));
    if (context.mounted) {
      MuToast.show(
        context,
        message: 'Details copied',
        type: MuToastType.success,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final last = entry.lastSeen;
    final first = entry.firstSeen;
    final request = [?entry.method, ?entry.path].join(' ');
    return MuFormSheet(
      title: entry.type ?? 'Error',
      lead: 'Happened ${countOf(entry.count, 'time')}.',
      action: MuButton(
        label: 'Copy details',
        icon: LucideIcons.copy,
        block: true,
        onPressed: () => unawaited(_copy(context)),
      ),
      children: [
        if (request.isNotEmpty)
          _Detail(label: 'Request', value: request, mono: true),
        if (entry.message case final message?)
          _Detail(label: 'Message', value: message),
        if (last != null)
          _Detail(label: 'Last seen', value: formatDayTime(last.toLocal())),
        if (first != null && entry.count > 1)
          _Detail(label: 'First seen', value: formatDayTime(first.toLocal())),
        if (entry.traceback case final traceback?)
          _Detail(
            label: 'Traceback',
            value: traceback,
            mono: true,
            boxed: true,
          ),
        if (entry.id.isNotEmpty)
          _Detail(label: 'Error ID', value: entry.id, mono: true),
      ],
    );
  }
}

/// A labelled value; [boxed] sets long text (a traceback) on a sunk panel.
class _Detail extends StatelessWidget {
  const _Detail({
    required this.label,
    required this.value,
    this.mono = false,
    this.boxed = false,
  });

  final String label;
  final String value;
  final bool mono;
  final bool boxed;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final text = Text(
      value,
      style: mono
          ? mu.text.codeSm.copyWith(color: c.ink)
          : mu.text.body.copyWith(color: c.ink),
    );
    return Semantics(
      container: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(), style: mu.text.eyebrow),
          const SizedBox(height: MuSpacing.space1),
          if (boxed)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(MuSpacing.space3),
              decoration: BoxDecoration(
                color: c.surfaceSunk,
                borderRadius: BorderRadius.circular(MuRadii.card),
              ),
              child: text,
            )
          else
            text,
        ],
      ),
    );
  }
}
