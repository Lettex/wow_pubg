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

---@class CustomUIAPIExample
local Example = {}

-- CustomUIAPI is a global static API: use dot calls, without import or require.
-- On the client these setters address local UI; they do not send gameplay RPCs.
-- Passing another PlayerState on the client does not select that player's UI.
-- On the server, pass the intended PlayerState to update that player's UI data.
-- WoWUIMgr is a different client global: it returns local widget objects.
-- This example operates on an already loaded, editor-authored canvas.

---Bind the input / Send / Clear controls once for this event owner's lifetime.
---The input widget must commit when focus leaves it, as in the reference panel.
---@param owner WoWObject Client event owner, normally the client game-main script.
---@param playerState WoWPlayerStateBase Local player's state, resolved by the caller.
---@param inputUUID number Input widget UUID, also used as an event filter.
---@param sendUUID number Send button UUID.
---@param clearUUID number Clear button UUID.
---@param onCommand fun(playerState:WoWPlayerStateBase|nil, text:string) Existing command handler.
function Example.Run(owner, playerState, inputUUID, sendUUID, clearUUID, onCommand)
    assert(WoWClient, "Bind this panel on the client")
    assert(type(onCommand) == "function", "Provide the existing command handler")
    if not playerState then return end
    local context = {InputUUID = tostring(inputUUID), PendingInputText = "", Dispatch = onCommand}

    -- Event filters use numeric UUIDs. API calls below use string UUIDs.
    owner:AddVPEvent(RcEventIdDefine.CustomUIInputCommitted, Example.OnInputCommitted, context, inputUUID)
    owner:AddVPEvent(RcEventIdDefine.CustomUIClicked, Example.OnSendClicked, context, sendUUID)
    owner:AddVPEvent(RcEventIdDefine.CustomUIClicked, Example.OnClearClicked, context, clearUUID)
    CustomUIAPI.SetWidgetInteraction(playerState, tostring(inputUUID), true)
    CustomUIAPI.SetWidgetInteraction(playerState, tostring(sendUUID), true)
    CustomUIAPI.SetWidgetInteraction(playerState, tostring(clearUUID), true)
end

---Commit is the single command-dispatch path, including focus-loss commits.
---@param context table Per-panel state supplied as the event caller.
---@param playerState WoWPlayerStateBase|nil Player supplied by the event.
---@param inputText string|nil Committed text; not a live read of the input widget.
function Example.OnInputCommitted(context, playerState, inputText)
    local text = tostring(inputText or "")
    context.PendingInputText = text
    -- Keep parsing, empty-input policy and gameplay validation in the original handler.
    context.Dispatch(playerState, text)
end

---The Send click is deliberately passive: focus loss commits the input.
---@param context table
---@param playerState WoWPlayerStateBase|nil
function Example.OnSendClicked(context, playerState)
    -- Do not dispatch PendingInputText here: it may be stale, or already committed.
    -- If the canvas does not commit on focus loss, change its input configuration;
    -- adding a second dispatch path here can execute a command twice.
end

---Clear the displayed input and the panel's cached text.
---@param context table
---@param playerState WoWPlayerStateBase|nil
function Example.OnClearClicked(context, playerState)
    if playerState then CustomUIAPI.ClearInputText(playerState, context.InputUUID) end
    context.PendingInputText = ""
    -- This does not undo a command already committed when the input lost focus.
end

---Refresh the level / cap / percentage display for one player on the server.
---Call after the existing progression system changes level or the stage cap.
---This is a display excerpt; it does not award levels or implement rebirth rules.
---@param playerState WoWPlayerStateBase Target player, not a widget or a PlayerKey.
---@param ui table String UUIDs: LevelText, CapText, PercentText, ProgressBar.
---@param level integer Current authoritative level (at least 1).
---@param levelCap integer Current stage's positive level cap.
function Example.UpdateLevelProgress(playerState, ui, level, levelCap)
    assert(not WoWClient, "Update authoritative player UI on the server")
    if not playerState then return end
    assert(level >= 1 and levelCap > 0, "Use valid progression data")
    CustomUIAPI.SetTextContent(playerState, ui.LevelText, string.format("Lv.%d", level))
    CustomUIAPI.SetTextContent(playerState, ui.CapText, string.format("/Lv.%d", levelCap))
    -- Configure the bar's minimum as 0 in the editor. Set the maximum before value.
    -- Value is a level, not a normalized 0..1 fraction or a percentage.
    CustomUIAPI.SetProgressBarWidgetMaxValue(playerState, ui.ProgressBar, levelCap)
    CustomUIAPI.SetProgressBarWidgetValue(playerState, ui.ProgressBar, level)
    local percent = math.min(100, math.floor(level / levelCap * 100))
    CustomUIAPI.SetTextContent(playerState, ui.PercentText, string.format("%d%%", percent))
    -- Updating the display does not change the authoritative level itself.
end

return Example
