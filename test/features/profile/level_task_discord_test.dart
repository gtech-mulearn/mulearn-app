import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/profile/domain/entities/level_task.dart';
import 'package:mulearn_app/features/profile/domain/entities/task_submission_channel.dart';
import 'package:mulearn_app/features/profile/domain/level_task_discord.dart';

void main() {
  const base = LevelTask(
    taskName: 'T',
    active: true,
    completed: false,
    karma: 10,
  );
  const guild = 'https://discord.com/channels/771670169691881483';

  test('the submission channel wins, in the μLearn server', () {
    final task = base.copyWith(
      discordLink: 'https://discord.gg/other',
      submissionChannel: const TaskSubmissionChannel(discordId: ' 42 '),
    );
    expect(levelTaskDiscordUri(task), Uri.parse('$guild/42'));
  });

  test("otherwise the task's own link: a web link or a channel id", () {
    expect(
      levelTaskDiscordUri(base.copyWith(discordLink: 'https://discord.gg/x')),
      Uri.parse('https://discord.gg/x'),
    );
    expect(
      levelTaskDiscordUri(base.copyWith(discordLink: '999')),
      Uri.parse('$guild/999'),
    );
  });

  test('a web link to anywhere but Discord is dropped', () {
    for (final link in [
      'https://example.com/discord',
      'https://discord.com.example.com/x',
      'https://notdiscord.gg/x',
      'ftp://discord.com/x',
    ]) {
      expect(
        levelTaskDiscordUri(base.copyWith(discordLink: link)),
        isNull,
        reason: link,
      );
    }
    expect(
      levelTaskDiscordUri(
        base.copyWith(discordLink: 'https://ptb.discord.com/channels/1/2'),
      ),
      Uri.parse('https://ptb.discord.com/channels/1/2'),
    );
  });

  test('nothing usable: no link', () {
    expect(levelTaskDiscordUri(base), isNull);
    expect(levelTaskDiscordUri(base.copyWith(discordLink: '  ')), isNull);
    expect(
      levelTaskDiscordUri(base.copyWith(discordLink: 'not a link')),
      isNull,
    );
    expect(
      levelTaskDiscordUri(
        base.copyWith(
          submissionChannel: const TaskSubmissionChannel(discordId: ''),
        ),
      ),
      isNull,
    );
  });
}
