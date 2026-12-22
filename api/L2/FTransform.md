# FTransform

Auto-generated wrapper for FTransform

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FTransform)

**Runtime** · Server, Client

**Group** · DataTypes

## AddToTranslation

**Runtime** · Server, Client

**Mode** · METHOD

Adds data via AddToTranslation.

**Parameters**

- `DeltaTranslation` · `FVector` Input vector for `AddToTranslation`.

## Blend

**Runtime** · Server, Client

**Mode** · METHOD

Calls Blend.

**Parameters**

- `Atom1` · `FTransform` Input transform for `Blend`.
- `Atom2` · `FTransform` Input transform for `Blend`.
- `Alpha` · `number` Alpha value.

## BlendWith

**Runtime** · Server, Client

**Mode** · METHOD

Calls BlendWith.

**Parameters**

- `OtherAtom` · `FTransform` Another value used for comparison or combination.
- `Alpha` · `number` Alpha value.

## ContainsNaN

**Runtime** · Server, Client

**Mode** · METHOD

Calls ContainsNaN.

## CopyRotation

**Runtime** · Server, Client

**Mode** · METHOD

Copies data via CopyRotation.

**Parameters**

- `Other` · `FTransform` Another value used for comparison or combination.

## CopyRotationPart

**Runtime** · Server, Client

**Mode** · METHOD

Copies data via CopyRotationPart.

**Parameters**

- `SrcBA` · `FTransform` Input transform for `CopyRotationPart`.

## CopyScale3D

**Runtime** · Server, Client

**Mode** · METHOD

Copies data via CopyScale3D.

**Parameters**

- `Other` · `FTransform` Another value used for comparison or combination.

## CopyTranslation

**Runtime** · Server, Client

**Mode** · METHOD

Copies data via CopyTranslation.

**Parameters**

- `Other` · `FTransform` Another value used for comparison or combination.

## CopyTranslationAndScale3D

**Runtime** · Server, Client

**Mode** · METHOD

Copies data via CopyTranslationAndScale3D.

**Parameters**

- `SrcBA` · `FTransform` Input transform for `CopyTranslationAndScale3D`.

## DebugPrint

**Runtime** · Server, Client

**Mode** · METHOD

Calls DebugPrint.

## DiagnosticCheckNaN_All

**Runtime** · Server, Client

**Mode** · METHOD

Calls DiagnosticCheckNaN_All.

## DiagnosticCheckNaN_Rotate

**Runtime** · Server, Client

**Mode** · METHOD

Calls DiagnosticCheckNaN_Rotate.

## DiagnosticCheckNaN_Scale3D

**Runtime** · Server, Client

**Mode** · METHOD

Calls DiagnosticCheckNaN_Scale3D.

## DiagnosticCheckNaN_Translate

**Runtime** · Server, Client

**Mode** · METHOD

Calls DiagnosticCheckNaN_Translate.

## DiagnosticCheck_IsValid

**Runtime** · Server, Client

**Mode** · METHOD

Calls DiagnosticCheck_IsValid.

## Equals

**Runtime** · Server, Client

**Mode** · METHOD

Calls Equals.

**Parameters**

- `Other` · `FTransform` Another value used for comparison or combination.
- `Tolerance` · `number` Tolerance value for floating-point comparison.

## EqualsNoScale

**Runtime** · Server, Client

**Mode** · METHOD

Calls EqualsNoScale.

**Parameters**

- `Other` · `FTransform` Another value used for comparison or combination.
- `Tolerance` · `number` Tolerance value for floating-point comparison.

## GetDeterminant

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetDeterminant.

## GetLocation

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetLocation.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GetMaximumAxisScale

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetMaximumAxisScale.

## GetMinimumAxisScale

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetMinimumAxisScale.

## GetRelativeTransform

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetRelativeTransform.

**Parameters**

- `Other` · `FTransform` Another value used for comparison or combination.

**Returns**

- `ret1` · `FTransform` Resulting transform.

## GetRelativeTransformReverse

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetRelativeTransformReverse.

**Parameters**

- `Other` · `FTransform` Another value used for comparison or combination.

**Returns**

- `ret1` · `FTransform` Resulting transform.

## GetScale3D

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetScale3D.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GetScaled

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetScaled.

