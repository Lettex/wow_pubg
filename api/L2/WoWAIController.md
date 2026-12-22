# WoWAIController

Env-facing WoWAIController wrapper for player inheritance and core helper methods.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWAIController)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWCustomAIControllerBase`](WoWCustomAIControllerBase.md)

**Environment class** · `EnvLua.Core.WoWAIController`

## OnMoveCompleted

**Runtime** · Server

**Mode** · METHOD

**Implementable method**

Callback invoked when the current movement request driven by this AI Controller completes (reached destination, blocked, aborted, etc.). Server-only.

**Parameters**

- `RequestID` · `FAIRequestID` Identifier of the move request that has just completed.
- `Result` · `Enum_PathFollowingResult` Completion result. Valid values: Success, Blocked, OffPath, Aborted, Invalid.

## OnPossess

**Runtime** · Server

**Mode** · METHOD

**Implementable method**

Callback invoked when this AI Controller possesses a Pawn. Server-only. Override to run initialization logic bound to the newly possessed Pawn.

**Parameters**

- `PossessedPawn` · `WoWPawn` The Pawn that has just been possessed by this AI Controller.

## OnUnpossess

**Runtime** · Server

**Mode** · METHOD

**Implementable method**

Callback invoked after this AI Controller has released (unpossessed) a Pawn. Server-only. Override to clean up state bound to the previously possessed Pawn.

**Parameters**

- `UnpossessedPawn` · `WoWPawn` The Pawn that has just been unpossessed by this AI Controller.

## Example

[Lua example `MonsterAIControllerExample`](../Examples/5-WoWAIController.lua)

```lua
-- Setup: in the Advanced Editor PC interface, select the corresponding Actor
-- and bind its SERVER script. Keep the editor-generated class identity when
-- copying these callbacks. Merely saving this file does not bind the script.
-- This is one half of a paired monster example; configure the Character's AI
-- Controller and matching navigation/animation assets as in the source map.
-- No client script or native Behavior Tree asset is implemented by this file.
-- Pair with MonsterCharacterExample. Sight must be configured in the editor;
-- navigation coverage and a movable Character are required for pathfinding.
-- This is a Lua state machine, despite the source map's behavior-tree title.
-- Source values: patrol 5m, sight 7m / loss 8m, half-FOV 45 degrees,
-- attack trigger 2m, hit range 7.5m, chase acceptance 0.8m, abandon radius 15m.
-- The larger hit range is the map's attack design, not a generic melee default.
-- The 0.5s startup delay is the map's heuristic, NOT proof the Pawn has landed.
-- Navigation failure falls back to a direct move for source-map diagnostics;
-- that fallback does not guarantee obstacle avoidance or a reachable destination.
-- OnMoveCompleted Result 0 means Success; MoveToLocation return 0 means Failed.
-- Patrol completion preserves the source's rest/retry behavior for all results.
-- Targets are filtered by life/range; configure perception affiliations in editor.

---@class MonsterAIControllerExample:WoWAIController
local MonsterAIControllerExample = {}

local WoWAIController = require("EnvLua.Core.WoWAIController")

-- =====================================================================

-- =====================================================================
local M                    = 100

local PATROL_RADIUS        = 5 * M
local SIGHT_RADIUS         = 7 * M
local LOSE_SIGHT_RADIUS    = SIGHT_RADIUS + 1 * M
local SIGHT_FOV_HALF       = 45
local ATTACK_TRIGGER_DIST  = 2 * M
local ATTACK_HIT_DIST      = 7.5 * M

local CHASE_ACCEPT_DIST    = 0.8 * M

local ABANDON_DIST         = PATROL_RADIUS + 10 * M

local ATTACK_WINDUP        = 0.5
local ATTACK_COOLDOWN      = 2.0
local ATTACK_DAMAGE        = 20

local TICK_INTERVAL        = 0.2
local PATROL_REST_MIN      = 0.5
local PATROL_REST_MAX      = 2.0
 
local STATE = {
    Idle     = 0,
    Patrol   = 1,
    Chase    = 2,
    Windup   = 3,
    Cooldown = 4,
}
    
-- =====================================================================

-- =====================================================================
 
--- Callback after Actor construction is complete.
function MonsterAIControllerExample:OnPostConstruct()
    self._state          = STATE.Idle
    self._patrolCenter   = nil
    self._targetActor    = nil
    self._tickTimer      = nil
    self._windupTimer    = nil
    self._cooldownTimer  = nil
    self._patrolRestTimer= nil
    self._startupTimer   = nil
    self._controlledPawn = nil
    self._aiRunning      = false
    self._aiRevision     = 0
    self._attackRevision = 0
