import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/core/widgets/mu_markdown.dart';
import 'package:mulearn_app/features/profile/domain/entities/level_task.dart';
import 'package:mulearn_app/features/profile/domain/level_task_discord.dart';

/// A Journey task, read-only, from what the levels list already carries:
/// done or pending, karma, interest group, hashtag (with Copy), the
/// description and a way to Discord. Opens for tasks the Tasks catalogue
/// doesn't list, and for ones already completed (#249).
class LevelTaskSheet extends ConsumerWidget {
  /// The sheet for [task].
  const LevelTaskSheet({required this.task, super.key});

  /// Shows [task] in a sheet.
  static Future<void> show(BuildContext context, LevelTask task) =>
      showMuSheet<void>(context, builder: (_) => LevelTaskSheet(task: task));

  final LevelTask task;

  Future<void> _copy(BuildContext context, String hashtag) async {
    await Clipboard.setData(ClipboardData(text: hashtag));
    if (context.mounted) {
      MuToast.show(
        context,
        message: 'Copied $hashtag',
        type: MuToastType.success,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final c = mu.colors;
    final hashtag = task.hashtag?.trim() ?? '';
    final description = task.taskDescription?.trim() ?? '';
    final group = task.interestGroup?.name?.trim() ?? '';
    final discord = levelTaskDiscordUri(task);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        MuSpacing.space5,
        0,
        MuSpacing.space5,
        MuSpacing.space5,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Everything but the button scrolls, so a long title or brief, or
          // large text in a short window, is never cut off; the button
          // stays put.
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: MuSpacing.space2,
                    runSpacing: MuSpacing.space2,
                    children: [
                      if (task.completed)
                        const MuPill(
                          'Done',
                          tone: MuPillTone.success,
                          icon: LucideIcons.checkCircle2,
                        )
                      else
                        const MuPill('Pending', icon: LucideIcons.circle),
                      MuPill(
                        '+${muGrouped(task.karma.toInt())} karma',
                        tone: MuPillTone.volt,
                        mono: true,
                      ),
                      if (group.isNotEmpty)
                        MuPill(group, tone: MuPillTone.cobalt),
                    ],
                  ),
                  const SizedBox(height: MuSpacing.space3),
                  Semantics(
                    header: true,
                    child: Text(task.taskName, style: mu.text.title2),
                  ),
                  if (hashtag.isNotEmpty) ...[
                    const SizedBox(height: MuSpacing.space2),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            hashtag,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: mu.text.code.copyWith(color: c.cobaltText),
                          ),
                        ),
                        const SizedBox(width: MuSpacing.space2),
                        MuIconButton(
                          icon: LucideIcons.copy,
                          tooltip: 'Copy hashtag',
                          variant: MuIconButtonVariant.sunk,
                          onPressed: () => unawaited(_copy(context, hashtag)),
                        ),
                      ],
                    ),
                  ],
                  if (description.isNotEmpty) ...[
                    const SizedBox(height: MuSpacing.space3),
                    MuMarkdown(description),
                  ],
                ],
              ),
            ),
          ),
          if (discord != null) ...[
            const SizedBox(height: MuSpacing.space5),
            MuButton(
              label: 'Open Discord',
              icon: LucideIcons.messageCircle,
              variant: MuButtonVariant.ink,
              block: true,
              onPressed: () =>
                  unawaited(ref.read(openExternalProvider)(discord)),
            ),
          ],
        ],
      ),
    );
  }
}
