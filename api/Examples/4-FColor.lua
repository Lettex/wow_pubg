-- ColorExampleGameMain
-- Demonstrates basic FColor wrapper access from sandbox.

---@class ColorExampleGameMain:ServerGameMain
local ColorExampleGameMain = {}

local CServerGameMain = require("EnvLua.Core.WoWGameMain")
local FColor = import("Color")

function ColorExampleGameMain:OnStart()
    ColorExampleGameMain.__super.OnStart(self)
    print("[ColorExampleGameMain] OnStart")
end

function ColorExampleGameMain:OnGameProcessEvent(GameProcessType, Round, ...)
    if GameProcessType ~= Enum_GameProcessType.EnterGameProcess then
        return
    end

    print("[ColorExampleGameMain] EnterGameProcess Round=" .. tostring(Round))
    local color = FColor:New(255, 128, 0, 255)
    if not color then
        print("[ColorExampleGameMain] FColor.New failed")
        return
    end

    local hex = color:ToHex()
    print("[ColorExampleGameMain] color hex=" .. tostring(hex))
end

function ColorExampleGameMain:OnDestroy()
    ColorExampleGameMain.__super.OnDestroy(self)
    print("[ColorExampleGameMain] OnDestroy")
end

local CColorExampleGameMain = WoWClass(CServerGameMain, nil, ColorExampleGameMain)
return CColorExampleGameMain
