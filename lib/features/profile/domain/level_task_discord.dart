import 'package:mulearn_app/core/utils/discord_links.dart';
import 'package:mulearn_app/features/profile/domain/entities/level_task.dart';

/// Where proof for a Journey [task] is posted, or null when the levels list
/// names no place: its submission channel in the μLearn server (as the
/// Tasks page does), else its own `discord_link` when that is a Discord web
/// link or a bare channel id. A link to any other site is dropped, so the
/// "Open Discord" button only ever opens Discord.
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
  return _isDiscordHost(uri.host) ? uri : null;
}

/// discord.com, discord.gg, discordapp.com and their subdomains.
bool _isDiscordHost(String host) {
  final h = host.toLowerCase();
  return const [
    'discord.com',
    'discord.gg',
    'discordapp.com',
  ].any((d) => h == d || h.endsWith('.$d'));
}
