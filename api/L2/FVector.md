# FVector

FVector wrapper - 3D vector with X Y Z components

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FVector)

**Runtime** · Server, Client

**Group** · DataTypes

## Fields

### `X` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

X-axis component.

### `Y` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Y-axis component.

### `Z` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Z-axis component.

## AddBounded

**Runtime** · Server, Client

**Mode** · METHOD

Adds data via AddBounded.

**Parameters**

- `V` · `FVector` Input vector for `AddBounded`.
- `Radius` · `number` Radius value.

## AllComponentsEqual

**Runtime** · Server, Client

**Mode** · METHOD

Calls AllComponentsEqual.

**Parameters**

- `Tolerance` · `number` Tolerance value for floating-point comparison.

## BoundToCube

**Runtime** · Server, Client

**Mode** · METHOD

Calls BoundToCube.

**Parameters**

- `Radius` · `number` Radius value.

**Returns**

- `ret1` · `FVector` Resulting vector.

## Component

**Runtime** · Server, Client

**Mode** · METHOD

Calls Component.

**Parameters**

- `Index` · `integer` Component index.

## ComponentMax

**Runtime** · Server, Client

**Mode** · METHOD

Calls ComponentMax.

**Parameters**

- `Other` · `FVector` Another value used for comparison or combination.

**Returns**

- `ret1` · `FVector` Resulting vector.

## ComponentMin

**Runtime** · Server, Client

**Mode** · METHOD

Calls ComponentMin.

**Parameters**

- `Other` · `FVector` Another value used for comparison or combination.

**Returns**

- `ret1` · `FVector` Resulting vector.

## ContainsNaN

**Runtime** · Server, Client

**Mode** · METHOD

Calls ContainsNaN.

## CosineAngle2D

**Runtime** · Server, Client

**Mode** · METHOD

Calls CosineAngle2D.

**Parameters**

- `B` · `FVector` Input vector for `CosineAngle2D`.

## DiagnosticCheckNaN

**Runtime** · Server, Client

**Mode** · METHOD

Calls DiagnosticCheckNaN.

**Parameters**

- `Message` · `string` Diagnostic message text.

## Equals

**Runtime** · Server, Client

**Mode** · METHOD

Calls Equals.

**Parameters**

- `V` · `FVector` Input vector for `Equals`.
- `Tolerance` · `number` Tolerance value for floating-point comparison.

## FindBestAxisVectors

**Runtime** · Server, Client

**Mode** · METHOD

Finds result via FindBestAxisVectors.

**Parameters**

- `Axis1` · `FVector` Axis selector.
- `Axis2` · `FVector` Axis selector.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GetAbs

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetAbs.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GetAbsMax

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetAbsMax.

## GetAbsMin

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetAbsMin.

## GetClampedToMaxSize

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetClampedToMaxSize.

**Parameters**

- `MaxSize` · `number` Maximum bound.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GetClampedToMaxSize2D

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetClampedToMaxSize2D.

**Parameters**

- `MaxSize` · `number` Maximum bound.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GetClampedToSize

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetClampedToSize.

**Parameters**

- `Min` · `number` Minimum bound.
- `Max` · `number` Maximum bound.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GetClampedToSize2D

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetClampedToSize2D.

**Parameters**

- `Min` · `number` Minimum bound.
- `Max` · `number` Maximum bound.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GetComponentForAxis

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetComponentForAxis.

**Parameters**

- `Axis` · `integer` Axis selector.

## GetMax

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetMax.

## GetMin

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetMin.

## GetSafeNormal

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetSafeNormal.

**Parameters**

- `Tolerance` · `number` Tolerance value for floating-point comparison.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GetSafeNormal2D

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetSafeNormal2D.

**Parameters**

- `Tolerance` · `number` Tolerance value for floating-point comparison.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GetSignVector

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetSignVector.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GetUnsafeNormal

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetUnsafeNormal.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GridSnap

**Runtime** · Server, Client

**Mode** · METHOD

Calls GridSnap.

**Parameters**

- `GridSz` · `number` Grid size used for snapping.

**Returns**

- `ret1` · `FVector` Resulting vector.

## HeadingAngle

**Runtime** · Server, Client

**Mode** · METHOD

Calls HeadingAngle.

## InitFromString

**Runtime** · Server, Client

**Mode** · METHOD

Initializes value via InitFromString.

**Parameters**

- `InSourceString` · `string` Source text input.

## IsNearlyZero

**Runtime** · Server, Client

**Mode** · METHOD

Checks condition via IsNearlyZero.

**Parameters**

- `Tolerance` · `number` Tolerance value for floating-point comparison.

## IsNormalized

**Runtime** · Server, Client

**Mode** · METHOD

Checks condition via IsNormalized.

## IsUniform

**Runtime** · Server, Client

**Mode** · METHOD

Checks condition via IsUniform.

**Parameters**

- `Tolerance` · `number` Tolerance value for floating-point comparison.

## IsUnit

**Runtime** · Server, Client

**Mode** · METHOD

Checks condition via IsUnit.

**Parameters**

- `LengthSquaredTolerance` · `number` Tolerance value for floating-point comparison.

## IsZero

**Runtime** · Server, Client

**Mode** · METHOD

Checks condition via IsZero.

## MirrorByVector

**Runtime** · Server, Client

**Mode** · METHOD

Calls MirrorByVector.

**Parameters**

