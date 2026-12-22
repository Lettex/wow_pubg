# FLinearColor

Auto-generated wrapper for FLinearColor

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FLinearColor)

**Runtime** · Server, Client

**Group** · DataTypes

## Fields

### `A` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Alpha channel component.

### `B` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Blue channel component.

### `G` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Green channel component.

### `R` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Red channel component.

## Component

**Runtime** · Server, Client

**Mode** · METHOD

Calls Component.

**Parameters**

- `Index` · `integer` Component index.

## CopyWithNewOpacity

**Runtime** · Server, Client

**Mode** · METHOD

Copies data via CopyWithNewOpacity.

**Parameters**

- `NewOpacicty` · `number` Y-axis value.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.

## Desaturate

**Runtime** · Server, Client

**Mode** · METHOD

Calls Desaturate.

**Parameters**

- `Desaturation` · `number` Input numeric value for `Desaturate`.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.

## Equals

**Runtime** · Server, Client

**Mode** · METHOD

Calls Equals.

**Parameters**

- `ColorB` · `FLinearColor` Input linear color for `Equals`.
- `Tolerance` · `number` Tolerance value for floating-point comparison.

## GetClamped

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetClamped.

**Parameters**

- `InMin` · `number` Minimum bound.
- `InMax` · `number` Maximum bound.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.

## GetLuminance

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetLuminance.

## GetMax

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetMax.

## GetMin

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetMin.

## HSVToLinearRGB

**Runtime** · Server, Client

**Mode** · METHOD

Calls HSVToLinearRGB.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.

## InitFromString

**Runtime** · Server, Client

**Mode** · METHOD

Initializes value via InitFromString.

**Parameters**

- `InSourceString` · `string` Source text input.

## IsAlmostBlack

**Runtime** · Server, Client

**Mode** · METHOD

Checks condition via IsAlmostBlack.

## LinearRGBToHSV

**Runtime** · Server, Client

**Mode** · METHOD

Calls LinearRGBToHSV.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.

## Quantize

**Runtime** · Server, Client

**Mode** · METHOD

Calls Quantize.

**Returns**

- `ret1` · `FColor` Resulting color.

## QuantizeFast

**Runtime** · Server, Client

**Mode** · METHOD

Calls QuantizeFast.

**Returns**

- `ret1` · `FColor` Resulting color.

## QuantizeRound

**Runtime** · Server, Client

**Mode** · METHOD

Calls QuantizeRound.

**Returns**

- `ret1` · `FColor` Resulting color.

## ToColorFast

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToColorFast.

**Parameters**

- `bSRGB` · `boolean` Input boolean for `ToColorFast`.

**Returns**

- `ret1` · `FColor` Resulting color.

## ToFColor

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToFColor.

**Parameters**

- `bSRGB` · `boolean` Input boolean for `ToFColor`.

**Returns**

- `ret1` · `FColor` Resulting color.

## ToRGBE

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToRGBE.

**Returns**

- `ret1` · `FColor` Resulting color.

## ToRGBEFast

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToRGBEFast.

**Returns**

- `ret1` · `FColor` Resulting color.

## ToString

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToString.

## clone

**Runtime** · Server, Client

**Mode** · METHOD

Creates a cloned copy of this value.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.
