# WoWCharacterBase

WoW character wrapper - character-specific information

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCharacterBase)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWPawnBase`](WoWPawnBase.md)

## GetCharacterMovement

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get character movement component.

**Returns**

- `CharacterMovement` · `WoWCharacterMovementComponentBase|nil` Character movement component instance.

## IsCrouched

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Check whether the character is currently crouched.

**Returns**

- `bIsCrouched` · `boolean` True when the character is crouched.

## IsFalling

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Check whether the character is currently falling.

**Returns**

- `bIsFalling` · `boolean` True when movement mode is falling.

## Example

[Lua example `WoWCharacterBaseExample`](../Examples/3-WoWCharacterBase.lua)

```lua
-- Setup: in the Advanced Editor PC interface, select the target Actor
-- and bind the corresponding script to that Actor. Saving a Lua file alone
-- does not attach it or make its lifecycle callbacks run.
-- Use the Actor type and client/server side specified below. Copy the example
-- callbacks into its editor-generated script and keep that script's class identity.

-- Client character script. Copy into an editor-generated WoWCharacter class.
-- Presets below require the matching Standard Quadruped skeleton.
---@class WoWCharacterBaseExample:WoWCharacter
local WoWCharacterBaseExample = {}

local WoWCharacter = require("EnvLua.Core.WoWCharacter")

-- Animation set for the dog character. All three presets below belong to the
-- "Standard Quadruped" family (see EnvLua/Preset/SkeletalAnimPreset.json),
-- matching the dog's four-legged skeleton.
--   1022 - Idle 1   [Standard Quadruped]
--   1026 - Run 1    [Standard Quadruped]  (use 1025 "Walk 1" for a slower gait)
--   1034 - Attack 1 [Standard Quadruped]  (alternates: 1035 / 1036)
local ANIMATION_CONFIG = {
    UpdateInterval = 0.1,
    MoveStartSpeed = 10,
    MoveStopSpeed = 5,
    Idle = { PresetKey = "61_SkeletalAnimPreset_1022", PlayRate = 1.0 },
    Move = { PresetKey = "61_SkeletalAnimPreset_1026", PlayRate = 1.0 },
    -- This example explicitly passes true to PlayAnimation. Duration controls how long we
    -- keep the "Attack" state on the client before falling back to Idle/Move.
    Attack = {
        PresetKey = "61_SkeletalAnimPreset_1034",
        PlayRate = 1.0,
        Duration = 1.0,
    },
}

--- Callback after Actor construction is complete.
function WoWCharacterBaseExample:OnPostConstruct()
    self._mesh = nil
    self._animationState = nil
    self._animationPlayed = false
    self._animationReady = false
    self._animationTimer = nil
    self._attackAnimationTimer = nil
    self._attackAnimationActive = false
    self._animationRevision = 0
    self._isMovingAnimation = false
    self._ended = false
end

--- Callback for Actor BeginPlay.
function WoWCharacterBaseExample:OnReceiveBeginPlay()
    self._animationReady = true
    self:_RefreshAnimation()
    if self._animationTimer == nil then
        self._animationTimer = self:AddTimer(ANIMATION_CONFIG.UpdateInterval, function()
            self:_RefreshAnimation()
        end, 0, ANIMATION_CONFIG.UpdateInterval)
    end
end

--- Callback for Actor EndPlay.
---@param EndPlayReason EndPlayReason End play reason.
function WoWCharacterBaseExample:OnReceiveEndPlay(EndPlayReason)
    self._ended = true
    self._animationReady = false
    self:_CancelAttackAnimation()
    self:_RemoveAnimationTimer("_animationTimer")
    self._mesh = nil
end

---Cancel the previous scheduled transition before replacing it.
---@param field string Timer field owned by this example.
function WoWCharacterBaseExample:_RemoveAnimationTimer(field)
    local timer = self[field]
    self[field] = nil
    if timer then self:RemoveTimer(timer) end
end

---Play only on state change; replaying every update would restart the clip.
---@param state string One of Idle, Move or Attack.
---@param restart boolean|nil Restart even when the state is unchanged.
---@return table config The selected animation configuration.
function WoWCharacterBaseExample:_PlayAnimationState(state, restart)
    local config = ANIMATION_CONFIG[state]
    if self._animationState ~= state or restart then
        self._animationState = state
        self._animationPlayed = false
    end
    if not self._animationReady or self._animationPlayed then
        return config
    end
    local mesh = self._mesh
    if not mesh or not mesh:IsValid() then
        mesh = self:GetComponentByName("Mesh")
        self._mesh = mesh
    end
    if not mesh or not mesh:IsValid() then
        return config
    end
    -- Preset resources use the project animation path. Native UE asset playback
    -- uses single-node mode; do not assume it preserves an Animation Blueprint.
    -- Preset looping depends on the project playback path. The legacy single-node
    -- fallback always loops; false is not a portable one-shot guarantee.
    mesh:SetPlayRate(config.PlayRate)
    mesh:PlayAnimation(AssetRef[config.PresetKey], true)
    -- This records a submitted request, not successful asynchronous asset loading.
    self._animationPlayed = true
    return config
end

-- Sample local velocity every 0.1 seconds and pick Idle / Move / Attack accordingly.
function WoWCharacterBaseExample:_RefreshAnimation()
    if self._ended or not self:IsValid() then return end
    if self._attackAnimationActive then
        self:_PlayAnimationState("Attack")
        return
    end
    local velocity = self:GetVelocity()
    -- Ignore vertical speed: this is a grounded quadruped locomotion example.
    -- The 10/5 cm/s start/stop thresholds prevent flicker near zero speed.
    local speedSquared = velocity.X * velocity.X + velocity.Y * velocity.Y
    local threshold = self._isMovingAnimation and ANIMATION_CONFIG.MoveStopSpeed
        or ANIMATION_CONFIG.MoveStartSpeed
    self._isMovingAnimation = speedSquared > threshold * threshold
    self:_PlayAnimationState(self._isMovingAnimation and "Move" or "Idle")
end

---Invalidate an older attack completion before starting a newer attack.
function WoWCharacterBaseExample:_CancelAttackAnimation()
    self._animationRevision = self._animationRevision + 1
    self._attackAnimationActive = false
    self:_RemoveAnimationTimer("_attackAnimationTimer")
end

-- Entry point for the attack visual on this client.
-- Called locally by the owning controller, or by a server multicast so every
-- client can play the swing animation. No damage logic here.
function WoWCharacterBaseExample:PlayAttackAnimation()
    if self._ended or not self._animationReady or not self:IsValid() then return end
    self:_CancelAttackAnimation()
    self._attackAnimationActive = true
    -- A stale completion must not interrupt the latest attack presentation.
    local revision = self._animationRevision
    local config = self:_PlayAnimationState("Attack", true)
    self._attackAnimationTimer = self:AddTimerOnce(config.Duration, function()
        if self._ended or not self:IsValid() or revision ~= self._animationRevision then return end
        self._attackAnimationTimer = nil
        self._attackAnimationActive = false
        self:_RefreshAnimation()
    end)
end

local CWoWCharacterBaseExample = WoWClass(WoWCharacter, nil, WoWCharacterBaseExample)
return CWoWCharacterBaseExample
```
