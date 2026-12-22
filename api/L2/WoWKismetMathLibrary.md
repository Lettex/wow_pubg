# WoWKismetMathLibrary

Kismet Math Library API wrapper. Please import('WoWKismetMathLibrary') to use.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWKismetMathLibrary)

**Runtime** · Server, Client

**Group** · Utility

## Abs

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Abs.

**Parameters**

- `A` · `number` Parameter A.

**Returns**

- `AbsoluteValue` · `number` Absolute value of A.

## Acos

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Acos.

**Parameters**

- `A` · `number` Parameter A.

**Returns**

- `AcosValue` · `number` Inverse cosine value of A.

## Asin

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Asin.

**Parameters**

- `A` · `number` Parameter A.

**Returns**

- `AsinValue` · `number` Inverse sine value of A.

## Atan2

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Atan2.

**Parameters**

- `Y` · `number` Parameter Y.
- `X` · `number` Parameter X.

**Returns**

- `Atan2Value` · `number` Arctangent result for Y/X with quadrant handling.

## Clamp

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Clamp.

**Parameters**

- `Value` · `number` Parameter Value.
- `Min` · `number` Parameter Min.
- `Max` · `number` Parameter Max.

**Returns**

- `ClampedValue` · `number` Clamped value within [Min, Max].

## Cos

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Cos.

**Parameters**

- `A` · `number` Parameter A.

**Returns**

- `CosValue` · `number` Cosine value of A.

## FInterpTo

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method F Interp To.

**Parameters**

- `Current` · `number` Parameter Current.
- `Target` · `number` Parameter Target.
- `DeltaTime` · `number` Parameter DeltaTime.
- `InterpSpeed` · `number` Parameter InterpSpeed.

**Returns**

- `InterpolatedValue` · `number` Interpolated float value.

## FInterpTo_Constant

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method F Interp To Constant.

**Parameters**

- `Current` · `number` Parameter Current.
- `Target` · `number` Parameter Target.
- `DeltaTime` · `number` Parameter DeltaTime.
- `InterpSpeed` · `number` Parameter InterpSpeed.

**Returns**

- `InterpolatedValue` · `number` Constant-step interpolated float value.

## FindLookAtRotation

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Find Look At Rotation.

**Parameters**

- `Start` · `FVector` Parameter Start.
- `Target` · `FVector` Parameter Target.

**Returns**

- `LookAtRotation` · `FRotator` Rotation from Start to face Target.

## Lerp

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Lerp.

**Parameters**

- `A` · `number` Parameter A.
- `B` · `number` Parameter B.
- `Alpha` · `number` Parameter Alpha.

**Returns**

- `LerpedValue` · `number` Interpolated value between A and B.

## MapRangeClamped

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Map Range Clamped.

**Parameters**

- `Value` · `number` Parameter Value.
- `InRangeA` · `number` Parameter InRangeA.
- `InRangeB` · `number` Parameter InRangeB.
- `OutRangeA` · `number` Parameter OutRangeA.
- `OutRangeB` · `number` Parameter OutRangeB.

**Returns**

- `MappedValue` · `number` Mapped value clamped to output range.

## MapRangeUnclamped

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Map Range Unclamped.

**Parameters**

- `Value` · `number` Parameter Value.
- `InRangeA` · `number` Parameter InRangeA.
- `InRangeB` · `number` Parameter InRangeB.
- `OutRangeA` · `number` Parameter OutRangeA.
- `OutRangeB` · `number` Parameter OutRangeB.

**Returns**

- `MappedValue` · `number` Mapped value without output clamp.

## Max

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Max.

**Parameters**

- `A` · `number` Parameter A.
- `B` · `number` Parameter B.

**Returns**

- `MaxValue` · `number` Larger value between A and B.

## Min

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Min.

**Parameters**

- `A` · `number` Parameter A.
- `B` · `number` Parameter B.

**Returns**

- `MinValue` · `number` Smaller value between A and B.

## RInterpTo

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method R Interp To.

**Parameters**

- `Current` · `FRotator` Parameter Current.
- `Target` · `FRotator` Parameter Target.
- `DeltaTime` · `number` Parameter DeltaTime.
- `InterpSpeed` · `number` Parameter InterpSpeed.

**Returns**

- `InterpolatedRotation` · `FRotator` Interpolated rotator value.

## RandomBool

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Random Bool.

**Parameters**

- `Probability` · `number|nil` Parameter Probability.

**Returns**

- `bRandomResult` · `boolean` Random boolean result based on Probability.

## RandomFloatInRange

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Random Float In Range.

**Parameters**

- `Min` · `number` Parameter Min.
- `Max` · `number` Parameter Max.

**Returns**

- `RandomFloat` · `number` Random float within [Min, Max].

## RandomIntegerInRange

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Random Integer In Range.

**Parameters**

- `Min` · `integer` Parameter Min.
- `Max` · `integer` Parameter Max.

**Returns**

- `RandomInteger` · `integer` Random integer within [Min, Max].

## RandomUnitVector

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Random Unit Vector.

**Returns**

- `UnitVector` · `FVector` Random normalized direction vector.

## Sin

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Sin.

**Parameters**

- `A` · `number` Parameter A.

**Returns**

- `SinValue` · `number` Sine value of A.

## Tan

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Tan.

**Parameters**

- `A` · `number` Parameter A.

**Returns**

- `TanValue` · `number` Tangent value of A.

## VInterpTo

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method V Interp To.

**Parameters**

- `Current` · `FVector` Parameter Current.
- `Target` · `FVector` Parameter Target.
- `DeltaTime` · `number` Parameter DeltaTime.
- `InterpSpeed` · `number` Parameter InterpSpeed.

**Returns**

- `InterpolatedVector` · `FVector` Interpolated vector value.

## VInterpTo_Constant

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method V Interp To Constant.

**Parameters**

- `Current` · `FVector` Parameter Current.
- `Target` · `FVector` Parameter Target.
- `DeltaTime` · `number` Parameter DeltaTime.
- `InterpSpeed` · `number` Parameter InterpSpeed.

**Returns**

- `InterpolatedVector` · `FVector` Constant-step interpolated vector value.
