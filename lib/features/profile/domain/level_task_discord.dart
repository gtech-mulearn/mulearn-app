import 'package:mulearn_app/core/utils/discord_links.dart';
import 'package:mulearn_app/features/profile/domain/entities/level_task.dart';

/// Where proof for a Journey [task] is posted, or null when the levels list
/// names no place: its submission channel in the μLearn server (as the
/// Tasks page does), else its own `discord_link` when that is a web link or
/// a bare channel id.
Uri? levelTaskDiscordUri(LevelTask task) {
  final channel = task.submissionChannel?.discordId?.trim() ?? '';
  if (channel.isNotEmpty) return muDiscordChannelUri(channel);
  final link = task.discordLink?.trim() ?? '';
  if (link.isEmpty) return null;
  if (RegExp(r'^\d+$').hasMatch(link)) return muDiscordChannelUri(link);
  final uri = Uri.tryParse(link);
  if (uri == null || !(uri.isScheme('https') || uri.isScheme('http'))) {
    return null;
  }
  return uri.host.isEmpty ? null : uri;
}
