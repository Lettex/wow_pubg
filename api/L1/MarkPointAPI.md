# MarkPointAPI

MarkPointAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/MarkPointAPI)

**Runtime** · Server

**Group** · Scene / Environment

## Destroy

**Runtime** · Server

**Mode** · METHOD

Destroy a mark point.

**Parameters**

- `MarkPointUUID` · `number` The UUID of the mark point to destroy.

## FindByTag

**Runtime** · Server

**Mode** · METHOD

Find mark points by tag.

**Parameters**

- `TagStr` · `string` The tag string to search.

**Returns**

- `result` · `WoWActorBase[]` Array of matching mark points.

## GetAll

**Runtime** · Server

**Mode** · METHOD

Get all mark points.

**Returns**

- `result` · `WoWActorBase[]` Array of all mark points.

## GetLoc

**Runtime** · Server

**Mode** · METHOD

Get the location of a mark point.

**Parameters**

- `MarkPointUUID` · `number` The UUID of the mark point to query.

**Returns**

- `result` · `FVector|nil` The location, or nil if not found.

## GetTag

**Runtime** · Server

**Mode** · METHOD

Get the tag of a mark point.

**Parameters**

- `MarkPointUUID` · `number` The UUID of the mark point to query.

**Returns**

- `result` · `string|nil` The tag string, or nil if not found.

## Move

**Runtime** · Server

**Mode** · METHOD

Move a mark point to a new location.

**Parameters**

- `MarkPointUUID` · `number` The UUID of the mark point to move.
- `Loc` · `FVector` The new location.

## SetTag

**Runtime** · Server

**Mode** · METHOD

Set the tag of a mark point.

**Parameters**

- `MarkPointUUID` · `number` The UUID of the mark point to set.
- `TagStr` · `string` The tag string.
