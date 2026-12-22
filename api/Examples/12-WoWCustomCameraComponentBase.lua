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
