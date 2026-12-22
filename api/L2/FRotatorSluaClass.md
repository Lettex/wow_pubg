# FRotatorSluaClass

Auto-generated global class wrapper for FRotator

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FRotatorSluaClass)

**Runtime** · Server, Client

**Group** · DataTypes

**Allowed globals** · `FRotator`

**Global wrapper aliases** · `FRotator`

## Fields

### `ZeroRotator` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `ZeroRotator` of type any.

## ClampAxis

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls ClampAxis.

**Parameters**

- `Angle` · `number` Angle value in degrees.

## CompressAxisToByte

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls CompressAxisToByte.

**Parameters**

- `Angle` · `number` Angle value in degrees.

## CompressAxisToShort

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls CompressAxisToShort.

**Parameters**

- `Angle` · `number` Angle value in degrees.

## DecompressAxisFromByte

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls DecompressAxisFromByte.

**Parameters**

- `Angle` · `integer` Angle value in degrees.

## DecompressAxisFromShort

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls DecompressAxisFromShort.

**Parameters**

- `Angle` · `integer` Angle value in degrees.

## MakeFromEuler

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls MakeFromEuler.

**Parameters**

- `Euler` · `FVector` Input vector for `MakeFromEuler`.

**Returns**

- `ret1` · `FRotator` Orientation rotator derived from this value.

## NormalizeAxis

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls NormalizeAxis.

**Parameters**

- `Angle` · `number` Angle value in degrees.

## __call

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

**Global callable names** · `FRotator`

[Global callable name] FRotator. Constructs a new value from the provided arguments.

**Parameters**

- `InF|InPitch` · `number` Optional input accepted by `__call`.
- `InYaw` · `number` Y-axis value.
- `InRoll` · `number` Input numeric value for `__call`.

**Returns**

- `ret1` · `FRotator` Orientation rotator derived from this value.
