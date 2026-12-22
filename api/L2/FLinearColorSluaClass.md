# FLinearColorSluaClass

Auto-generated global class wrapper for FLinearColor

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FLinearColorSluaClass)

**Runtime** · Server, Client

**Group** · DataTypes

**Allowed globals** · `FLinearColor`

**Global wrapper aliases** · `FLinearColor`

## Fields

### `Black` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `Black` of type any.

### `Blue` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `Blue` of type any.

### `Gray` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `Gray` of type any.

### `Green` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `Green` of type any.

### `Red` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `Red` of type any.

### `Transparent` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `Transparent` of type any.

### `White` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `White` of type any.

### `Yellow` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `Yellow` of type any.

## Dist

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls Dist.

**Parameters**

- `V1` · `FLinearColor` Input linear color for `Dist`.
- `V2` · `FLinearColor` Input linear color for `Dist`.

## FGetHSV

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls FGetHSV.

**Parameters**

- `H` · `integer` Input integer value for `FGetHSV`.
- `S` · `integer` Input integer value for `FGetHSV`.
- `V` · `integer` Input integer value for `FGetHSV`.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.

## FromPow22Color

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls FromPow22Color.

**Parameters**

- `Color` · `FColor` Input color for `FromPow22Color`.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.

## FromSRGBColor

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls FromSRGBColor.

**Parameters**

- `Color` · `FColor` Input color for `FromSRGBColor`.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.

## LerpUsingHSV

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls LerpUsingHSV.

**Parameters**

- `From` · `FLinearColor` Input linear color for `LerpUsingHSV`.
- `To` · `FLinearColor` Input linear color for `LerpUsingHSV`.
- `Progress` · `number` Input numeric value for `LerpUsingHSV`.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.

## MakeFromColorTemperature

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls MakeFromColorTemperature.

**Parameters**

- `Temp` · `number` Input numeric value for `MakeFromColorTemperature`.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.

## MakeRandomColor

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls MakeRandomColor.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.

## __call

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

**Global callable names** · `FLinearColor`

[Global callable name] FLinearColor. Constructs a new value from the provided arguments.

**Parameters**

- `_a0|InR` · `integer|number` Optional input accepted by `__call`.
- `InG` · `number` Input numeric value for `__call`.
- `InB` · `number` Input numeric value for `__call`.
- `InA` · `number` Input numeric value for `__call`.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.
