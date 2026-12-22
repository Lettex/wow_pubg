# WoWCustomCameraComponentBase

Env-facing WoWCustomCameraComponent wrapper for creative-mode camera components.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCustomCameraComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWCameraComponentBase`](WoWCameraComponentBase.md)

## Fields

### `FieldOfView` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

The horizontal field of view (in degrees) for this camera.

**Setter implementation**

`MakeCameraPropertySetter("FieldOfView")`

### `bUsePawnControlRotation` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether this camera uses pawn control rotation.

**Setter implementation**

`MakeCameraPropertySetter("bUsePawnControlRotation")`

## GetFieldOfView

**Runtime** · Server, Client

**Mode** · METHOD

Get the current field of view (in degrees) for this camera.

**Returns**

- `result` · `number` The current field of view in degrees.

## SetFieldOfView

**Runtime** · Server, Client

**Mode** · METHOD

Set the field of view (in degrees) for this camera.

**Parameters**

- `NewFOV` · `number` The new field of view in degrees.

**Returns**

- `result` · `nil` No return value.

## Example

[Lua example `WoWCustomCameraComponentBaseExample`](../Examples/12-WoWCustomCameraComponentBase.lua)

```lua
-- In the owning client actor, after its components are available:
-- local camera = self:GetComponentByName("CameraComponent")
-- WoWCustomCameraComponentBaseExample.Run(camera)
-- Use the actual component name configured for your actor.
---@class WoWCustomCameraComponentBaseExample
local WoWCustomCameraComponentBaseExample = {}

---Give an existing camera a wider view without pawn-controlled rotation.
---@param camera WoWCustomCameraComponentBase Live camera component owned by the actor.
function WoWCustomCameraComponentBaseExample.Run(camera)
    assert(WoWClient, "Run this example on the client")
    assert(camera, "A live camera component is required")

    -- Let the actor/component control rotation instead of pawn-control rotation.
    camera.bUsePawnControlRotation = false
    -- The horizontal field of view is measured in degrees.
    camera:SetFieldOfView(90)
    print("Camera FOV:", camera:GetFieldOfView())
    -- This configures the component; it does not switch the player's view target.
end

return WoWCustomCameraComponentBaseExample
```