end

local STATE_NAME = {
    [STATE.Idle] = "Idle",
    [STATE.Patrol] = "Patrol",
    [STATE.Chase] = "Chase",
    [STATE.Windup] = "Windup",
    [STATE.Cooldown] = "Cooldown",
}

---Notify the paired Character so AI and animation share state transitions.
function MonsterAIControllerExample:_SetState(state)
    self._state = state
    local pawn = self._controlledPawn
    if pawn and pawn:IsValid() and type(pawn.OnAIStateChanged) == "function" then
        pawn:OnAIStateChanged(STATE_NAME[state])
    end
end

---Reject stopped AI, released Pawns and the paired death presentation.
function MonsterAIControllerExample:_CanRunAI()
    local pawn = self._controlledPawn
    return self._aiRunning and pawn ~= nil and pawn:IsValid()
        and pawn == self:K2_GetPawn()
        and not (type(pawn.IsDying) == "function" and pawn:IsDying())
end

---The paired Character calls this before delayed destruction.
function MonsterAIControllerExample:OnPawnDying(pawn)
    if pawn == self._controlledPawn then self:_StopAI() end
end

--- Callback for Actor BeginPlay.
---Configure editor-provided Sight perception and register its event once.
function MonsterAIControllerExample:OnReceiveBeginPlay()
    print("[MonsterAIControllerExample] OnReceiveBeginPlay")

    local cfg = self:GetPerceptionConfig()
    if cfg then
        cfg.SightRadius                 = SIGHT_RADIUS
        cfg.LoseSightRadius             = LOSE_SIGHT_RADIUS
        cfg.PeripheralVisionAngleDegrees= SIGHT_FOV_HALF
        self:SetPerceptionConfig(cfg)
    end

    self:AddEnvControlEvent(self, "OnTargetPerceptionUpdated",
        self._OnPerceptionUpdated, self)
end

--- Callback for Actor EndPlay.
---@param EndPlayReason EndPlayReason
---Cancel timers and stop paired AI; delayed callbacks must not act on a removed Actor.
function MonsterAIControllerExample:OnReceiveEndPlay(EndPlayReason)
    print("[MonsterAIControllerExample] OnReceiveEndPlay")
    self:_StopAI()
end
 
---@param PossessedPawn WoWPawn
---Capture a copy of the spawn center and start the owned timers for this Pawn.
function MonsterAIControllerExample:OnPossess(PossessedPawn)
    print("[MonsterAIControllerExample] OnPossess PossessedPawn:" .. tostring(PossessedPawn))
    self:_StopAI()
    if not PossessedPawn or not PossessedPawn:IsValid() then
        return
    end
    if type(PossessedPawn.IsDying) == "function" and PossessedPawn:IsDying() then
        return
    end
    self._controlledPawn = PossessedPawn
    self._aiRunning = true
    if type(PossessedPawn.BindAIController) == "function" then
        PossessedPawn:BindAIController(self)
    end
    self:_SetState(STATE.Idle)

    local loc = PossessedPawn:K2_GetActorLocation()
    self._patrolCenter = Game:ConstructFVectorByLuaTable({
        X = loc.X, Y = loc.Y, Z = loc.Z
    })
    print("[MonsterAIControllerExample] Patrol center X=" .. tostring(self._patrolCenter.X) ..
          " Y=" .. tostring(self._patrolCenter.Y) ..
          " Z=" .. tostring(self._patrolCenter.Z))

    self:_StartTick()

    local revision = self._aiRevision
    self._startupTimer = self:AddTimerOnce(0.5, function()
        if revision ~= self._aiRevision or not self:_CanRunAI() then return end
        self._startupTimer = nil
        local pawn = self:K2_GetPawn()
        if pawn and pawn:IsValid() and self._patrolCenter then
            local pLoc = pawn:K2_GetActorLocation()
            self._patrolCenter = Game:ConstructFVectorByLuaTable({
                X = self._patrolCenter.X,
                Y = self._patrolCenter.Y,
                Z = pLoc.Z,
            })
            print("[MonsterAIControllerExample] Patrol center Z refreshed to " .. tostring(pLoc.Z))
        end
        self:_EnterPatrol()
    end)
end

---Cancel work for the old Pawn before another possession can start.
function MonsterAIControllerExample:OnUnpossess(UnpossessedPawn)
    print("[MonsterAIControllerExample] OnUnpossess")
    self:_StopAI()
end