**Parameters**

- `Scale` · `number` Input numeric value for `GetScaled`.

**Returns**

- `ret1` · `FTransform` Resulting transform.

## GetScaledAxis

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetScaledAxis.

**Parameters**

- `InAxis` · `integer` Axis selector.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GetTranslation

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetTranslation.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GetUnitAxis

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetUnitAxis.

**Parameters**

- `InAxis` · `integer` Axis selector.

**Returns**

- `ret1` · `FVector` Resulting vector.

## InitFromString

**Runtime** · Server, Client

**Mode** · METHOD

Initializes value via InitFromString.

**Parameters**

- `InSourceString` · `string` Source text input.

## Inverse

**Runtime** · Server, Client

**Mode** · METHOD

Calls Inverse.

**Returns**

- `ret1` · `FTransform` Resulting transform.

## InverseTransformPosition

**Runtime** · Server, Client

**Mode** · METHOD

Calls InverseTransformPosition.

**Parameters**

- `V` · `FVector` Input vector for `InverseTransformPosition`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## InverseTransformPositionNoScale

**Runtime** · Server, Client

**Mode** · METHOD

Calls InverseTransformPositionNoScale.

**Parameters**

- `V` · `FVector` Input vector for `InverseTransformPositionNoScale`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## InverseTransformVector

**Runtime** · Server, Client

**Mode** · METHOD

Calls InverseTransformVector.

**Parameters**

- `V` · `FVector` Input vector for `InverseTransformVector`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## InverseTransformVectorNoScale

**Runtime** · Server, Client

**Mode** · METHOD

Calls InverseTransformVectorNoScale.

**Parameters**

- `V` · `FVector` Input vector for `InverseTransformVectorNoScale`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## IsRotationNormalized

**Runtime** · Server, Client

**Mode** · METHOD

Checks condition via IsRotationNormalized.

## IsValid

**Runtime** · Server, Client

**Mode** · METHOD

Checks condition via IsValid.

## Mirror

**Runtime** · Server, Client

**Mode** · METHOD

Calls Mirror.

**Parameters**

- `MirrorAxis` · `integer` Axis selector.
- `FlipAxis` · `integer` Axis selector.

## MultiplyScale3D

**Runtime** · Server, Client

**Mode** · METHOD

Calls MultiplyScale3D.

**Parameters**

- `Scale3DMultiplier` · `FVector` Input vector for `MultiplyScale3D`.

## NormalizeRotation

**Runtime** · Server, Client

**Mode** · METHOD

Calls NormalizeRotation.

## RemoveScaling

**Runtime** · Server, Client

**Mode** · METHOD

Removes data via RemoveScaling.

**Parameters**

- `Tolerance` · `number` Tolerance value for floating-point comparison.

## RotationEquals

**Runtime** · Server, Client

**Mode** · METHOD

Calls RotationEquals.

**Parameters**

- `Other` · `FTransform` Another value used for comparison or combination.
- `Tolerance` · `number` Tolerance value for floating-point comparison.

## Rotator

**Runtime** · Server, Client

**Mode** · METHOD

Calls Rotator.

**Returns**

- `ret1` · `FRotator` Orientation rotator derived from this value.

## Scale3DEquals

**Runtime** · Server, Client

**Mode** · METHOD

Calls Scale3DEquals.

**Parameters**

- `Other` · `FTransform` Another value used for comparison or combination.
- `Tolerance` · `number` Tolerance value for floating-point comparison.

## ScaleTranslation

**Runtime** · Server, Client

**Mode** · METHOD

Calls ScaleTranslation.

**Parameters**

- `InScale3D` · `FVector` Input vector for `ScaleTranslation`.

## SetIdentity

**Runtime** · Server, Client

**Mode** · METHOD

Sets data via SetIdentity.

## SetLocation

**Runtime** · Server, Client

**Mode** · METHOD

Sets data via SetLocation.

**Parameters**

- `Origin` · `FVector` Input vector for `SetLocation`.

## SetScale3D

**Runtime** · Server, Client

**Mode** · METHOD

Sets data via SetScale3D.

**Parameters**

- `NewScale3D` · `FVector` Input vector for `SetScale3D`.

## SetToRelativeTransform

