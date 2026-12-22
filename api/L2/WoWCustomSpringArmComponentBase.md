# WoWCustomSpringArmComponentBase

Env-facing WoWCustomSpringArmComponent wrapper for creative-mode spring arm components.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCustomSpringArmComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWSpringArmComponentBase`](WoWSpringArmComponentBase.md)

## Fields

### `CameraLagMaxDistance` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Maximum camera location lag distance.

**Setter implementation**

`MakeSpringArmPropertySetter("CameraLagMaxDistance")`

### `CameraLagMaxTimeStep` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Maximum time step used by camera lag.

**Setter implementation**

`MakeSpringArmPropertySetter("CameraLagMaxTimeStep")`

### `CameraLagSpeed` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Camera location lag speed.

**Setter implementation**

`MakeSpringArmPropertySetter("CameraLagSpeed")`

### `CameraRotationLagSpeed` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Camera rotation lag speed.

**Setter implementation**

`MakeSpringArmPropertySetter("CameraRotationLagSpeed")`

### `ProbeChannel` · `ECollisionChannel`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Collision channel used for spring arm probes.

**Setter implementation**

`MakeSpringArmPropertySetter("ProbeChannel")`

### `ProbeSize` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Probe sphere radius used for collision tests.

**Setter implementation**

`MakeSpringArmPropertySetter("ProbeSize")`

### `SocketOffset` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Offset at the end of the spring arm.

**Setter implementation**

`MakeSpringArmPropertySetter("SocketOffset")`

### `TargetArmLength` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Natural length of the spring arm.

**Setter implementation**

`MakeSpringArmPropertySetter("TargetArmLength")`

### `TargetOffset` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Offset at the start of the spring arm in world space.

**Setter implementation**

`MakeSpringArmPropertySetter("TargetOffset")`

### `bDoCollisionTest` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether to probe for collision and retract the arm.

**Setter implementation**

`MakeSpringArmPropertySetter("bDoCollisionTest")`

### `bEnableCameraLag` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether camera location lag is enabled.

**Setter implementation**

`MakeSpringArmPropertySetter("bEnableCameraLag")`

### `bEnableCameraRotationLag` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether camera rotation lag is enabled.

**Setter implementation**

`MakeSpringArmPropertySetter("bEnableCameraRotationLag")`

### `bInheritPitch` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether to inherit pitch from parent/control rotation.

**Setter implementation**

`MakeSpringArmPropertySetter("bInheritPitch")`

### `bInheritRoll` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether to inherit roll from parent/control rotation.

**Setter implementation**

`MakeSpringArmPropertySetter("bInheritRoll")`

### `bInheritYaw` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether to inherit yaw from parent/control rotation.

**Setter implementation**

`MakeSpringArmPropertySetter("bInheritYaw")`

### `bUsePawnControlRotation` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether the spring arm uses pawn control rotation.

**Setter implementation**

`MakeSpringArmPropertySetter("bUsePawnControlRotation")`

## Example

[Lua example `WoWCustomSpringArmComponentBaseExample`](../Examples/10-WoWCustomSpringArmComponentBase.lua)

```lua
-- In the owning client actor, after its components are available:
-- local arm = self:GetComponentByName("SpringArmComponent")
-- WoWCustomSpringArmComponentBaseExample.Run(arm)
-- Use the actual component name. A camera must already be attached to the boom.
---@class WoWCustomSpringArmComponentBaseExample
local WoWCustomSpringArmComponentBaseExample = {}

---Configure a six-meter camera boom that follows movement with positional lag.
---@param springArm WoWCustomSpringArmComponentBase Existing live spring arm component.
function WoWCustomSpringArmComponentBaseExample.Run(springArm)
    assert(WoWClient, "Run this example on the client")
    assert(springArm, "A live spring arm component is required")

    -- Component distances use centimeters: 600 cm is 6 m.
    -- Collision can shorten the boom below its natural length.
    springArm.TargetArmLength = 600
    springArm.bEnableCameraLag = true
    -- A higher lag speed follows movement more tightly.
    springArm.CameraLagSpeed = 10
    springArm.CameraLagMaxDistance = 100
    -- Maximum lag simulation time step, in seconds.
    springArm.CameraLagMaxTimeStep = 1 / 60

    print("Target arm length:", springArm.TargetArmLength)
end

return WoWCustomSpringArmComponentBaseExample
```
