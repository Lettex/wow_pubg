# PickupAPI

PickupAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/PickupAPI)

**Runtime** · Server

**Group** · Items / Pickup

## CheckPickupEnum

**Runtime** · Server

**Mode** · METHOD

Check if a pickup item is of the target preset type.

**Parameters**

- `PickupActor` · `WoWActorBase` The UUID of the pickup to check.
- `Enum` · `PickupPreset` The preset ID to check against.

**Returns**

- `result` · `boolean` Whether the pickup matches the preset type.

## CreatePickup

**Runtime** · Server

**Mode** · METHOD

Create a pickup item at a specified location with a specified type.

**Parameters**

- `Location` · `FVector` The spawn coordinates.
- `Enum` · `PickupPreset` Pickup preset ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)

**Returns**

- `result` · `WoWActorBase|nil` The created pickup, or nil if creation failed.

## DestroyPickup

**Runtime** · Server

**Mode** · METHOD

Destroy a specified pickup item.

**Parameters**

- `PickupActor` · `WoWActorBase` The UUID of the pickup to destroy.

## GetAllPickup

**Runtime** · Server

**Mode** · METHOD

Get a list of all pickup items in the game.

**Returns**

- `result` · `WoWActorBase[]` List of all pickup items.

## GetAllPickupByEnum

**Runtime** · Server

**Mode** · METHOD

Retrieve the list of pickup items of a specified preset type in the game.

**Parameters**

- `Enum` · `PickupPreset` Preset ID of the pickup items.

**Returns**

- `result` · `WoWActorBase[]` List of matching pickup items.

## GetPickupEnum

**Runtime** · Server

**Mode** · METHOD

Get the preset ID of a specified pickup item.

**Parameters**

- `PickupActor` · `WoWActorBase` The UUID of the pickup to query.

**Returns**

- `result` · `PickupPreset|nil` The preset ID, or nil if not found.

## GetPickupLocation

**Runtime** · Server

**Mode** · METHOD

Get the center coordinates of a specified pickup item.

**Parameters**

- `PickupActor` · `WoWActorBase` The UUID of the pickup to query.

**Returns**

- `result` · `FVector|nil` The location, or nil if not found.

## GetPickupTag

**Runtime** · Server

**Mode** · METHOD

Get the tag of a specified pickup item.

**Parameters**

- `PickupActor` · `WoWActorBase` The UUID of the pickup to query.

**Returns**

- `result` · `string|nil` The tag string, or nil if not found.

## SetPickupTag

**Runtime** · Server

**Mode** · METHOD

Modify the tag of a specified pickup item.

**Parameters**

- `PickupActor` · `WoWActorBase` The UUID of the pickup to set.
- `TagStr` · `string` The tag string.
