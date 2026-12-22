# FBox2D

Auto-generated wrapper for FBox2D

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FBox2D)

**Runtime** · Server, Client

**Group** · DataTypes

## Fields

### `Max` · `FVector2D`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Field `Max`

### `Min` · `FVector2D`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Field `Min`

### `bIsValid` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Field `bIsValid`

## ComputeSquaredDistanceToPoint

**Runtime** · Server, Client

**Mode** · METHOD

Calls ComputeSquaredDistanceToPoint.

**Parameters**

- `Point` · `FVector2D` Input 2D vector for `ComputeSquaredDistanceToPoint`.

## ExpandBy

**Runtime** · Server, Client

**Mode** · METHOD

Calls ExpandBy.

**Parameters**

- `W` · `number` Input numeric value for `ExpandBy`.

**Returns**

- `ret1` · `FBox2D` Resulting FBox2D.

## GetArea

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetArea.

## GetCenter

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetCenter.

**Returns**

- `ret1` · `FVector2D` Resulting 2D vector.

## GetCenterAndExtents

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetCenterAndExtents.

**Parameters**

- `center` · `FVector2D` Input 2D vector for `GetCenterAndExtents`.
- `Extents` · `FVector2D` X-axis value.

**Returns**

- `ret1` · `FVector2D` Resulting 2D vector.

## GetClosestPointTo

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetClosestPointTo.

**Parameters**

- `Point` · `FVector2D` Input 2D vector for `GetClosestPointTo`.

**Returns**

- `ret1` · `FVector2D` Resulting 2D vector.

## GetExtent

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetExtent.

**Returns**

- `ret1` · `FVector2D` Resulting 2D vector.

## GetSize

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetSize.

**Returns**

- `ret1` · `FVector2D` Resulting 2D vector.

## Init

**Runtime** · Server, Client

**Mode** · METHOD

Initializes value via Init.

## Intersect

**Runtime** · Server, Client

**Mode** · METHOD

Calls Intersect.

**Parameters**

- `other` · `FBox2D` Another value used for comparison or combination.

## IsInside

**Runtime** · Server, Client

**Mode** · METHOD

Checks condition via IsInside.

**Parameters**

- `TestPoint` · `FVector2D` Input 2D vector for `IsInside`.

## ShiftBy

**Runtime** · Server, Client

**Mode** · METHOD

Calls ShiftBy.

**Parameters**

- `Offset` · `FVector2D` Input 2D vector for `ShiftBy`.

**Returns**

- `ret1` · `FBox2D` Resulting FBox2D.

## ToString

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToString.

## clone

**Runtime** · Server, Client

**Mode** · METHOD

Creates a cloned copy of this value.

**Returns**

- `ret1` · `FBox2D` Resulting FBox2D.
