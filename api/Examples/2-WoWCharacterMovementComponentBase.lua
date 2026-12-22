-- Host setup: in the Advanced Editor PC interface, select the target Actor
-- and bind its corresponding Actor script. Call this helper from that bound
-- script at the lifecycle point described below, passing the required objects.
-- This file exports helper functions; it is not an Actor lifecycle class to bind.

---@class WoWCharacterMovementComponentBaseExample
local Example = {}

-- Use from the server input manager when the game changes movement permission.
-- The source resolves the player's current pawn instead of retaining a stale pawn.
---@param playerState WoWPlayerStateBase
---@param enabled boolean false disables movement; true restores the source walk speeds.
function Example.Run(playerState, enabled)
    assert(not WoWClient, "Run on the server")
    local key = playerState:GetPlayerKey()
    local pawns = Game:GetAllPlayerPawns()
    -- This is a LuaArray: Num/Get use zero-based indices, unlike ipairs.
    for i = 0, pawns:Num() - 1 do
        local pawn = pawns:Get(i)
        local state = pawn:GetPlayerState()
        if state and state:GetPlayerKey() == key then
            local movement = pawn:GetCharacterMovement()
            if not movement then return end
            -- Current Wrapper exposes one NewMovementMode argument.
            -- Native movement modes: 0 = None, 1 = Walking. None stops movement.
            -- This restores ground walking, not a previous swim/fly/custom mode.
            -- MaxWalkSpeed is a speed limit in cm/s, not an immediate velocity.
            movement:SetMovementMode(enabled and 1 or 0)
            if enabled then
                movement.MaxWalkSpeed = 600
                movement.MaxWalkSpeedCrouched = 300
            end
            return
        end
    end
end

return Example
