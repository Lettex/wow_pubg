-- VectorExampleGameMain
-- Minimal GameMain example: FVector constructor/fields/operators/in-place methods.
-- Values can be constructed with FVector(x, y, z), or returned by APIs such as
-- actor:K2_GetActorLocation(), actor:GetActorForwardVector(), and actor:GetVelocity().
-- The same type represents different quantities: world positions use centimeters,
-- forward vectors are directions, and velocity uses centimeters per second.
-- A trace end can be built as position + forward * distanceInCentimeters.
-- Editing this local vector does not call an Actor movement setter.

---@class VectorExampleGameMain:WoWGameMain
local VectorExampleGameMain = {}

local CWoWGameMain = require("EnvLua.Core.WoWGameMain")

function VectorExampleGameMain:OnStart()
    VectorExampleGameMain.__super.OnStart(self)

    -- Constructor (__call) + in-place method
    local a = FVector(1, 2, 3)
    local normalized = a:Normalize(0.01)

    -- Common field access (instance read/write)
    a.X = 10
    a.Y = 20
    a.Z = 30

    -- Static fields on global FVector class
    local zero = FVector.ZeroVector
    local one = FVector.OneVector

    -- Operator metamethods
    local b = FVector(4, 5, 6)
    local c = a - b
    local d = a + b
    local eqSelf = (a == a)

    print(string.format(
        "[VectorExampleGameMain] OnStart: normalized=%s eqSelf=%s a=%s b=%s c=%s d=%s zero=%s one=%s",
        tostring(normalized),
        tostring(eqSelf),
        tostring(a),
        tostring(b),
        tostring(c),
        tostring(d),
        tostring(zero),
        tostring(one)
    ))
end

local CVectorExampleGameMain = WoWClass(CWoWGameMain, nil, VectorExampleGameMain)
return CVectorExampleGameMain
