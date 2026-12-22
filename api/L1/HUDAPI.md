# HUDAPI

HUDAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/HUDAPI)

**Runtime** · Server

**Group** · UI / HUD

## OverridePlayerLeaderboardShowState

**Runtime** · Server

**Mode** · METHOD

Override player leaderboard display state.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `ShowState` · `number` Override state: 0=Cancel override, 1=Show, 2=Hide.

## SetPlayerNameplateTextForViewer

**Runtime** · Server

**Mode** · METHOD

Set the target player's nameplate text visible only to the viewer, bypassing global visibility rules.

**Parameters**

- `TargetPlayerState` · `WoWPlayerStateBase` The target player.
- `CustomText` · `string` Custom text, empty to clear.
- `ViewerPlayerState` · `WoWPlayerStateBase` The viewer player.
