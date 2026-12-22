# WoWClientWidget

Client-side WoWWidget base wrapper - common widget methods on the real UE widget

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClientWidget)

**Runtime** · Client

**Group** · UI Widgets

**Extends** · [`WoWObject`](WoWObject.md)

**Environment class** · `EnvLua.Core.WoWClientWidget`

## Fields

### `Visible`

**Runtime** · Client

**Mode** · READ_ONLY

Widget visibility state (boolean)

**Getter implementation**

```lua
function(userdata)
    if not (userdata and slua.isValid(userdata)) then
        return false
    end
    return userdata:IsVisible()
end
```

### `bIsEnabled`

**Runtime** · Client

**Mode** · READ_ONLY

Whether the widget is enabled (interactive). Disabling makes the widget non-interactive

**Getter implementation**

```lua
function(userdata)
    if not (userdata and slua.isValid(userdata)) then
        return false
    end
    return userdata:GetIsEnabled()
end
```

## GetInstanceUUID

**Runtime** · Client

**Mode** · METHOD

Get the widget's Instance UUID - the same UUID used in visual-programming event listen params (e.g. CustomUIClicked) and by WoWUIMgr:GetUIObjectByUUID

**Returns**

- `result` · `number|nil` The widget Instance UUID, nil when the widget has no valid instance data

## GetIsEnabled

**Runtime** · Client

**Mode** · METHOD

Get whether the widget is currently enabled (interactive)

## GetVisible

**Runtime** · Client

**Mode** · METHOD

**Has override**

Get current widget visibility state

## IsVisible

**Runtime** · Client

**Mode** · METHOD

Check if widget is currently visible. Convenience wrapper around GetVisible

## SetIsEnabled

**Runtime** · Client

**Mode** · METHOD

Set whether the widget is enabled (interactive). Disabling makes the widget non-interactive (no click/drag/hover events)

**Parameters**

- `bInIsEnabled` · `boolean` Whether to enable the widget

## SetRenderAngle

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set render rotation angle (degrees). Modifies the widget's render transform rotation

**Parameters**

- `Angle` · `number` Rotation angle in degrees (-360 to 360)

## SetVisible

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set widget visibility state, including all children. This is the most commonly used method to control UI show/hide

**Parameters**

- `bVisible` · `boolean` Whether to show the widget (true=visible, false=hidden)

## Example

[Lua example `WoWClientWidgetExample`](../Examples/13-WoWClientWidget.lua)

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
---@class WoWClientWidgetExample
local Example = {}

---@param owner WoWObject Client event owner.
---@param buttonUUID number Test button UUID from the editor canvas.
---@param targetUUID number Existing target widget UUID.
function Example.Run(owner, buttonUUID, targetUUID)
    assert(WoWClient, "Run on the client")
    local green = false
    owner:AddVPEvent(RcEventIdDefine.CustomUIClicked, function(playerState)
        -- Resolve at click time: the canvas may not exist during actor construction.
        ---@type WoWClientWidget
        local target = WoWUIMgr:GetUIObjectByUUID(targetUUID)
        if not target then return end
        -- Enabled controls interaction, not visibility. Parent state can also disable input.
        target:SetIsEnabled(not target:GetIsEnabled())
        print("Enabled:", target:GetIsEnabled(), "Visible:", target:GetVisible())
    end, nil, buttonUUID)
end

return Example
```
