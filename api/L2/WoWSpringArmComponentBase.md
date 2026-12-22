# WoWSpringArmComponentBase

Spring Arm Component wrapper for exported camera boom interfaces.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWSpringArmComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWSceneComponentBase`](WoWSceneComponentBase.md)

## Fields

### `CameraLagMaxDistance` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Maximum camera location lag distance.

### `CameraLagMaxTimeStep` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Maximum time step used by camera lag.

### `CameraLagSpeed` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Camera location lag speed.

### `CameraRotationLagSpeed` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Camera rotation lag speed.

### `ProbeChannel` · `ECollisionChannel`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Collision channel used for spring arm probes.

### `ProbeSize` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Probe sphere radius used for collision tests.

### `SocketOffset` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Offset at the end of the spring arm.

### `TargetArmLength` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Natural length of the spring arm.

### `TargetOffset` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Offset at the start of the spring arm in world space.

### `bDoCollisionTest` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether to probe for collision and retract the arm.

### `bEnableCameraLag` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether camera location lag is enabled.

### `bEnableCameraRotationLag` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether camera rotation lag is enabled.

### `bInheritPitch` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether to inherit pitch from parent/control rotation.

### `bInheritRoll` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether to inherit roll from parent/control rotation.

### `bInheritYaw` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether to inherit yaw from parent/control rotation.

### `bUsePawnControlRotation` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether the spring arm uses pawn control rotation.

## GetSocketLocation

**Runtime** · Server, Client

**Mode** · METHOD

Get the world location for a named spring arm socket.

**Parameters**

- `SocketName` · `string` Socket name.

**Returns**

- `result` · `FVector` Socket location.

## GetSocketRotation

**Runtime** · Server, Client

**Mode** · METHOD

Get the world rotation for a named spring arm socket.

**Parameters**

- `SocketName` · `string` Socket name.

**Returns**

- `result` · `FRotator` Socket rotation.

## GetSocketTransform

**Runtime** · Server, Client

**Mode** · METHOD

Get the transform for a named spring arm socket.

**Parameters**

- `SocketName` · `string` Socket name.

**Returns**

- `result` · `FTransform` Socket transform.

## GetTargetRotation

**Runtime** · Server, Client

**Mode** · METHOD

Get the target rotation used by this spring arm.

**Returns**

- `result` · `FRotator` Target rotation.

## Example

[Lua example `WoWSpringArmComponentBaseExample`](../Examples/30-WoWSpringArmComponentBase.lua)

```lua
-- In the owning client actor, after its components are available:
-- local arm = self:GetComponentByName("SpringArmComponent")
-- WoWSpringArmComponentBaseExample.Run(arm)
-- Use the actual component name. A camera must already be attached to the boom.
---@class WoWSpringArmComponentBaseExample
local WoWSpringArmComponentBaseExample = {}

---Configure a six-meter camera boom that follows movement with positional lag.
---@param springArm WoWSpringArmComponentBase Existing live spring arm component.
---@param socketName string|nil Optional existing socket name; omit to skip socket queries.
function WoWSpringArmComponentBaseExample.Run(springArm, socketName)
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
    print("Target rotation:", springArm:GetTargetRotation())

    -- Query only a socket that exists on this component.
    if socketName ~= nil then
        assert(springArm:DoesSocketExist(socketName), "Socket does not exist")
        print("Socket location:", springArm:GetSocketLocation(socketName))
        print("Socket rotation:", springArm:GetSocketRotation(socketName))
        print("Socket transform:", springArm:GetSocketTransform(socketName))
    end
end

return WoWSpringArmComponentBaseExample
```
