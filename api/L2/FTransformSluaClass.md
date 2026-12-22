# FTransformSluaClass

Auto-generated global class wrapper for FTransform

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FTransformSluaClass)

**Runtime** · Server, Client

**Group** · DataTypes

**Allowed globals** · `FTransform`

**Global wrapper aliases** · `FTransform`

## Fields

### `Identity` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `Identity` of type any.

## AddTranslations

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Adds data via AddTranslations.

**Parameters**

- `A` · `FTransform` Input transform for `AddTranslations`.
- `B` · `FTransform` Input transform for `AddTranslations`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## AnyHasNegativeScale

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls AnyHasNegativeScale.

**Parameters**

- `InScale3D` · `FVector` Input vector for `AnyHasNegativeScale`.
- `InOtherScale3D` · `FVector` Another value used for comparison or combination.

## AreRotationsEqual

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls AreRotationsEqual.

**Parameters**

- `A` · `FTransform` Input transform for `AreRotationsEqual`.
- `B` · `FTransform` Input transform for `AreRotationsEqual`.
- `Tolerance` · `number` Tolerance value for floating-point comparison.

## AreScale3DsEqual

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls AreScale3DsEqual.

**Parameters**

- `A` · `FTransform` Input transform for `AreScale3DsEqual`.
- `B` · `FTransform` Input transform for `AreScale3DsEqual`.
- `Tolerance` · `number` Tolerance value for floating-point comparison.

## AreTranslationsEqual

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls AreTranslationsEqual.

**Parameters**

- `A` · `FTransform` Input transform for `AreTranslationsEqual`.
- `B` · `FTransform` Input transform for `AreTranslationsEqual`.
- `Tolerance` · `number` Tolerance value for floating-point comparison.

## GetSafeScaleReciprocal

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Gets data via GetSafeScaleReciprocal.

**Parameters**

- `InScale` · `FVector` Input vector for `GetSafeScaleReciprocal`.
- `Tolerance` · `number` Tolerance value for floating-point comparison.

**Returns**

- `ret1` · `FVector` Resulting vector.

## SubtractTranslations

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls SubtractTranslations.

**Parameters**

- `A` · `FTransform` Input transform for `SubtractTranslations`.
- `B` · `FTransform` Input transform for `SubtractTranslations`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## __call

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

**Global callable names** · `FTransform`

[Global callable name] FTransform. Constructs a new value from the provided arguments.

**Parameters**

- `InTranslation|InRotation|InX` · `FVector|FRotator` Optional input accepted by `__call`.
- `InTranslation|InY` · `FVector` Optional input accepted by `__call`.
- `InScale3D|InZ` · `FVector` Optional input accepted by `__call`.
- `InTranslation` · `FVector` Input vector for `__call`.

**Returns**

- `ret1` · `FTransform` Resulting transform.
