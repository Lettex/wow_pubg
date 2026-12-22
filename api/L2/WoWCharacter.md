# WoWCharacter

Env-facing WoWCharacter wrapper for player inheritance and core helper methods.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCharacter)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWPawn`](WoWPawn.md), [`WoWCustomCharacterBase`](WoWCustomCharacterBase.md)

**Environment class** · `EnvLua.Core.WoWCharacter`

## Example

[Lua example `MonsterCharacterExample`](../Examples/34-WoWCharacter.lua)

```lua
-- Setup: in the Advanced Editor PC interface, select the corresponding Actor
-- and bind its SERVER script. Keep the editor-generated class identity when
-- copying these callbacks. Merely saving this file does not bind the script.
-- This is one half of a paired monster example; configure the Character's AI
-- Controller and matching navigation/animation assets as in the source map.
-- No client script or native Behavior Tree asset is implemented by this file.
-- Pair with MonsterAIControllerExample. Use a skeletal component named Mesh.
-- Animation AssetRef keys below are the source map's choices: verify the matching
-- exported skeletal animation presets and skeleton before using another Actor.
-- Playback explicitly requests looping. Attack ends by animation switching;
-- death ends by destruction. Duration is not a measured animation asset length.
-- OnTakeDamage returns the final damage to apply. Returning 0 here deliberately
-- suppresses native HP reduction while this script presents and destroys the
-- monster. Do not copy this return value into a normal HP-based damage handler.
-- The first damage callback kills this demo monster; it does not model armor/HP.

---@class MonsterCharacterExample:WoWCharacter
local MonsterCharacterExample = {}

local WoWCharacter = require("EnvLua.Core.WoWCharacter")

local ANIMATION_CONFIG = {
    UpdateInterval = 0.1,
    MoveStartSpeed = 10,
    MoveStopSpeed = 5,
    Idle = {
        { PresetKey = "61_SkeletalAnimPreset_1001", PlayRate = 1.0 },
        { PresetKey = "61_SkeletalAnimPreset_1002", PlayRate = 1.0 },
    },
    Move = {
        { PresetKey = "61_SkeletalAnimPreset_1007", PlayRate = 1.0 },
        { PresetKey = "61_SkeletalAnimPreset_1008", PlayRate = 1.0 },
    },
    Attack = {
        { PresetKey = "61_SkeletalAnimPreset_1031", PlayRate = 1.0, Duration = 1.0 },
        { PresetKey = "61_SkeletalAnimPreset_1032", PlayRate = 1.0, Duration = 1.0 },
        { PresetKey = "61_SkeletalAnimPreset_1033", PlayRate = 1.0, Duration = 1.0 },
    },
    Death = {
        { PresetKey = "61_SkeletalAnimPreset_1020", PlayRate = 1.0, Duration = 2.0 },
        { PresetKey = "61_SkeletalAnimPreset_1021", PlayRate = 1.0, Duration = 2.0 },
    },
}

function MonsterCharacterExample:OnPostConstruct()
    self._aiController = nil
    self._aiState = "Idle"
    self._mesh = nil
    self._animationState = nil
    self._animationConfig = nil
    self._animationPlayed = false
    self._animationReady = false
    self._animationTimer = nil
    self._attackAnimationTimer = nil
    self._deathTimer = nil
    self._attackAnimationActive = false
    self._animationRevision = 0
    self._isMovingAnimation = false
    self._isDying = false
    self._ended = false
end

---Start the source-map animation update timer after BeginPlay.
function MonsterCharacterExample:OnReceiveBeginPlay()
    print("MonsterCharacterExample:OnReceiveBeginPlay")
    self._animationReady = true
    self:_RefreshAnimation()
    if self._animationTimer == nil and not self._isDying then
        self._animationTimer = self:AddTimer(ANIMATION_CONFIG.UpdateInterval, function()
            self:_RefreshAnimation()
        end, 0, ANIMATION_CONFIG.UpdateInterval)
    end
end

---Store the paired controller so death can stop its pending attack.
function MonsterCharacterExample:BindAIController(controller)
    self._aiController = controller
end

---Expose delayed-death/end state to the paired controller.
function MonsterCharacterExample:IsDying()
    return self._isDying or self._ended
end

---Windup starts an attack animation; Cooldown preserves its recovery presentation.
function MonsterCharacterExample:OnAIStateChanged(state)
    if self:IsDying() then return end
    local previous = self._aiState
    self._aiState = state
    if state == "Windup" and previous ~= "Windup" then
        self:_BeginAttackAnimation()
    elseif state ~= "Windup" and state ~= "Cooldown" then
        self:_CancelAttackAnimation()
    end
    self:_RefreshAnimation()
end

---Remove only this script-owned timer and clear its reference.
function MonsterCharacterExample:_RemoveAnimationTimer(field)
    local timer = self[field]
    self[field] = nil
    if timer then self:RemoveTimer(timer) end
end