**Runtime** · Server, Client

**Mode** · METHOD

Sets data via SetToRelativeTransform.

**Parameters**

- `ParentTransform` · `FTransform` Input transform for `SetToRelativeTransform`.

## SetTranslation

**Runtime** · Server, Client

**Mode** · METHOD

Sets data via SetTranslation.

**Parameters**

- `NewTranslation` · `FVector` Input vector for `SetTranslation`.

## SetTranslationAndScale3D

**Runtime** · Server, Client

**Mode** · METHOD

Sets data via SetTranslationAndScale3D.

**Parameters**

- `NewTranslation` · `FVector` Input vector for `SetTranslationAndScale3D`.
- `NewScale3D` · `FVector` Input vector for `SetTranslationAndScale3D`.

## ToHumanReadableString

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToHumanReadableString.

## ToString

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToString.

## TransformPosition

**Runtime** · Server, Client

**Mode** · METHOD

Calls TransformPosition.

**Parameters**

- `V` · `FVector` Input vector for `TransformPosition`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## TransformPositionNoScale

**Runtime** · Server, Client

**Mode** · METHOD

Calls TransformPositionNoScale.

**Parameters**

- `V` · `FVector` Input vector for `TransformPositionNoScale`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## TransformVector

**Runtime** · Server, Client

**Mode** · METHOD

Calls TransformVector.

**Parameters**

- `V` · `FVector` Input vector for `TransformVector`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## TransformVectorNoScale

**Runtime** · Server, Client

**Mode** · METHOD

Calls TransformVectorNoScale.

**Parameters**

- `V` · `FVector` Input vector for `TransformVectorNoScale`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## TranslationEquals

**Runtime** · Server, Client

**Mode** · METHOD

Calls TranslationEquals.

**Parameters**

- `Other` · `FTransform` Another value used for comparison or combination.
- `Tolerance` · `number` Tolerance value for floating-point comparison.

## clone

**Runtime** · Server, Client

**Mode** · METHOD

Creates a cloned copy of this value.

**Returns**

- `ret1` · `FTransform` Resulting transform.

## Example

[Lua example `TransformExampleGameMain`](../Examples/32-FTransform.lua)

```lua
-- TransformExampleGameMain
-- Demonstrates basic FTransform wrapper access from sandbox.
-- The value below comes from pawn:GetTransform(), the Actor's world transform.
-- It groups translation, rotation and scale. GetLocation returns centimeters;
-- GetScale3D returns dimensionless scale factors, not the mesh's size in centimeters.
-- Component-relative and socket transforms may use other coordinate spaces.
-- Do not combine them with world positions without checking the producing API.
-- Reading this value does not apply a transform back to the Actor.

---@class TransformExampleGameMain:ServerGameMain
local TransformExampleGameMain = {}

local CServerGameMain = require("EnvLua.Core.WoWGameMain")

function TransformExampleGameMain:OnStart()
    TransformExampleGameMain.__super.OnStart(self)
    print("[TransformExampleGameMain] OnStart")
end

function TransformExampleGameMain:OnGameProcessEvent(GameProcessType, Round, ...)
    if GameProcessType ~= Enum_GameProcessType.EnterGameProcess then
        return
    end

    print("[TransformExampleGameMain] EnterGameProcess Round=" .. tostring(Round))
    local pawns = Game:GetAllPlayerPawns()
    if not pawns or pawns:Num() <= 0 then
        print("[TransformExampleGameMain] no pawn found")
        return
    end

    local pawn = pawns:Get(0)
    if not pawn then
        return
    end

    local transform = pawn:GetTransform()
    if not transform then
        print("[TransformExampleGameMain] transform is nil")
        return
    end

    local location = transform:GetLocation()
    local scale = transform:GetScale3D()
    print(string.format(
        "[TransformExampleGameMain] location=%s scale=%s",
        tostring(location), tostring(scale)
    ))
end

function TransformExampleGameMain:OnDestroy()
    TransformExampleGameMain.__super.OnDestroy(self)
    print("[TransformExampleGameMain] OnDestroy")
end

local CTransformExampleGameMain = WoWClass(CServerGameMain, nil, TransformExampleGameMain)
return CTransformExampleGameMain
```
