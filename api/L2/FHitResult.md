# FHitResult

FHitResult wrapper - line trace or sweep hit result

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FHitResult)

**Runtime** · Server, Client

**Group** · DataTypes

## Fields

### `Actor` · `WoWActor`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Trace end position

### `Component` · `WoWComponentBase`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Trace end position

### `Distance` · `number`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Distance from trace start to hit location

### `ImpactNormal` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Impact surface normal

### `ImpactPoint` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Actual impact contact point

### `Location` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Adjusted hit location

### `Normal` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Adjusted hit normal

### `Time` · `number`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Normalized hit time in trace range [0, 1]

### `TraceEnd` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Trace end position

### `TraceStart` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Trace start position

### `bBlockingHit` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Whether this is a blocking hit

### `bStartPenetrating` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Whether trace started in penetration

## Example

[Lua example `HitResultExampleGameMain`](../Examples/25-FHitResult.lua)

```lua
-- HitResultExampleGameMain
-- Demonstrates reading FHitResult fields and methods in sandbox.
-- Install in the server GameMain script, not an Actor's bound script.
-- Source of the value: the SECOND return of WoWKismetSystemLibrary.LineTraceSingle.
-- The first return is a hit boolean. A non-nil result alone does not mean a hit.
-- Sweep queries and collision callbacks can also supply FHitResult, but their
-- signatures and success conditions differ; this example uses a line trace.

---@class HitResultExampleGameMain:ServerGameMain
local HitResultExampleGameMain = {}

local CServerGameMain = require("EnvLua.Core.WoWGameMain")

---@param hitResult FHitResult Result from a successful blocking line trace.
local function TryPrintHitResult(hitResult)
    if not hitResult then
        print("[HitResultExampleGameMain] hitResult is nil")
        return
    end

    local actor = hitResult:GetActor()
    local component = hitResult:GetComponent()
    -- Time is a fraction of the trace segment, not elapsed seconds.
    -- Distance is in centimeters. ImpactPoint is the world-space contact point;
    -- ImpactNormal is a direction, not another position. For swept shapes,
    -- Location and ImpactPoint need not coincide.
    -- Actor/component may be nil; do not assume every collision has both objects.
    print("Contact:", hitResult.ImpactPoint, "Surface normal:", hitResult.ImpactNormal)
    print(string.format(
        "[HitResultExampleGameMain] blocking=%s time=%s distance=%s actor=%s component=%s",
        tostring(hitResult.bBlockingHit),
        tostring(hitResult.Time),
        tostring(hitResult.Distance),
        tostring(actor),
        tostring(component)
    ))
end

function HitResultExampleGameMain:OnStart()
    HitResultExampleGameMain.__super.OnStart(self)
    print("[HitResultExampleGameMain] OnStart")
end

function HitResultExampleGameMain:OnGameProcessEvent(GameProcessType, Round, ...)
    if GameProcessType ~= Enum_GameProcessType.EnterGameProcess then
        return
    end

    print("[HitResultExampleGameMain] EnterGameProcess Round=" .. tostring(Round))
    local pawns = Game:GetAllPlayerPawns()
    if not pawns or pawns:Num() == 0 then return end
    -- UE arrays are zero-based. This chooses one pawn for the demonstration;
    -- a gameplay interaction should use its initiating player's pawn instead.
    local pawn = pawns:Get(0)
    if not pawn or not pawn:IsValid() then return end
    local Kismet = import("WoWKismetSystemLibrary")
    local start = pawn:K2_GetActorLocation()
    local finish = start + pawn:GetActorForwardVector() * 2000
    -- Query 20 meters forward and ignore the originating pawn.
    -- 0 is ETraceTypeQuery's first entry (Visibility in this project), not an
    -- ECollisionChannel constant. Targets must block this trace channel.
    local blockingHit, hitResult = Kismet.LineTraceSingle(
        start, finish, false, {pawn}, false, 0, 0)
    if not blockingHit then
        print("No blocking hit in the forward trace")
        return
    end
    TryPrintHitResult(hitResult)
end

function HitResultExampleGameMain:OnDestroy()
    HitResultExampleGameMain.__super.OnDestroy(self)
    print("[HitResultExampleGameMain] OnDestroy")
end

local CHitResultExampleGameMain = WoWClass(CServerGameMain, nil, HitResultExampleGameMain)
return CHitResultExampleGameMain
```
