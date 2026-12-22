-- RotatorExampleGameMain
-- Demonstrates basic FRotator wrapper access from sandbox.
-- The value below comes from the pawn's GetActorRotation(): its world rotation.
-- Pitch/Yaw/Roll are angles in degrees. A controller's control rotation describes
-- its aiming/control frame and need not equal the pawn's current rotation.
-- GetForwardVector converts this orientation into a direction, not a location.
-- Reading or editing a local rotation value does not rotate the pawn by itself.

---@class RotatorExampleGameMain:ServerGameMain
local RotatorExampleGameMain = {}

local CServerGameMain = require("EnvLua.Core.WoWGameMain")

function RotatorExampleGameMain:OnStart()
    RotatorExampleGameMain.__super.OnStart(self)
    print("[RotatorExampleGameMain] OnStart")
end

function RotatorExampleGameMain:OnGameProcessEvent(GameProcessType, Round, ...)
    if GameProcessType ~= Enum_GameProcessType.EnterGameProcess then
        return
    end

    print("[RotatorExampleGameMain] EnterGameProcess Round=" .. tostring(Round))
    local pawns = Game:GetAllPlayerPawns()
    if not pawns or pawns:Num() <= 0 then
        print("[RotatorExampleGameMain] no pawn found")
        return
    end

    local pawn = pawns:Get(0)
    if not pawn then
        return
    end

    local rotator = pawn:GetActorRotation()
    if not rotator then
        print("[RotatorExampleGameMain] rotator is nil")
        return
    end

    local forward = rotator:GetForwardVector()
    print(string.format(
        "[RotatorExampleGameMain] rotator=(%.2f, %.2f, %.2f) forward=%s",
        rotator.Pitch, rotator.Yaw, rotator.Roll, tostring(forward)
    ))
end

function RotatorExampleGameMain:OnDestroy()
    RotatorExampleGameMain.__super.OnDestroy(self)
    print("[RotatorExampleGameMain] OnDestroy")
end

local CRotatorExampleGameMain = WoWClass(CServerGameMain, nil, RotatorExampleGameMain)
return CRotatorExampleGameMain
