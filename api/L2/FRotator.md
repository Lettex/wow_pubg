# FRotator

Auto-generated wrapper for FRotator

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FRotator)

**Runtime** · Server, Client

**Group** · DataTypes

## Fields

### `Pitch` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Field `Pitch`

### `Roll` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Field `Roll`

### `Yaw` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Field `Yaw`

## Add

**Runtime** · Server, Client

**Mode** · METHOD

Adds data via Add.

**Parameters**

- `DeltaPitch` · `number` Input numeric value for `Add`.
- `DeltaYaw` · `number` Y-axis value.
- `DeltaRoll` · `number` Input numeric value for `Add`.

**Returns**

- `ret1` · `FRotator` Orientation rotator derived from this value.

## Clamp

**Runtime** · Server, Client

**Mode** · METHOD

Calls Clamp.

**Returns**

- `ret1` · `FRotator` Orientation rotator derived from this value.

## ContainsNaN

**Runtime** · Server, Client

**Mode** · METHOD

Calls ContainsNaN.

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

- `R` · `FRotator` Input rotator for `Equals`.
- `Tolerance` · `number` Tolerance value for floating-point comparison.

## Euler

**Runtime** · Server, Client

**Mode** · METHOD

Calls Euler.

**Returns**

- `ret1` · `FVector` Resulting vector.

## GetComponentForAxis

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetComponentForAxis.

**Parameters**

- `Axis` · `integer` Axis selector.

## GetDenormalized

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetDenormalized.

**Returns**

- `ret1` · `FRotator` Orientation rotator derived from this value.

## GetInverse

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetInverse.

**Returns**

- `ret1` · `FRotator` Orientation rotator derived from this value.

## GetNormalized

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetNormalized.

**Returns**

- `ret1` · `FRotator` Orientation rotator derived from this value.

## GetWindingAndRemainder

**Runtime** · Server, Client

**Mode** · METHOD

Gets data via GetWindingAndRemainder.

**Parameters**

- `Winding` · `FRotator` Input rotator for `GetWindingAndRemainder`.
- `Remainder` · `FRotator` Input rotator for `GetWindingAndRemainder`.

**Returns**

- `ret1` · `FRotator` Orientation rotator derived from this value.

## GridSnap

**Runtime** · Server, Client

**Mode** · METHOD

Calls GridSnap.

**Parameters**

- `RotGrid` · `FRotator` Grid size used for snapping.

**Returns**

- `ret1` · `FRotator` Orientation rotator derived from this value.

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

## RotateVector

**Runtime** · Server, Client

**Mode** · METHOD

Calls RotateVector.

**Parameters**

- `V` · `FVector` Input vector for `RotateVector`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## SetComponentForAxis

**Runtime** · Server, Client

**Mode** · METHOD

Sets data via SetComponentForAxis.

**Parameters**

- `Axis` · `integer` Axis selector.
- `Component` · `number` Component value.

## ToCompactString

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToCompactString.

## ToString

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToString.

## ToStringShort

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToStringShort.

## UnrotateVector

**Runtime** · Server, Client

**Mode** · METHOD

Calls UnrotateVector.

**Parameters**

- `V` · `FVector` Input vector for `UnrotateVector`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## Vector

**Runtime** · Server, Client

**Mode** · METHOD

Calls Vector.

**Returns**

- `ret1` · `FVector` Resulting vector.

## clone

**Runtime** · Server, Client

**Mode** · METHOD

Creates a cloned copy of this value.

**Returns**

- `ret1` · `FRotator` Orientation rotator derived from this value.

## Example

[Lua example `RotatorExampleGameMain`](../Examples/29-FRotator.lua)

```lua
-- RotatorExampleGameMain
-- Demonstrates basic FRotator wrapper access from sandbox.
-- The value below comes from the pawn's GetActorRotation(): its world rotation.
-- Pitch/Yaw/Roll are angles in degrees. A controller's control rotation describes
-- its aiming/control frame and need not equal the pawn's current rotation.
-- GetForwardVector converts this orientation into a direction, not a location.
-- Reading or editing a local rotation value does not rotate the pawn by itself.

---@class RotatorExampleGameMain:ServerGameMain
local RotatorExampleGameMain = {}

local CServerGameMain = require("EnvLua.Core.WoWGameMain")

function RotatorExampleGameMain:OnStart()
    RotatorExampleGameMain.__super.OnStart(self)
    print("[RotatorExampleGameMain] OnStart")
end

function RotatorExampleGameMain:OnGameProcessEvent(GameProcessType, Round, ...)
    if GameProcessType ~= Enum_GameProcessType.EnterGameProcess then
        return
    end

    print("[RotatorExampleGameMain] EnterGameProcess Round=" .. tostring(Round))
    local pawns = Game:GetAllPlayerPawns()
    if not pawns or pawns:Num() <= 0 then
        print("[RotatorExampleGameMain] no pawn found")
        return
    end

    local pawn = pawns:Get(0)
    if not pawn then
        return
    end

    local rotator = pawn:GetActorRotation()
    if not rotator then
        print("[RotatorExampleGameMain] rotator is nil")
        return
    end

    local forward = rotator:GetForwardVector()
    print(string.format(
        "[RotatorExampleGameMain] rotator=(%.2f, %.2f, %.2f) forward=%s",
        rotator.Pitch, rotator.Yaw, rotator.Roll, tostring(forward)
    ))
end

function RotatorExampleGameMain:OnDestroy()
    RotatorExampleGameMain.__super.OnDestroy(self)
    print("[RotatorExampleGameMain] OnDestroy")
end

local CRotatorExampleGameMain = WoWClass(CServerGameMain, nil, RotatorExampleGameMain)
return CRotatorExampleGameMain
```