---Handle movement completion. Request return codes and completion codes are different enums.
function MonsterAIControllerExample:OnMoveCompleted(RequestID, Result)
    if not self:_CanRunAI() then return end
    local pawn = self:K2_GetPawn()
    local pawnLoc = pawn and pawn:IsValid() and pawn:K2_GetActorLocation() or nil
    print("[MonsterAIControllerExample] OnMoveCompleted Result=" .. tostring(Result) ..
          " state=" .. tostring(self._state) ..
          (pawnLoc and (" pawnPos=(" .. tostring(pawnLoc.X) .. "," .. tostring(pawnLoc.Y) .. "," .. tostring(pawnLoc.Z) .. ")") or ""))
    if self._state == STATE.Patrol then

        if self._patrolRestTimer then self:RemoveTimer(self._patrolRestTimer) end
        local rest = math.random() * (PATROL_REST_MAX - PATROL_REST_MIN) + PATROL_REST_MIN
        local revision = self._aiRevision
        local timer
        timer = self:AddTimerOnce(rest, function()
            if revision ~= self._aiRevision or self._patrolRestTimer ~= timer then return end
            self._patrolRestTimer = nil
            if self:_CanRunAI() and self._state == STATE.Patrol then
                self:_EnterPatrol()
            end
        end)
        self._patrolRestTimer = timer
    elseif self._state == STATE.Chase then

        local target = self._targetActor
        if target and target:IsValid() and Game:IsAlive(target)
           and Result == 0 then  -- 0 = Success
            self:_StartAttack()
        end
    end
end

-- =====================================================================

-- =====================================================================

---Check object validity, gameplay life state and the paired delayed-death flag.
function MonsterAIControllerExample:_IsLivingTarget(actor)
    return actor ~= nil and actor:IsValid() and Game:IsAlive(actor)
        and not (type(actor.IsDying) == "function" and actor:IsDying())
end

---Limit targets by distance from the saved patrol center.
function MonsterAIControllerExample:_IsTargetEngageable(actor)
    if not self:_IsLivingTarget(actor) then return false end
    if not self._patrolCenter then return false end
    local d = self:_DistToPatrolCenter(actor:K2_GetActorLocation())
    return d <= ABANDON_DIST
end

---Enter chase when sensed; cancel the active attack when that target is lost.
---@param Actor WoWActorBase
---@param Stimulus FAIStimulus
function MonsterAIControllerExample:_OnPerceptionUpdated(Actor, Stimulus)
    if not self:_CanRunAI() then return end
    if not Actor or not Actor:IsValid() then return end
    local sensed = Stimulus and Stimulus.bSuccessfullySensed or false
    print("[MonsterAIControllerExample] Perception Actor:" .. tostring(Actor) ..
          " sensed:" .. tostring(sensed) ..
          " state:" .. tostring(self._state))

    if sensed then

        if self._state == STATE.Patrol and self:_IsTargetEngageable(Actor) then
            self:_EnterChase(Actor)
        end
    else

        if self._targetActor == Actor and
           (self._state == STATE.Chase or self._state == STATE.Windup or self._state == STATE.Cooldown) then
            print("[MonsterAIControllerExample] Target lost by perception, back to patrol")
            self:_AbortAttackTimers()
            self:_EnterPatrol(true)
        end
    end
end

-- =====================================================================

-- =====================================================================

---Use the source 0.2-second update interval; perception remains event driven.
function MonsterAIControllerExample:_StartTick()
    if self._tickTimer == nil then
        self._tickTimer = self:AddTimer(TICK_INTERVAL, function()
            self:_OnTick()
        end, 0, TICK_INTERVAL)
    end
end

---Only Chase needs distance/retry updates; attack stages wait for timers.
function MonsterAIControllerExample:_OnTick()
    if not self:_CanRunAI() then return end

    if self._state == STATE.Chase then
        self:_UpdateChase()
    end

end

-- =====================================================================

-- =====================================================================

---Use sqrt(random) for uniform disk sampling and current Pawn Z for navigation.
function MonsterAIControllerExample:_PickRandomPatrolPoint()
    local c = self._patrolCenter
    local pawn = self:K2_GetPawn()
    local baseZ = c.Z
    if pawn and pawn:IsValid() then
        baseZ = pawn:K2_GetActorLocation().Z
    end
    local angle = math.random() * math.pi * 2
    local dist  = math.sqrt(math.random()) * PATROL_RADIUS
    return Game:ConstructFVectorByLuaTable({
        X = c.X + math.cos(angle) * dist,
        Y = c.Y + math.sin(angle) * dist,
        Z = baseZ,
    })
end

