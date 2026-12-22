# MultiLevelAPI

Multi-level (level switching) visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/MultiLevelAPI)

**Runtime** · Server

**Group** · Global / Game

## GetCurrentLevelKey

**Runtime** · Server

**Mode** · METHOD

Get the current level ID (number) of a player. Returns -1 on failure. (Function name kept for compatibility; the returned value is the LevelID, not the full "MainSlot_LevelID" key.)

**Parameters**

- `player` · `any` Player object (reserved and currently unused; returns the current dedicated server's level ID directly)

**Returns**

- `result` · `number` LevelID Current level ID; -1 on failure

## GetJoinData

**Runtime** · Server

**Mode** · METHOD

Get the join data carried on the last level switch (Roblox Player:GetJoinData equivalent). Script package only.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose level transition data is requested

**Returns**

- `result` · `table` JoinData Fields:
  teleportData    table       Data carried with this level transition; shared by all players
  perPlayerData   table|nil   Payload specific to this player
  sourceLevelKey  string|nil  Previous levelKey; nil on first entry
  currentLevelKey string|nil  Current levelKey
  members         EEntityType.PlayerState[] Other players who joined in the same transition batch
  joinAt          integer     Entry timestamp

## LoadLevel

**Runtime** · Server

**Mode** · METHOD

Load a level. Signature: LoadLevel(level_id, players, keepWeapons, keepAttributes, keepInventory, options). players is a non-empty PlayerUUID array. options is optional (nil is treated as empty table). Returns errcode from CreativeMultiLevelAPIObject.ELoadLevelErrCode.

**Parameters**

- `level_id` · `number|string` Target level ID/key
- `players` · `table` Nonempty array of EEntityType.PlayerState entities to transition together; each is resolved to a UID internally
- `keepWeapons` · `boolean` Whether to preserve the characters' weapon items (weapons/attachments/ammunition)
- `keepAttributes` · `boolean` Whether to preserve the characters' runtime attributes
  (maximum health, health, movement multiplier, jump multiplier, damage multiplier, and damage taken multiplier)
- `keepInventory` · `boolean` Whether to preserve the characters' non-weapon inventory items and appearance (Avatar / armor / consumables)
- `options` · `table|nil` Optional LevelTeleportOptions; nil is treated as an empty table {}
  - teleportData    table|nil  Shared payload data carried across the level transition
  - perPlayerData   table|nil  Per-player payload keyed by PlayerState; converted internally to UID keys

**Returns**

- `result` · `number` errcode See CreativeMultiLevelAPIObject.ELoadLevelErrCode
  0 OK                       Level transition request initiated successfully
  1 INVALID_LEVEL_ID         Invalid level_id (nil or empty)
  2 INVALID_OPTIONS          [Deprecated] options now accepts nil; this error is no longer returned
  3 INVALID_PLAYER_LIST      Invalid players (nil / not a table / empty array)
  4 PLAYER_NOT_FOUND         None of the supplied PlayerState entities resolve to valid UIDs
  5 INVALID_UID_LIST         Invalid uidlist (internal validation; not expected during normal operation)
  6 ALREADY_SWITCHING        The previous level transition is incomplete; concurrent transitions are not allowed
  7 ENCODE_FAILED            Failed to serialize level transition payload data (e.g. userdata / circular references)
  8 DATA_TOO_LARGE           Serialized payload exceeds the 64 KB limit
  9 INVALID_PER_PLAYER_DATA  options.perPlayerData exists but is not a table
  10 DS_SEAT_WILL_EXPIRE      The dedicated server has insufficient remaining lifetime; level transition rejected
