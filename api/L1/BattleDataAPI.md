# BattleDataAPI

BattleDataAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/BattleDataAPI)

**Runtime** · Server

**Group** · Data / Variables

## AddPlayerIntegral

**Runtime** · Server

**Mode** · METHOD

Add score to a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to add score to.
- `AddIntegral` · `number` The score value to add (can be negative to subtract).

## GetPlayerIntegral

**Runtime** · Server

**Mode** · METHOD

Get the score of a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `number` The player's current score.

## SetPlayerIntegral

**Runtime** · Server

**Mode** · METHOD

Set the score of a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `NewIntegral` · `number` The new score to set.
