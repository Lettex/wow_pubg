# WoWCameraComponentBase

Camera Component wrapper for exported camera interfaces.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCameraComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWSceneComponentBase`](WoWSceneComponentBase.md)

## Fields

### `FieldOfView` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

The horizontal field of view (in degrees) for this camera.

### `bUsePawnControlRotation` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether this camera uses pawn control rotation.

## AddOrUpdateBlendable

**Runtime** · Server, Client

**Mode** · METHOD

Add an object to the camera's blendables array, or update the weight if it already exists.

**Parameters**

- `Blendable` · `userdata` The blendable object (implements IBlendableInterface).
- `Weight` · `number` The blend weight for this blendable.

**Returns**

- `result` · `nil` No return value.

## RemoveBlendable

**Runtime** · Server, Client

**Mode** · METHOD

Remove a blendable object from the camera's blendables array.

**Parameters**

- `Blendable` · `userdata` The blendable object to remove.

**Returns**

- `result` · `nil` No return value.

## SetFieldOfView

**Runtime** · Server, Client

**Mode** · METHOD

Set the horizontal field of view (in degrees) for this camera.

**Parameters**

- `NewFOV` · `number` New field of view in degrees.

**Returns**

- `result` · `nil` No return value.

## Example

[Lua example `WoWCameraComponentBaseExample`](../Examples/11-WoWCameraComponentBase.lua)

```lua
-- In the owning client actor, after its components are available:
-- local camera = self:GetComponentByName("CameraComponent")
-- WoWCameraComponentBaseExample.Run(camera)
-- Use the actual component name configured for your actor.
---@class WoWCameraComponentBaseExample
local WoWCameraComponentBaseExample = {}

---Give an existing camera a wider view without pawn-controlled rotation.
---@param camera WoWCameraComponentBase Live camera component owned by the actor.
function WoWCameraComponentBaseExample.Run(camera)
    assert(WoWClient, "Run this example on the client")
    assert(camera, "A live camera component is required")

    -- Let the actor/component control rotation instead of pawn-control rotation.
    camera.bUsePawnControlRotation = false
    -- The horizontal field of view is measured in degrees.
    camera:SetFieldOfView(90)
    print("Camera FOV:", camera.FieldOfView)
    -- This configures the component; it does not switch the player's view target.
end

return WoWCameraComponentBaseExample
```
