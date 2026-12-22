---@class WoWKismetSystemLibraryExample
local Example = {}

-- Call after a player pawn exists, as in the game-start query demonstration.
---@param pawn WoWPawnBase The player pawn to trace from and exclude.
function Example.Run(pawn)
    -- import exposes a published class/library; it does not require a Lua module.
    -- These Kismet library functions use dot calls, with no component instance.
    local Kismet = import("WoWKismetSystemLibrary")
    if not Kismet then return end
    local start = pawn:K2_GetActorLocation()
    local forward = pawn:GetActorForwardVector()
    local finish = start + forward * 2000
    local ignored = {pawn}

    -- A channel query tests how each component RESPONDS to the selected channel.
    -- This Wrapper forwards ETraceTypeQuery indices to UE Kismet.
    -- Index 0 is TraceTypeQuery1, mapped to Visibility in this project.
    -- ECollisionChannel.ECC_Visibility is 3 and is NOT the same argument.
    local visibilityTraceType = 0
    -- false selects simple collision; authored collision geometry must exist.
    local channelHit, channelResult = Kismet.LineTraceSingle(
        start, finish, false, ignored, false, 0, visibilityTraceType)

    -- An object query filters by the components' OWN object types.
    -- Do not pass ECollisionChannel values here: object-query indices differ.
    -- WorldStatic/WorldDynamic happen to match; PhysicsBody is index 3 vs channel 5.
    local objectTypes = {CollisionObjectType.WorldStatic, CollisionObjectType.WorldDynamic}
    local objectHit, objectResult = Kismet.LineTraceSingleForObjects(
        start, finish, objectTypes, false, ignored)
    -- Read impact data only on a hit; a miss does not describe a surface.
    if channelHit then print("Channel hit:", channelResult.ImpactPoint) end
    if objectHit then print("Object hit:", objectResult.ImpactPoint) end
    return channelHit, channelResult, objectHit, objectResult
end

return Example
