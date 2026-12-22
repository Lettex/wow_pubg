# WoWClientCustomUIHPBar

Client-side WoWCustomUIHPBar wrapper - wraps the real HP bar widget

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClientCustomUIHPBar)

**Runtime** · Server, Client

**Group** · UI Widgets

**Extends** · [`WoWClientCustomUIWidget`](WoWClientCustomUIWidget.md)

## SetFontSize

**Runtime** · Client

**Mode** · METHOD

Set HP bar text font size

**Parameters**

- `Size` · `int` Font size

## SetTextColor

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set HP bar text color

**Parameters**

- `Color` · `table` Color value {X=R, Y=G, Z=B}, each component range 0.0~1.0

## SetValue

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set HP bar current value

**Parameters**

- `Value` · `number` Current value

## Example

[Lua example `WoWClientCustomUIHPBarExample`](../Examples/19-WoWClientCustomUIHPBar.lua)

```lua
-- UI identifiers come from this map's exported instance configuration.
-- Open EnvLua/Preset/CreativeInstance.lua and find the entry for the intended
-- canvas or child widget. Use its FULL exported key in CreativeInstance[key].
-- UUID means the instance identifier used to address that particular widget;
-- it is not the visible caption, a Lua object, or an AssetRef resource preset.
-- For example, with a key copied from YOUR map (not a key from another map):
-- local inputUUID = assert(tonumber(CreativeInstance[inputPresetKey]))
-- inputPresetKey above is a caller-provided key, not a built-in preset name.
-- Keep canvas, input, Send and Clear identifiers separate. Do not parse a key's
-- numeric suffix yourself: use the value in the generated mapping table.
-- A valid ID does not load its canvas. Resolve widgets after the canvas loads;
-- WoWUIMgr:GetUIObjectByUUID(numberUUID) can return nil before that point.
-- This sample's VP event filters and WoWUIMgr lookup take numeric UUIDs;
-- CustomUIAPI setters in this example use tostring(numberUUID).
-- AssetRef[...] instead describes a resource to load, not an existing widget.

---@class WoWClientCustomUIHPBarExample
local Example = {}

-- This is the binding stage of a server-spawned monster UI demonstration.
-- WoWUIMgr is a global variable available directly in client scripts.
-- The server must already have spawned the monster and the client must resolve
-- that replicated monster. Creating a local monster here would change the flow.
---@param owner WoWObject Client event owner; initialize once.
---@param buttonUUID number Bind/test button UUID.
---@param hpBarUUID number HP bar widget UUID on the loaded canvas.
---@param resolveMonster fun():WoWCharacterBase|nil Resolve the replicated monster.
function Example.Run(owner, buttonUUID, hpBarUUID, resolveMonster)
    assert(WoWClient, "Run on the client")
    owner:AddVPEvent(RcEventIdDefine.CustomUIClicked, function(playerState)
        local monster = resolveMonster()
        if not monster or not monster:IsValid() then return end
        ---@type WoWClientCustomUIHPBar
        local target = WoWUIMgr:GetUIObjectByUUID(hpBarUUID)
        if not target then return end
        target:SetVisible(true)
        CustomUIAPI.BindHPBarWidget(monster, tostring(hpBarUUID))
        CustomUIAPI.SetHPBarWidgetParameter(monster, tostring(hpBarUUID),
            Game:ConstructFVectorByLuaTable({X = 0.12, Y = 0.85, Z = 0.28}), true, 0,
            Game:ConstructFVectorByLuaTable({X = 1, Y = 0.82, Z = 0.24}), 22)
        target:SetFontSize(24)
        target:SetTextColor({X = 1, Y = 0.8, Z = 0.2})
        -- SetValue uses the bound/editor range: 75 does not always mean 75%.
        -- This is the source's display test value, not server-authoritative HP.
        -- Subsequent monster-health updates can replace this displayed value.
        target:SetValue(75)
    end, nil, buttonUUID)
end

return Example
```
