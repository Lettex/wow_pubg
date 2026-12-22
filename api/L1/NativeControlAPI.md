# NativeControlAPI

NativeControlAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/NativeControlAPI)

**Runtime** · Server

## GetNativeControlVisible

**Runtime** · Server

**Mode** · METHOD

Get the current visibility state of a native control for a specified player.

**Parameters**

- `PlayerUUID` · `WoWPlayerStateBase` The target player.
- `ControlType` · `number` The control type enum value (1~30).

**Returns**

- `result` · `boolean` The current visibility state of the control.

## SetAllPlayersNativeControlVisible

**Runtime** · Server

**Mode** · METHOD

Set the visibility of a native control for all players.

**Parameters**

- `ControlType` · `number` The control type enum value (1~30).
- `Visible` · `boolean` true for visible, false for hidden.

## SetNativeControlVisible

**Runtime** · Server

**Mode** · METHOD

Set the visibility of a native control for specified player(s).

**Parameters**

- `PlayerUUID` · `WoWPlayerStateBase` The target player.
- `ControlType` · `number` The control type enum value (1~30).
- `Visible` · `boolean` true for visible, false for hidden.

## SimulateNativeControlClick

**Runtime** · Server

**Mode** · METHOD

Currently whitelisted: NativeControlType_Consumable (15) / NativeControlType_Grenade (16).

**Parameters**

- `PlayerUUID` · `WoWPlayerStateBase` The target player to receive the simulated click.
- `ControlType` · `number` The native control type enum value; must be in the clickable whitelist.
