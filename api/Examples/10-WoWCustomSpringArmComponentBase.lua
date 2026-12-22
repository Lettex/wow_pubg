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
