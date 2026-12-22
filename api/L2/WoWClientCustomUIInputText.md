# WoWClientCustomUIInputText

Client-side WoWCustomUIInputText wrapper - wraps the real input text widget

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClientCustomUIInputText)

**Runtime** · Server, Client

**Group** · UI Widgets

**Extends** · [`WoWClientCustomUIWidget`](WoWClientCustomUIWidget.md)

## ClearInput

**Runtime** · Client

**Mode** · METHOD

Clear the input text content

## SetHintText

**Runtime** · Client

**Mode** · METHOD

Set input text hint (placeholder) text

**Parameters**

- `Text` · `string` Hint text content

## SetHintTextColor

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set input text hint color

**Parameters**

- `Color` · `table` Color value {X=R, Y=G, Z=B}, each component range 0.0~1.0

## SetHintTextOpacity

**Runtime** · Client

**Mode** · METHOD

Set input text hint opacity (0.0~1.0)

**Parameters**

- `Opacity` · `number` Hint opacity value (0.0~1.0)

## Example

[Lua example `WoWClientCustomUIInputTextExample`](../Examples/20-WoWClientCustomUIInputText.lua)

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
---@class WoWClientCustomUIInputTextExample
local Example = {}

---@param owner WoWObject Client event owner.
---@param buttonUUID number Test button UUID from the editor canvas.
---@param targetUUID number Existing target widget UUID.
function Example.Run(owner, buttonUUID, targetUUID)
    assert(WoWClient, "Run on the client")
    local green = false
    owner:AddVPEvent(RcEventIdDefine.CustomUIClicked, function(playerState)
        -- Resolve at click time: the canvas may not exist during actor construction.
        ---@type WoWClientCustomUIInputText
        local target = WoWUIMgr:GetUIObjectByUUID(targetUUID)
        if not target then return end
        -- Clearing actual input makes the placeholder visible; it does not submit data.
        target:SetHintText("Enter text here")
        -- X/Y/Z are linear RGB in [0, 1]. The Wrapper clamps them and converts
        -- to sRGB bytes; alpha is fixed to 1. This is not simply RGB * 255.
        target:SetHintTextColor({X = 1, Y = 0.15, Z = 0.15})
        target:SetHintTextOpacity(1)
        target:ClearInput()
    end, nil, buttonUUID)
end

return Example
```
