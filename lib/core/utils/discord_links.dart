/// The μLearn Discord server, as the dashboard's task panel uses it
/// (`TaskDetailPanel.tsx` `DISCORD_GUILD_ID`).
const String muDiscordGuildId = '771670169691881483';

/// The dashboard's fallback channel when a task lists none
/// (`DEFAULT_DISCORD_CHANNEL_ID`).
const String muDefaultTaskChannelId = '782353185552465951';

/// The channel with [channelId] in the μLearn server.
Uri muDiscordChannelUri(String channelId) =>
    Uri.parse('https://discord.com/channels/$muDiscordGuildId/$channelId');
