# CustomSaveAPI

CustomSaveAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/CustomSaveAPI)

**Runtime** · Server

**Group** · Data / Variables

## GetPlayerCustomSaveData

**Runtime** · Server

**Mode** · METHOD

Get player custom save data by key.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `SaveDataKey` · `string` The save data key, supports dot notation (e.g. "xxx" or "xxx.xxx").

**Returns**

- `result` · `any|nil` The saved value, or nil if not found.

## SetPlayerCustomSaveData

**Runtime** · Server

**Mode** · METHOD

Set player custom save data by key.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `SaveDataKey` · `string` The save data key, supports dot notation (e.g. "xxx" or "xxx.xxx").
- `Value` · `any` The value to save, can be nil to clear.

**Returns**

- `result` · `boolean` Whether the setting was successful.