---Check currently sensed targets before requesting a patrol/return-home move.
function MonsterAIControllerExample:_EnterPatrol(returnHome)
    if not self:_CanRunAI() then return end
    self:_AbortAttackTimers()
    if self._patrolRestTimer then
        self:RemoveTimer(self._patrolRestTimer)
        self._patrolRestTimer = nil
    end
    self:_SetState(STATE.Patrol)
    self._targetActor = nil
    self:ClearFocus()

    local sensed = self:_PickSensedTarget()
    if sensed then
        self:_EnterChase(sensed)
        return
    end

    local dest
    if returnHome and self._patrolCenter then
        dest = self._patrolCenter
        print("[MonsterAIControllerExample] Return home")
    else
        dest = self:_PickRandomPatrolPoint()
    end

    -- MoveToLocation(Dest, AcceptanceRadius, bStopOnOverlap, bUsePathfinding,
    --                bProjectDestinationToNavigation, bCanStrafe, FilterClass, bAllowPartialPath)
    local ret = self:MoveToLocation(dest, 50, false, true, true, false, nil, true)
    local pawn = self:K2_GetPawn()
    local pawnLoc = pawn and pawn:IsValid() and pawn:K2_GetActorLocation() or nil
    print("[MonsterAIControllerExample] Enter Patrol dest=(" ..
          tostring(dest.X) .. "," .. tostring(dest.Y) .. "," .. tostring(dest.Z) ..
          ") pawnPos=(" ..
          (pawnLoc and (tostring(pawnLoc.X) .. "," .. tostring(pawnLoc.Y) .. "," .. tostring(pawnLoc.Z)) or "nil") ..
          ") MoveRet=" .. tostring(ret))

    if ret == 0 then  -- Failed
        local ret2 = self:MoveToLocation(dest, 50, false, false, false, false, nil, true)
        print("[MonsterAIControllerExample] Fallback MoveToLocation (no pathfinding) ret=" .. tostring(ret2))
    end
end

---LastPerceptionActors is a wrapper-converted Lua list, indexed from 1.
function MonsterAIControllerExample:_PickSensedTarget()
    local list = self.LastPerceptionActors
    if not list then return nil end
    for i = 1, #list do
        local actor = list[i]
        if actor and actor:IsValid()
           and Game:IsAlive(actor)
           and self:HasActiveStimulus(actor)
           and self:_IsTargetEngageable(actor) then
            return actor
        end
    end
    return nil
end

-- =====================================================================

-- =====================================================================

---Keep acceptance radius below the attack trigger and disable capsule-radius addition.
function MonsterAIControllerExample:_EnterChase(target)
    if not self:_CanRunAI() or not self:_IsTargetEngageable(target) then return end
    self:_AbortAttackTimers()
    self._targetActor = target
    self:_SetState(STATE.Chase)

    if self._patrolRestTimer then
        self:RemoveTimer(self._patrolRestTimer)
        self._patrolRestTimer = nil
    end
    self:SetFocus(target)
    -- MoveToActor(Goal, AcceptanceRadius, bStopOnOverlap, bUsePathfinding, bCanStrafe, FilterClass, bAllowPartialPath)

    self:MoveToActor(target, CHASE_ACCEPT_DIST, false, true, true, nil, true)
    print("[MonsterAIControllerExample] Enter Chase target:" .. tostring(target))
end

---Abandon invalid/out-of-area targets; retry a chase that is no longer moving.
function MonsterAIControllerExample:_UpdateChase()
    if not self:_CanRunAI() then return end
    local target = self._targetActor

    if not self:_IsLivingTarget(target) then
        print("[MonsterAIControllerExample] Target invalid, back to patrol")
        self:_EnterPatrol(true)
        return
    end

    local distFromCenter = self:_DistToPatrolCenter(target:K2_GetActorLocation())
    if distFromCenter > ABANDON_DIST then
        print("[MonsterAIControllerExample] Target left patrol area dist=" .. tostring(distFromCenter) ..
              " > " .. tostring(ABANDON_DIST) .. ", back to patrol")
        self:_EnterPatrol(true)
        return
    end

    if self:HasReachedActor(target, ATTACK_TRIGGER_DIST, false) then
        self:_StartAttack()
        return
    end

    if not self:GetIsMoving() then
        print("[MonsterAIControllerExample] Chase re-issue MoveToActor")
        self:MoveToActor(target, CHASE_ACCEPT_DIST, false, true, true, nil, true)
    end
end

---Measure 3D distance in centimeters, preserving the source map behavior.
function MonsterAIControllerExample:_DistToPatrolCenter(loc)
    local c = self._patrolCenter
    if not c or not loc then return 0 end
    local dx = loc.X - c.X
    local dy = loc.Y - c.Y
    local dz = loc.Z - c.Z
    return math.sqrt(dx * dx + dy * dy + dz * dz)
