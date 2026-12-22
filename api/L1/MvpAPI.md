# MvpAPI

MvpAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/MvpAPI)

**Runtime** · Server

**Group** · Settlement / MVP

## SetCustomMvpProperty

**Runtime** · Server

**Mode** · METHOD

Set a custom MVP property.

**Parameters**

- `PropertyIndex` · `integer` The property index (limited to 1-2).
- `Name` · `string` The property name.
- `Value` · `integer` The property value.

## SetIsShowMvp

**Runtime** · Server

**Mode** · METHOD

Set whether to show the MVP screen.

**Parameters**

- `IsShow` · `boolean` Whether to show MVP.

## SetMvp

**Runtime** · Server

**Mode** · METHOD

Set a player as MVP.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set as MVP.
