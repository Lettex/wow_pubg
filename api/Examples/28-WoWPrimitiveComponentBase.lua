-- Host setup: in the Advanced Editor PC interface, select the target Actor
-- and bind its corresponding Actor script. Call this helper from that bound
-- script at the lifecycle point described below, passing the required objects.
-- This file exports helper functions; it is not an Actor lifecycle class to bind.

---@class WoWPrimitiveComponentBaseExample
local Example = {}

-- Attach once from a server actor's OnReceiveBeginPlay.
-- The actor must contain the BoxComponent configured in the editor.
-- The other component must also generate overlaps and have a compatible response.
---@param actor WoWActor Event owner; its lifetime owns these listeners.
function Example.Run(actor)
    assert(not WoWClient, "Run on the server")
    ---@type WoWPrimitiveComponentBase
    local box = actor:GetComponentByName("BoxComponent")
    if not box then return end

    actor:AddEnvControlEvent(box, "OnComponentBeginOverlap", Example.OnBeginOverlap, actor)
    actor:AddEnvControlEvent(box, "OnComponentEndOverlap", Example.OnEndOverlap, actor)
    -- A profile supplies object type and per-channel responses as a group.
    box:SetCollisionProfileName(InCollisionProfileName.OverlapAll)
    -- QueryOnly participates in overlaps/traces, without rigid-body simulation.
    box:SetCollisionEnabled(CollisionEnabled.QueryOnly)
    box.bGenerateOverlapEvents = true
    -- These events report component pairs. Multiple components on one actor
    -- can produce multiple callbacks; this example only observes them.
    -- This is the box's own object channel, not an object-query index.
    print("Box object channel:", box:GetCollisionObjectType())
    -- ECollisionChannel selects the OTHER component's object channel here.
    -- ECollisionResponse selects this box's response to that channel.
    box:SetCollisionResponseToChannel(ECollisionChannel.ECC_Pawn, ECollisionResponse.ECR_Overlap)
    print("Pawn response:", box:GetCollisionResponseToChannel(ECollisionChannel.ECC_Pawn))
    -- Do not expect blocking Hit events from OverlapAll just by adding a listener.
    -- A swept blocking hit needs Block responses; simulated hits also need the
    -- appropriate physics body and hit-notification settings in the editor.
end

---The engine passes component-level overlap data to this listener.
---@param self WoWActor The event caller supplied at registration.
---@param component WoWPrimitiveComponentBase
---@param otherActor WoWActorBase
---@param otherComponent WoWPrimitiveComponentBase
---@param bodyIndex integer
---@param fromSweep boolean
---@param sweepResult FHitResult
function Example.OnBeginOverlap(self, component, otherActor, otherComponent, bodyIndex, fromSweep, sweepResult)
    if otherActor == self then return end
    -- SweepResult is meaningful for a swept entry (fromSweep == true).
    -- A non-swept overlap is not a blocking impact or a damage amount.
    print("Entered trigger:", otherActor, otherComponent, fromSweep)
end

---@param self WoWActor
---@param component WoWPrimitiveComponentBase
---@param otherActor WoWActorBase
---@param otherComponent WoWPrimitiveComponentBase
---@param bodyIndex integer
function Example.OnEndOverlap(self, component, otherActor, otherComponent, bodyIndex)
    if otherActor == self then return end
    print("Left trigger:", otherActor, otherComponent)
end

return Example
