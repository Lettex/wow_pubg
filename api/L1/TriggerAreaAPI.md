# TriggerAreaAPI

TriggerAreaAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/TriggerAreaAPI)

**Runtime** · Server

**Group** · Scene / Environment

## CopyTriggerArea

**Runtime** · Server

**Mode** · METHOD

Copy an existing trigger area to a new location.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area to copy.
- `Loc` · `FVector` The location for the copied trigger area.

**Returns**

- `result` · `WoWActorBase|nil` The copied trigger area, or nil if copy failed.

## CreateTriggerArea

**Runtime** · Server

**Mode** · METHOD

Create a trigger area at a specified position using a preset.

**Parameters**

- `PresetID` · `TriggerAreaPreset` Asset ID for the trigger area preset. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `Position` · `FVector` Spawn position in 3D vector (unit: meter).
- `Rotation` · `FRotator` The rotation of the trigger area.
- `VisibleInGame` · `boolean` Whether the trigger area is visible in game. Default is true.

**Returns**

- `result` · `WoWActorBase|nil` The created trigger area, or nil if creation failed.

## DestroyTriggerArea

**Runtime** · Server

**Mode** · METHOD

Destroy a trigger area.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area to destroy.

## GetAllTriggerAreas

**Runtime** · Server

**Mode** · METHOD

Get all trigger areas in the world.

**Returns**

- `result` · `WoWActorBase[]` List of all trigger areas.

## GetFakePlayersInTriggerArea

**Runtime** · Server

**Mode** · METHOD

Get all fake players within a trigger area.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area to query.

**Returns**

- `result` · `WoWCharacterBase[]` Array of fake players in the trigger area.

## GetInstancesInTriggerArea

**Runtime** · Server

**Mode** · METHOD

Get all component instances within a trigger area.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area to query.

**Returns**

- `result` · `number[]` List of instances in the trigger area.

## GetMonstersInTriggerArea

**Runtime** · Server

**Mode** · METHOD

Get all monsters within a trigger area.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area to query.

**Returns**

- `result` · `WoWCharacterBase[]` Array of monsters in the trigger area.

## GetPlayersInTriggerArea

**Runtime** · Server

**Mode** · METHOD

Get all players within a trigger area.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area to query.

**Returns**

- `result` · `WoWPlayerStateBase[]` Array of players in the trigger area.

## GetTriggerAreaCenter

**Runtime** · Server

**Mode** · METHOD

Get the center location of a trigger area.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area to query.

**Returns**

- `result` · `FVector|nil` The center location, or nil if not found.

## GetTriggerAreaRandomLocation

**Runtime** · Server

**Mode** · METHOD

Get a random location within a trigger area.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area.

**Returns**

- `result` · `FVector|nil` A random position within the trigger area, or nil if failed.

## GetTriggerAreaRotation

**Runtime** · Server

**Mode** · METHOD

Get the rotation of a trigger area.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area to query.

**Returns**

- `result` · `FRotator|nil` The rotation, or nil if not found.

## GetTriggerAreaScale

**Runtime** · Server

**Mode** · METHOD

Get the scale of a trigger area.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area to query.

**Returns**

- `result` · `FVector|nil` The scale factor, or nil if not found.

## GetTriggerAreaTag

**Runtime** · Server

**Mode** · METHOD

Get the tag of a trigger area.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area to query.

**Returns**

- `result` · `string|nil` The tag string, or nil if not found.

## IsActorInTriggerArea

**Runtime** · Server

**Mode** · METHOD

Check if an actor is inside a trigger area.

**Parameters**

- `ActorObject` · `WoWObjectBase` The actor to check.
- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area.

**Returns**

- `result` · `boolean` Whether the actor is inside the trigger area.

## IsPosInTriggerArea

**Runtime** · Server

**Mode** · METHOD

Check if a position is inside a trigger area.

**Parameters**

- `Pos` · `FVector` The position to check.
- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area.

**Returns**

- `result` · `boolean` Whether the position is inside the trigger area.

## SetTriggerAreaPosition

**Runtime** · Server

**Mode** · METHOD

Set the position of a trigger area.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area to set.
- `Loc` · `FVector` The new position.

## SetTriggerAreaRotation

**Runtime** · Server

**Mode** · METHOD

Set the rotation of a trigger area.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area to set.
- `Rot` · `FRotator` The new rotation.

## SetTriggerAreaSize

**Runtime** · Server

**Mode** · METHOD

Set the size of a trigger area.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area to set.
- `Scale` · `FVector` The new scale factor.

## SetTriggerAreaTag

**Runtime** · Server

**Mode** · METHOD

Set the tag of a trigger area.

**Parameters**

- `TriggerAreaUUID` · `WoWActorBase|number` The UUID of the trigger area to set.
- `Tag` · `string` The new tag string.
