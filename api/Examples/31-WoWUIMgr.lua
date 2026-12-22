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

---@class WoWUIMgrExample
local Example = {}

-- Call after the canvas has been loaded/shown by the surrounding UI flow.
-- WoWUIMgr is a global variable available directly in client scripts.
-- Use it directly; no require, construction or manager lookup is needed.
---@param owner WoWObject Client event owner; initialize once.
---@param queryButtonUUID number Editor button used to inspect the target.
---@param targetUUID number Editor target widget UUID.
function Example.Run(owner, queryButtonUUID, targetUUID)
    assert(WoWClient, "Run on the client")
    owner:AddVPEvent(RcEventIdDefine.CustomUIClicked, function(playerState)
        local widget = WoWUIMgr:GetUIObjectByUUID(targetUUID)
        if not widget then
            print("Target not loaded; check canvas visibility and UUID")
            return
        end
        -- The manager returns any. Its result alone does not prove a button type.
        print("Runtime UUID:", widget:GetInstanceUUID())
        print("Visible / enabled:", widget:GetVisible(), widget:GetIsEnabled())
    end, nil, queryButtonUUID)
end

return Example
