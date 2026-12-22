# WoWClientCustomUIText

Client-side WoWCustomUIText wrapper - wraps the real text widget

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClientCustomUIText)

**Runtime** · Server, Client

**Group** · UI Widgets

**Extends** · [`WoWClientCustomUIWidget`](WoWClientCustomUIWidget.md)

## SetTextColor

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set widget text color

**Parameters**

- `Color` · `table` Color value {X=R, Y=G, Z=B}, each component range 0.0~1.0

## SetTextContent

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set widget text content

**Parameters**

- `Text` · `string` Text content to display

## SetTextFontSize

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set widget text font size

**Parameters**

- `Size` · `int` Font size

## Example

[Lua example `WoWClientCustomUITextExample`](../Examples/17-WoWClientCustomUIText.lua)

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

-- WoWUIMgr is a global variable available directly in client scripts.
-- Use WoWUIMgr:GetUIObjectByUUID(uuid) to find a widget on a loaded canvas.
-- Load/show the editor canvas first. UUIDs refer to an action button and a
-- separate target widget of the annotated type. Call Run once per event owner.
---@class WoWClientCustomUITextExample
local Example = {}

---@param owner WoWObject Client event owner.
---@param buttonUUID number Test button UUID from the editor canvas.
---@param targetUUID number Existing target widget UUID.
function Example.Run(owner, buttonUUID, targetUUID)
    assert(WoWClient, "Run on the client")
    local green = false
    owner:AddVPEvent(RcEventIdDefine.CustomUIClicked, function(playerState)
        -- Resolve at click time: the canvas may not exist during actor construction.
        ---@type WoWClientCustomUIText
        local target = WoWUIMgr:GetUIObjectByUUID(targetUUID)
        if not target then return end
        target:SetTextContent("Text style applied")
        -- X/Y/Z are linear RGB in [0, 1]. The Wrapper clamps them and converts
        -- to sRGB bytes; alpha is fixed to 1. This is not simply RGB * 255.
        target:SetTextColor({X = 1, Y = 0.78, Z = 0.18})
        target:SetTextFontSize(26)
    end, nil, buttonUUID)
end

return Example
```
