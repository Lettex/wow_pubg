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
