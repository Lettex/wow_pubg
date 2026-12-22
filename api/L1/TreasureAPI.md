# TreasureAPI

TreasureAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/TreasureAPI)

**Runtime** · Server

**Group** · Items / Pickup

## AddTreasureItem

**Runtime** · Server

**Mode** · METHOD

Add an item to the treasure chest.

**Parameters**

- `TreasureObject` · `WoWObjectBase` The UUID of the treasure chest.
- `ItemID` · `ItemPreset` The item ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `ItemCount` · `number` The number of items to add.

## DestroyTreasure

**Runtime** · Server

**Mode** · METHOD

Destroy the specified treasure chest.

**Parameters**

- `TreasureObject` · `WoWObjectBase` The UUID of the treasure chest.

## DestroyTreasuresByType

**Runtime** · Server

**Mode** · METHOD

Destroy all treasure chests of a specific type.

**Parameters**

- `TreasureObject` · `WoWObjectBase` The UUID of a treasure chest (used to determine the type).

## GetAllTreasures

**Runtime** · Server

**Mode** · METHOD

Get all treasure chests.

**Returns**

- `result` · `WoWObjectBase[]` Array of all treasure chests.

## GetAllTreasuresByType

**Runtime** · Server

**Mode** · METHOD

Get treasure chests by type.

**Parameters**

- `Type` · `number` The treasure type.

**Returns**

- `result` · `WoWObjectBase[]` Array of treasure chests matching the type.

## GetTreasureInteractionDistance

**Runtime** · Server

**Mode** · METHOD

Get the interaction distance of the treasure chest.

**Parameters**

- `TreasureObject` · `WoWObjectBase` The UUID of the treasure chest.

**Returns**

- `result` · `number|nil` The interaction distance, or nil on failure.

## GetTreasureItemCondition

**Runtime** · Server

**Mode** · METHOD

Get the item condition of the treasure chest.

**Parameters**

- `TreasureObject` · `WoWObjectBase` The UUID of the treasure chest.

**Returns**

- `result` · `ItemPreset|nil` The item ID, or nil on failure.

## GetTreasureNumByPreset

**Runtime** · Server

**Mode** · METHOD

Get the number of treasure chests by preset ID.

**Parameters**

- `AssetID` · `TreasurePreset` The treasure chest asset ID.

**Returns**

- `result` · `number` The number of treasure chests.

## GetTreasurePosition

**Runtime** · Server

**Mode** · METHOD

Get the position of the treasure chest.

**Parameters**

- `TreasureObject` · `WoWObjectBase` The UUID of the treasure chest.

**Returns**

- `result` · `Vector|nil` The chest's position in meters, or nil on failure.

## GetTreasureTeamCondition

**Runtime** · Server

**Mode** · METHOD

Get the team condition of the treasure chest.

**Parameters**

- `TreasureObject` · `WoWObjectBase` The UUID of the treasure chest.

**Returns**

- `result` · `number|nil` The team ID, or nil on failure.

## IsPlayerInTreasureArea

**Runtime** · Server

**Mode** · METHOD

Check if the player is within the treasure area.

**Parameters**

- `TreasureObject` · `WoWObjectBase` The UUID of the treasure chest.
- `PlayerState` · `WoWPlayerStateBase` The player to check.

**Returns**

- `result` · `boolean` Whether the player is inside the area.

## IsTeamCanOpenTreasure

**Runtime** · Server

**Mode** · METHOD

Check if the specified team can open the treasure.

**Parameters**

- `TreasureObject` · `WoWObjectBase` The UUID of the treasure chest.
- `TeamID` · `number` The team ID.

**Returns**

- `result` · `boolean` Whether the team can open the treasure.

## IsTreasureItemCondition

**Runtime** · Server

**Mode** · METHOD

Check if the treasure has item conditions.

**Parameters**

- `TreasureObject` · `WoWObjectBase` The UUID of the treasure chest.

**Returns**

- `result` · `boolean` Whether there is an item condition.

## IsTreasureOpen

**Runtime** · Server

**Mode** · METHOD

Check if the treasure has been opened.

**Parameters**

- `TreasureObject` · `WoWObjectBase` The UUID of the treasure chest.

**Returns**

- `result` · `boolean` Whether the treasure is open.

## ModifyTreasureInteractionDistance

**Runtime** · Server

**Mode** · METHOD

Modify the interaction distance of the treasure chest.

**Parameters**

- `TreasureObject` · `WoWObjectBase` The UUID of the treasure chest.
- `Distance` · `number` The new interaction distance.

## OpenTreasure

**Runtime** · Server

**Mode** · METHOD

Force open a treasure chest.

**Parameters**

- `TreasureObject` · `WoWObjectBase` The UUID of the treasure chest.

## SetTreasureTeamCondition

**Runtime** · Server

**Mode** · METHOD

Set the team condition for the treasure chest.

**Parameters**

- `TreasureObject` · `WoWObjectBase` The UUID of the treasure chest.
- `TeamID` · `number` The team ID.

## SpawnTreasureAtPosition

**Runtime** · Server

**Mode** · METHOD

Spawn a treasure chest at the specified position.

**Parameters**

- `AssetID` · `TreasurePreset` The treasure asset ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `Rotation` · `Rotator` The angle of the treasure chest.
- `Location` · `Vector` The spawn location of the treasure chest.

**Returns**

- `result` · `WoWObjectBase|nil` The spawned treasure chest, or nil on failure.
