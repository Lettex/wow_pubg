-- Host setup: in the Advanced Editor PC interface, select the target Actor
-- and bind its corresponding Actor script. Call this helper from that bound
-- script at the lifecycle point described below, passing the required objects.
-- This file exports helper functions; it is not an Actor lifecycle class to bind.

---@class WoWActorBaseExample
local Example = {}

-- Client camera-rig binding excerpt. Call after the intended character exists.
-- Pass that character explicitly: the first pawn in a list need not be local.
-- Current Wrapper metadata marks class queries deprecated. Use editor component
-- names when known; the class path below explains existing map compatibility.
---@param character WoWActorBase The actor that owns the camera and spring arm.
---@param cameraName string|nil Camera variable name configured in Actor Editor.
---@param springArmName string|nil Spring-arm variable name configured in Actor Editor.
---@return WoWCameraComponentBase|nil camera
---@return WoWSpringArmComponentBase|nil springArm
function Example.Run(character, cameraName, springArmName)
    assert(WoWClient, "Run on the client")
    if not character or not character:IsValid() then return nil, nil end

    -- import resolves a published Wrapper class to a wrapped UE class object.
    -- It does not spawn an actor, add a component, or load a Lua module.
    -- require("EnvLua.Core.WoWActor") has a different purpose: loading Lua code.
    local CameraClass = import("WoWCameraComponentBase")
    local SpringArmClass = import("WoWSpringArmComponentBase")

    ---@type WoWCameraComponentBase|nil
    local camera = cameraName and character:GetComponentByName(cameraName) or nil
    ---@type WoWSpringArmComponentBase|nil
    local springArm = springArmName and character:GetComponentByName(springArmName) or nil

    -- Preserve the map's name-first, class-fallback binding order.
    -- A class filter is the imported object, NOT the string containing its name.
    -- A preset AssetRef is a resource reference, not a component class filter.
    if not camera and CameraClass then
        camera = character:GetComponentByClass(CameraClass)
    end
    if not springArm and SpringArmClass then
        springArm = character:GetComponentByClass(SpringArmClass)
    end

    -- Import success does not mean this actor contains that component.
    -- Queries include derived classes and search this actor's owned components.
    -- With multiple matches, the first is not guaranteed to be the active camera.
    -- Named components must have the stated types; EmmyLua is not a runtime cast.
    if camera then print("Camera field of view:", camera.FieldOfView) end
    if springArm then
        print("Spring arm length:", springArm.TargetArmLength)
        print("Spring arm target rotation:", springArm:GetTargetRotation())
    end
    return camera, springArm
end

---Inspect candidates when the first class match is ambiguous.
---This enumeration extends the map's diagnostic binding flow using the current Wrapper.
---@param character WoWActorBase The actor whose components should be inspected.
---@return integer count Number of matching spring arms.
function Example.ListSpringArms(character)
    assert(WoWClient, "Run on the client")
    if not character or not character:IsValid() then return 0 end
    local SpringArmClass = import("WoWSpringArmComponentBase")
    if not SpringArmClass then return 0 end
    local components = character:GetComponentsByClass(SpringArmClass)
    if not components then return 0 end

    -- This is a wrapped UE array: Num()/Get(index), with indices starting at 0.
    -- Do not treat it as a 1-based Lua list or select an active camera by order.
    for index = 0, components:Num() - 1 do
        ---@type WoWSpringArmComponentBase
        local arm = components:Get(index)
        if arm and arm:IsValid() then
            -- GetName is the native UE object name, useful for diagnostics.
            -- It is NOT necessarily the variable name accepted by GetComponentByName.
            print("Spring arm candidate:", index, arm:GetName(), arm.TargetArmLength)
        end
    end
    return components:Num()
end

return Example
