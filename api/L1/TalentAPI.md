# TalentAPI

TalentAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/TalentAPI)

**Runtime** · Server

**Group** · Skills / Talents / Weapons

## ChangeTalentNodeState

**Runtime** · Server

**Mode** · METHOD

Change the talent node state for a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The talent node widget instance UUID (not an EEntityType entity).
- `StateType` · `number` The state to set (0=Lock, 1=Unlock, 2=Active).

## GetTalentNodeState

**Runtime** · Server

**Mode** · METHOD

Get the talent node state for a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `InstanceUUID` · `string` The talent node widget instance UUID (not an EEntityType entity).

**Returns**

- `result` · `number` Talent node state (0=Lock, 1=Unlock, 2=Active).

## IsPlayerTalentNodeEqual

**Runtime** · Server

**Mode** · METHOD

Check if a player's talent node state equals the specified state.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.
- `InstanceUUID` · `string` The talent node instance UUID (not an EEntityType entity).
- `State` · `number` The state to compare (0=Lock, 1=Unlock, 2=Active).

**Returns**

- `result` · `boolean` Whether the talent node state equals the specified state.

## IsTalentNodeEqual

**Runtime** · Server

**Mode** · METHOD

Check if two talent node states are equal.

**Parameters**

- `StateL` · `number` The first state to compare (0=Lock, 1=Unlock, 2=Active).
- `StateR` · `number` The second state to compare (0=Lock, 1=Unlock, 2=Active).

**Returns**

- `result` · `boolean` Whether the two states are equal.

## ResetTalentTree

**Runtime** · Server

**Mode** · METHOD

Reset the talent tree containing the specified node for a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to reset.
- `InstanceUUID` · `string` The talent node widget instance UUID (not an EEntityType entity).