- `MirrorNormal` · `FVector` Reference normal vector.

**Returns**

- `ret1` · `FVector` Resulting vector.

## Normalize

**Runtime** · Server, Client

**Mode** · METHOD

Calls Normalize.

**Parameters**

- `Tolerance` · `number` Tolerance value for floating-point comparison.

## ProjectOnTo

**Runtime** · Server, Client

**Mode** · METHOD

Calls ProjectOnTo.

**Parameters**

- `A` · `FVector` Input vector for `ProjectOnTo`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## ProjectOnToNormal

**Runtime** · Server, Client

**Mode** · METHOD

Calls ProjectOnToNormal.

**Parameters**

- `Normal` · `FVector` Reference normal vector.

**Returns**

- `ret1` · `FVector` Resulting vector.

## Projection

**Runtime** · Server, Client

**Mode** · METHOD

Calls Projection.

**Returns**

- `ret1` · `FVector` Resulting vector.

## Reciprocal

**Runtime** · Server, Client

**Mode** · METHOD

Calls Reciprocal.

**Returns**

- `ret1` · `FVector` Resulting vector.

## RotateAngleAxis

**Runtime** · Server, Client

**Mode** · METHOD

Calls RotateAngleAxis.

**Parameters**

- `AngleDeg` · `number` Angle value in degrees.
- `Axis` · `FVector` Axis selector.

**Returns**

- `ret1` · `FVector` Resulting vector.

## Rotation

**Runtime** · Server, Client

**Mode** · METHOD

Calls Rotation.

**Returns**

- `ret1` · `FRotator` Orientation rotator derived from this value.

## Set

**Runtime** · Server, Client

**Mode** · METHOD

Sets data via Set.

**Parameters**

- `InX` · `number` X-axis value.
- `InY` · `number` Y-axis value.
- `InZ` · `number` Z-axis value.

## SetComponentForAxis

**Runtime** · Server, Client

**Mode** · METHOD

Sets data via SetComponentForAxis.

**Parameters**

- `Axis` · `integer` Axis selector.
- `Component` · `number` Component value.

## Size

**Runtime** · Server, Client

**Mode** · METHOD

Calls Size.

## Size2D

**Runtime** · Server, Client

**Mode** · METHOD

Calls Size2D.

## SizeSquared

**Runtime** · Server, Client

**Mode** · METHOD

Calls SizeSquared.

## SizeSquared2D

**Runtime** · Server, Client

**Mode** · METHOD

Calls SizeSquared2D.

## ToCompactString

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToCompactString.

## ToDirectionAndLength

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToDirectionAndLength.

**Parameters**

- `OutDir` · `FVector` Input vector for `ToDirectionAndLength`.
- `OutLength` · `number` Input numeric value for `ToDirectionAndLength`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## ToOrientationRotator

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToOrientationRotator.

**Returns**

- `ret1` · `FRotator` Orientation rotator derived from this value.

## ToString

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToString.

## ToStringShort

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToStringShort.

## UnitCartesianToSpherical

**Runtime** · Server, Client

**Mode** · METHOD

Calls UnitCartesianToSpherical.

**Returns**

- `ret1` · `FVector2D` Spherical coordinates converted from this unit vector

## UnwindEuler

**Runtime** · Server, Client

**Mode** · METHOD

Calls UnwindEuler.

## clone

**Runtime** · Server, Client

**Mode** · METHOD

Creates a cloned copy of this value.

**Returns**

- `ret1` · `FVector` Resulting vector.

## Example

[Lua example `VectorExampleGameMain`](../Examples/33-FVector.lua)

```lua
-- VectorExampleGameMain
-- Minimal GameMain example: FVector constructor/fields/operators/in-place methods.
-- Values can be constructed with FVector(x, y, z), or returned by APIs such as
-- actor:K2_GetActorLocation(), actor:GetActorForwardVector(), and actor:GetVelocity().
-- The same type represents different quantities: world positions use centimeters,
-- forward vectors are directions, and velocity uses centimeters per second.
-- A trace end can be built as position + forward * distanceInCentimeters.
-- Editing this local vector does not call an Actor movement setter.

---@class VectorExampleGameMain:WoWGameMain
local VectorExampleGameMain = {}

local CWoWGameMain = require("EnvLua.Core.WoWGameMain")

function VectorExampleGameMain:OnStart()
    VectorExampleGameMain.__super.OnStart(self)

    -- Constructor (__call) + in-place method
    local a = FVector(1, 2, 3)
    local normalized = a:Normalize(0.01)

    -- Common field access (instance read/write)
    a.X = 10
    a.Y = 20
    a.Z = 30

    -- Static fields on global FVector class
    local zero = FVector.ZeroVector
    local one = FVector.OneVector

    -- Operator metamethods
    local b = FVector(4, 5, 6)
    local c = a - b
    local d = a + b
    local eqSelf = (a == a)

    print(string.format(
        "[VectorExampleGameMain] OnStart: normalized=%s eqSelf=%s a=%s b=%s c=%s d=%s zero=%s one=%s",
        tostring(normalized),
        tostring(eqSelf),
        tostring(a),
        tostring(b),
        tostring(c),
        tostring(d),
        tostring(zero),
        tostring(one)
    ))
end

local CVectorExampleGameMain = WoWClass(CWoWGameMain, nil, VectorExampleGameMain)
return CVectorExampleGameMain
```
