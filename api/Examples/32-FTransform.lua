-- TransformExampleGameMain
-- Demonstrates basic FTransform wrapper access from sandbox.
-- The value below comes from pawn:GetTransform(), the Actor's world transform.
-- It groups translation, rotation and scale. GetLocation returns centimeters;
-- GetScale3D returns dimensionless scale factors, not the mesh's size in centimeters.
-- Component-relative and socket transforms may use other coordinate spaces.
-- Do not combine them with world positions without checking the producing API.
-- Reading this value does not apply a transform back to the Actor.

---@class TransformExampleGameMain:ServerGameMain
local TransformExampleGameMain = {}

local CServerGameMain = require("EnvLua.Core.WoWGameMain")

function TransformExampleGameMain:OnStart()
    TransformExampleGameMain.__super.OnStart(self)
    print("[TransformExampleGameMain] OnStart")
end

function TransformExampleGameMain:OnGameProcessEvent(GameProcessType, Round, ...)
    if GameProcessType ~= Enum_GameProcessType.EnterGameProcess then
        return
    end

    print("[TransformExampleGameMain] EnterGameProcess Round=" .. tostring(Round))
    local pawns = Game:GetAllPlayerPawns()
    if not pawns or pawns:Num() <= 0 then
        print("[TransformExampleGameMain] no pawn found")
        return
    end

    local pawn = pawns:Get(0)
    if not pawn then
        return
    end

    local transform = pawn:GetTransform()
    if not transform then
        print("[TransformExampleGameMain] transform is nil")
        return
    end

    local location = transform:GetLocation()
    local scale = transform:GetScale3D()
    print(string.format(
        "[TransformExampleGameMain] location=%s scale=%s",
        tostring(location), tostring(scale)
    ))
end

function TransformExampleGameMain:OnDestroy()
    TransformExampleGameMain.__super.OnDestroy(self)
    print("[TransformExampleGameMain] OnDestroy")
end

local CTransformExampleGameMain = WoWClass(CServerGameMain, nil, TransformExampleGameMain)
return CTransformExampleGameMain
