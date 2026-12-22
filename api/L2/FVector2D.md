# FVector2D

Auto-generated wrapper for FVector2D

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FVector2D)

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

## ClampAxes

**Runtime** · Server, Client

**Mode** · METHOD

Calls ClampAxes.

**Parameters**

- `MinAxis` · `number` Axis selector.
- `MaxAxis` · `number` Axis selector.

**Returns**

- `ret1` · `FVector2D` Resulting 2D vector.

## Component

**Runtime** · Server, Client

**Mode** · METHOD

Calls Component.

**Parameters**

- `Index` · `integer` Component index.

## ContainsNaN

**Runtime** · Server, Client

**Mode** · METHOD

Calls ContainsNaN.

## DiagnosticCheckNaN

**Runtime** · Server, Client

**Mode** · METHOD

Calls DiagnosticCheckNaN.

## Equals

**Runtime** · Server, Client

**Mode** · METHOD

Calls Equals.

**Parameters**

- `V` · `FVector2D` Input 2D vector for `Equals`.
- `Tolerance` · `number` Tolerance value for floating-point comparison.

## GetAbs

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetAbs.

**Returns**

- `ret1` · `FVector2D` Resulting 2D vector.

## GetAbsMax

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetAbsMax.

## GetMax

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetMax.

## GetMin

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetMin.

## GetRotated

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetRotated.

**Parameters**

- `AngleDeg` · `number` Angle value in degrees.

**Returns**

- `ret1` · `FVector2D` Resulting 2D vector.

## GetSafeNormal

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetSafeNormal.

**Parameters**

- `Tolerance` · `number` Tolerance value for floating-point comparison.

**Returns**

- `ret1` · `FVector2D` Resulting 2D vector.

## GetSignVector

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetSignVector.

**Returns**

- `ret1` · `FVector2D` Resulting 2D vector.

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

## IsZero

**Runtime** · Server, Client

**Mode** · METHOD

Checks condition via IsZero.

## Normalize

**Runtime** · Server, Client

**Mode** · METHOD

Calls Normalize.

**Parameters**

- `Tolerance` · `number` Tolerance value for floating-point comparison.

## RoundToVector

**Runtime** · Server, Client

**Mode** · METHOD

Calls RoundToVector.

**Returns**

- `ret1` · `FVector2D` Resulting 2D vector.

## Set

**Runtime** · Server, Client

**Mode** · METHOD

Sets data via Set.

**Parameters**

- `InX` · `number` X-axis value.
- `InY` · `number` Y-axis value.

## Size

**Runtime** · Server, Client

**Mode** · METHOD

Calls Size.

## SizeSquared

**Runtime** · Server, Client

**Mode** · METHOD

Calls SizeSquared.

## SphericalToUnitCartesian

**Runtime** · Server, Client

**Mode** · METHOD

Calls SphericalToUnitCartesian.

**Returns**

- `ret1` · `FVector` Resulting vector.

## ToDirectionAndLength

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToDirectionAndLength.

**Parameters**

- `OutDir` · `FVector2D` Input 2D vector for `ToDirectionAndLength`.
- `OutLength` · `number` Input numeric value for `ToDirectionAndLength`.

**Returns**

- `OutDir` · `FVector2D` Direction of the vector.
- `OutLength` · `number` Length of the vector.

## ToString

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToString.

## clone

**Runtime** · Server, Client

**Mode** · METHOD

Creates a cloned copy of this value.

**Returns**

- `ret1` · `FVector2D` Resulting 2D vector.
