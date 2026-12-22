# WoWClientCustomUIProgressBar

Client-side WoWCustomUIProgressBar wrapper - wraps the real progress bar widget

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClientCustomUIProgressBar)

**Runtime** · Server, Client

**Group** · UI Widgets

**Extends** · [`WoWClientCustomUIWidget`](WoWClientCustomUIWidget.md)

## SetMaxValue

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set progress bar max value

**Parameters**

- `Value` · `number` Max value

## SetMinValue

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set progress bar min value

**Parameters**

- `Value` · `number` Min value

## SetValue

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set progress bar current value

**Parameters**

- `Value` · `number` Current value

## Example

[Lua example `WoWClientCustomUIProgressBarExample`](../Examples/18-WoWClientCustomUIProgressBar.lua)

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
---@class WoWClientCustomUIProgressBarExample
local Example = {}

---@param owner WoWObject Client event owner.
---@param buttonUUID number Test button UUID from the editor canvas.
---@param targetUUID number Existing target widget UUID.
function Example.Run(owner, buttonUUID, targetUUID)
    assert(WoWClient, "Run on the client")
    local green = false
    owner:AddVPEvent(RcEventIdDefine.CustomUIClicked, function(playerState)
        -- Resolve at click time: the canvas may not exist during actor construction.
        ---@type WoWClientCustomUIProgressBar
        local target = WoWUIMgr:GetUIObjectByUUID(targetUUID)
        if not target then return end
        -- The Wrapper normalizes (value - min) / (max - min) for the native UMG bar.
        -- Keep max > min. Set range first; 65 here means 65%, not SetPercent(65).
        target:SetMinValue(0)
        target:SetMaxValue(100)
        target:SetValue(65)
    end, nil, buttonUUID)
end

return Example
```
