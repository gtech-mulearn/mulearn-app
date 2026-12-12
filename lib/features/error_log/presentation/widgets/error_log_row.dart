import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/error_log/domain/entities/error_log_entry.dart';

/// The first line of [text], cut to [max] characters.
String firstLine(String? text, {int max = 140}) {
  final line = (text ?? '').trim().split('\n').first.trim();
  return line.length <= max ? line : '${line.substring(0, max).trimRight()}…';
}

/// One error in the log: its type and message, the request it broke and
/// when it last happened, and how many times it has.
class ErrorLogRow extends StatelessWidget {
  const ErrorLogRow({
    required this.entry,
    required this.now,
    required this.onOpen,
    this.divider = true,
    super.key,
  });

  final ErrorLogEntry entry;

  /// The time now, local.
  final DateTime now;
  final VoidCallback onOpen;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final last = entry.lastSeen;
    final request = [?entry.method, ?entry.path].join(' ');
    final count = entry.count;
    return MuFeedRow(
      leading: const MuFeedIcon(LucideIcons.bug, tone: MuFeedTone.problem),
      subject: entry.type ?? 'Error',
      body: firstLine(entry.message),
      time: [
        if (request.isNotEmpty) request,
        if (last != null) formatAgo(last.toLocal(), now),
      ].join(' · '),
      trailing: count > 1 ? MuPill('${formatCount(count)}×', mono: true) : null,
      trailingLabel: count > 1 ? '${countOf(count, 'time')} in all' : null,
      divider: divider,
      onTap: onOpen,
    );
  }
}