---Invalidate stale attack completion callbacks before changing animation state.
function MonsterCharacterExample:_CancelAttackAnimation()
    self._animationRevision = self._animationRevision + 1
    self._attackAnimationActive = false
    self:_RemoveAnimationTimer("_attackAnimationTimer")
end

---The configured duration is a presentation estimate, not the asset duration.
function MonsterCharacterExample:_BeginAttackAnimation()
    self:_CancelAttackAnimation()
    self._attackAnimationActive = true
    local revision = self._animationRevision
    local config = self:_PlayAnimationState("Attack", true)
    self._attackAnimationTimer = self:AddTimerOnce(config.Duration, function()
        if self:IsDying() or revision ~= self._animationRevision then return end
        self._attackAnimationTimer = nil
        self._attackAnimationActive = false
        self:_RefreshAnimation()
    end)
end

---Choose a source-map preset and play it on the editor component named Mesh.
function MonsterCharacterExample:_PlayAnimationState(state, restart)
    if self._animationState ~= state or restart then
        local pool = ANIMATION_CONFIG[state]
        self._animationState = state
        self._animationConfig = pool[math.random(1, #pool)]
        self._animationPlayed = false
    end
    if not self._animationReady or self._animationPlayed then
        return self._animationConfig
    end
    local mesh = self._mesh
    if not mesh or not mesh:IsValid() then
        mesh = self:GetComponentByName("Mesh")
        self._mesh = mesh
    end
    if not mesh or not mesh:IsValid() then
        return self._animationConfig
    end
    local config = self._animationConfig
    local presetID = AssetRef[config.PresetKey]
    mesh:SetPlayRate(config.PlayRate)
    mesh:PlayAnimation(presetID, true)
    self._animationPlayed = true
    return config
end

---Priority: Death, Attack, moving animation, Idle. Speed hysteresis avoids idle jitter.
function MonsterCharacterExample:_RefreshAnimation()
    if self._ended or not self:IsValid() then return end
    if self._isDying then
        self:_PlayAnimationState("Death")
        return
    end
    if self._attackAnimationActive then
        self:_PlayAnimationState("Attack")
        return
    end
    local moving = false
    if self._aiState == "Patrol" or self._aiState == "Chase" then
        local velocity = self:GetVelocity()
        local speedSquared = velocity.X * velocity.X + velocity.Y * velocity.Y
        local threshold = self._isMovingAnimation and ANIMATION_CONFIG.MoveStopSpeed
            or ANIMATION_CONFIG.MoveStartSpeed
        moving = speedSquared > threshold * threshold
    end
    self._isMovingAnimation = moving
    self:_PlayAnimationState(moving and "Move" or "Idle")
end

---@param EndPlayReason EndPlayReason
---Cancel timers and stop paired AI; delayed callbacks must not act on a removed Actor.
function MonsterCharacterExample:OnReceiveEndPlay(EndPlayReason)
    self._ended = true
    self._animationReady = false
    self:_CancelAttackAnimation()
    self:_RemoveAnimationTimer("_animationTimer")
    self:_RemoveAnimationTimer("_deathTimer")
    self:_StopBoundAI()
    self._mesh = nil
end

---Notify the paired controller before releasing the cross-script reference.
function MonsterCharacterExample:_StopBoundAI()
    local controller = self._aiController
    self._aiController = nil
    if controller and controller:IsValid() then
        controller:OnPawnDying(self)
    end
end

---Stop AI/movement, play Death, then destroy after the configured presentation duration.
function MonsterCharacterExample:_BeginDeath()
    if self:IsDying() then return end
    self._isDying = true
    self:_CancelAttackAnimation()
    self:_RemoveAnimationTimer("_animationTimer")
    self:_StopBoundAI()
    local movement = self:GetCharacterMovement()
    if movement and movement:IsValid() then
        movement:StopMovementImmediately()
    end
    local config = self:_PlayAnimationState("Death", true)
    self._deathTimer = self:AddTimerOnce(config.Duration, function()
        self._deathTimer = nil
        if not self._ended and self:IsValid() then
            CreativeGameAPI.DestroyActor(self)
        end
    end)
end

---Source design: the first damage callback starts death, even without an HP accumulator.
---@param Damage number
---@param DamageEvent FDamageEvent
---@param EventInstigator WoWController|nil
---@param DamageCauser WoWActorBase|nil
---@param HitResult FHitResult|nil
---@param DamageInfo WoWDamageInfo
---@return number finalDamage
function MonsterCharacterExample:OnTakeDamage(Damage, DamageEvent, EventInstigator, DamageCauser, HitResult, DamageInfo)
    if not self:IsDying() then
        print("MonsterCharacterExample:OnTakeDamage Damage:" .. tostring(Damage))
        self:_BeginDeath()
    end

    return 0
end

local CMonsterCharacterExample = WoWClass(WoWCharacter, nil, MonsterCharacterExample)
return CMonsterCharacterExample
```