end

-- =====================================================================

-- =====================================================================

---Stop movement, notify Windup and schedule damage after 0.5 seconds.
function MonsterAIControllerExample:_StartAttack()
    if not self:_CanRunAI() or self._state ~= STATE.Chase
       or not self:_IsLivingTarget(self._targetActor) then
        return
    end
    self:_AbortAttackTimers()
    local revision = self._attackRevision
    self:_SetState(STATE.Windup)
    self:StopMovement()
    if self._targetActor and self._targetActor:IsValid() then
        self:SetFocus(self._targetActor)
    end
    print("[MonsterAIControllerExample] Attack windup start")
    self._windupTimer = self:AddTimerOnce(ATTACK_WINDUP, function()
        if revision ~= self._attackRevision or not self:_CanRunAI() then return end
        self._windupTimer = nil
        self:_DoAttack()
    end)
end

---Recheck target/range, then apply server damage. Recheck state after synchronous damage callbacks.
function MonsterAIControllerExample:_DoAttack()
    if not self:_CanRunAI() or self._state ~= STATE.Windup then return end
    local revision = self._attackRevision
    local target = self._targetActor

    if self:_IsLivingTarget(target) then
        if self:HasReachedActor(target, ATTACK_HIT_DIST, false) then
            print("[MonsterAIControllerExample] Attack HIT, dmg=" .. tostring(ATTACK_DAMAGE))
            target:TakeDamage(
                ATTACK_DAMAGE,
                UGCLuaDamageType.UGCLuaDamageType_MeleeDamage,
                self,
                self:K2_GetPawn()
            )
        else
            print("[MonsterAIControllerExample] Attack MISS, target out of hit range")
        end
    else
        print("[MonsterAIControllerExample] Attack MISS, target invalid")
    end

    if not self:_CanRunAI() or self._state ~= STATE.Windup
       or revision ~= self._attackRevision then return end

    self:_SetState(STATE.Cooldown)
    self._cooldownTimer = self:AddTimerOnce(ATTACK_COOLDOWN, function()
        if revision ~= self._attackRevision or not self:_CanRunAI() then return end
        self._cooldownTimer = nil
        self:_ExitCooldown()
    end)
end

---Chase the surviving in-range target or return to patrol.
function MonsterAIControllerExample:_ExitCooldown()
    if not self:_CanRunAI() or self._state ~= STATE.Cooldown then return end

    local target = self._targetActor

    if self:_IsTargetEngageable(target) then
        self:_EnterChase(target)
        print("[MonsterAIControllerExample] Cooldown over, keep chasing")
        return
    end

    if target and not self:_IsTargetEngageable(target) then
        print("[MonsterAIControllerExample] Cooldown over, target out of engage range, back to patrol")
    else
        print("[MonsterAIControllerExample] Cooldown over, target invalid, back to patrol")
    end

    self:_EnterPatrol(true)
end 

---Invalidate old callbacks as well as removing pending timers.
function MonsterAIControllerExample:_AbortAttackTimers()
    self._attackRevision = self._attackRevision + 1
    if self._windupTimer then
        self:RemoveTimer(self._windupTimer);    self._windupTimer = nil
    end
    if self._cooldownTimer then
        self:RemoveTimer(self._cooldownTimer);  self._cooldownTimer = nil
    end
end

-- =====================================================================

-- =====================================================================

---Stop movement and invalidate all work owned by this possession; required for correctness.
function MonsterAIControllerExample:_StopAI()
    self._aiRunning = false
    self._aiRevision = self._aiRevision + 1
    self:_SetState(STATE.Idle)
    if self._startupTimer then
        self:RemoveTimer(self._startupTimer);     self._startupTimer = nil
    end
    if self._tickTimer then
        self:RemoveTimer(self._tickTimer);        self._tickTimer = nil
    end
    self:_AbortAttackTimers()
    if self._patrolRestTimer then
        self:RemoveTimer(self._patrolRestTimer);  self._patrolRestTimer = nil
    end
    self:StopMovement()
    self:ClearFocus()
    self._targetActor = nil
    local pawn = self._controlledPawn
    self._controlledPawn = nil
    if pawn and pawn:IsValid() and type(pawn.BindAIController) == "function" then
        pawn:BindAIController(nil)
    end
end

local CMonsterAIControllerExample = WoWClass(WoWAIController, nil, MonsterAIControllerExample)
return CMonsterAIControllerExample
```
