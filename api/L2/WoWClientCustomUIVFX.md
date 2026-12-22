# WoWClientCustomUIVFX

Client-side WoWCustomUIVFX wrapper - wraps the real VFX widget

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClientCustomUIVFX)

**Runtime** · Server, Client

**Group** · UI Widgets

**Extends** · [`WoWClientCustomUIWidget`](WoWClientCustomUIWidget.md)

## HideAndStop

**Runtime** · Client

**Mode** · METHOD

**Has override**

Hide the VFX widget and stop the effect

## ShowAndPlay

**Runtime** · Client

**Mode** · METHOD

**Has override**

Show the VFX widget and start playing the effect

## StopVFX

**Runtime** · Client

**Mode** · METHOD

Stop the VFX effect playback without hiding the widget

## Example

[Lua example `WoWClientCustomUIVFXExample`](../Examples/21-WoWClientCustomUIVFX.lua)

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

---@class WoWClientCustomUIVFXExample
local Example = {}

-- Use three separate editor buttons and one configured VFX widget.
-- WoWUIMgr is a global variable available directly in client scripts.
---@param owner WoWObject Client event owner; initialize once after canvas loading.
---@param targetUUID number VFX widget UUID.
---@param showUUID number Play button UUID.
---@param stopUUID number Stop button UUID.
---@param hideUUID number Hide button UUID.
function Example.Run(owner, targetUUID, showUUID, stopUUID, hideUUID)
    assert(WoWClient, "Run on the client")
    owner:AddVPEvent(RcEventIdDefine.CustomUIClicked, function(playerState)
        local target = WoWUIMgr:GetUIObjectByUUID(targetUUID)
        if not target then return end
        target:SetVisible(true)
        target:ShowAndPlay()
    end, nil, showUUID)
    owner:AddVPEvent(RcEventIdDefine.CustomUIClicked, function(playerState)
        local target = WoWUIMgr:GetUIObjectByUUID(targetUUID)
        -- Stop playback while keeping the widget visible.
        if target then target:StopVFX() end
    end, nil, stopUUID)
    owner:AddVPEvent(RcEventIdDefine.CustomUIClicked, function(playerState)
        local target = WoWUIMgr:GetUIObjectByUUID(targetUUID)
        -- The project may play a fade-out before collapsing; this can be asynchronous.
        if target then target:HideAndStop() end
    end, nil, hideUUID)
end

return Example
```
