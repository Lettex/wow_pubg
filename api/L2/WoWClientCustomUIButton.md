# WoWClientCustomUIButton

Client-side WoWCustomUIButton wrapper - wraps the real button widget

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClientCustomUIButton)

**Runtime** · Server, Client

**Group** · UI Widgets

**Extends** · [`WoWClientCustomUIWidget`](WoWClientCustomUIWidget.md)

## IsPressed

**Runtime** · Client

**Mode** · METHOD

**Has override**

Whether this native button currently owns a press; useful to cancel dragging after capture loss.

**Returns**

- `Pressed` · `boolean` Current button press state.

## SetButtonNormalImage

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set button widget normal state image, optionally with atlas UV cropping (custom images only)

**Parameters**

- `ImageID` · `int` Image resource ID for normal state
- `Enabled` · `boolean|nil` Omit to retain UV; true enables custom-image cropping; false disables it.
- `MinU` · `number|nil` Left U, normalized 0..1; omitted: 0 when enabled, unchanged when disabled.
- `MinV` · `number|nil` Top V, normalized 0..1; omitted: 0 when enabled, unchanged when disabled.
- `MaxU` · `number|nil` Right U, normalized 0..1; omitted: 1 when enabled, unchanged when disabled.
- `MaxV` · `number|nil` Bottom V, normalized 0..1; omitted: 1 when enabled, unchanged when disabled.

## SetButtonNormalImageUV

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set atlas UV cropping of the normal image independently of the texture (client-local, not replicated or saved); false disables it. Applies only to custom images.

**Parameters**

- `Enabled` · `boolean` true enables custom-image cropping; false disables it. Omitted coordinates are kept when disabled.
- `MinU` · `number|nil` Left U, normalized 0..1; omitted: 0 when enabled, unchanged when disabled.
- `MinV` · `number|nil` Top V, normalized 0..1; omitted: 0 when enabled, unchanged when disabled.
- `MaxU` · `number|nil` Right U, normalized 0..1; omitted: 1 when enabled, unchanged when disabled.
- `MaxV` · `number|nil` Bottom V, normalized 0..1; omitted: 1 when enabled, unchanged when disabled.

**Returns**

- `Success` · `boolean` Whether the UV was accepted.

## SetButtonPressedImage

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set button widget pressed state image, optionally with atlas UV cropping (custom images only)

**Parameters**

- `ImageID` · `int` Image resource ID for pressed state
- `Enabled` · `boolean|nil` Omit to retain UV; true enables custom-image cropping; false disables it.
- `MinU` · `number|nil` Left U, normalized 0..1; omitted: 0 when enabled, unchanged when disabled.
- `MinV` · `number|nil` Top V, normalized 0..1; omitted: 0 when enabled, unchanged when disabled.
- `MaxU` · `number|nil` Right U, normalized 0..1; omitted: 1 when enabled, unchanged when disabled.
- `MaxV` · `number|nil` Bottom V, normalized 0..1; omitted: 1 when enabled, unchanged when disabled.

## SetButtonPressedImageUV

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set atlas UV cropping of the pressed image independently of the texture (client-local, not replicated or saved); false disables it. Applies only to custom images.

**Parameters**

- `Enabled` · `boolean` true enables custom-image cropping; false disables it. Omitted coordinates are kept when disabled.
- `MinU` · `number|nil` Left U, normalized 0..1; omitted: 0 when enabled, unchanged when disabled.
- `MinV` · `number|nil` Top V, normalized 0..1; omitted: 0 when enabled, unchanged when disabled.
- `MaxU` · `number|nil` Right U, normalized 0..1; omitted: 1 when enabled, unchanged when disabled.
- `MaxV` · `number|nil` Bottom V, normalized 0..1; omitted: 1 when enabled, unchanged when disabled.

**Returns**

- `Success` · `boolean` Whether the UV was accepted.

## SetButtonText

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set button widget text content

**Parameters**

- `Text` · `string` Button text content

## SetButtonTextColor

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set button widget text color

**Parameters**

- `Color` · `table` Color value {X=R, Y=G, Z=B}, each component range 0.0~1.0

## SetButtonTextFontSize

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set button widget text font size

**Parameters**

- `Size` · `int` Font size

## Example

[Lua example `WoWClientCustomUIButtonExample`](../Examples/15-WoWClientCustomUIButton.lua)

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
---@class WoWClientCustomUIButtonExample
local Example = {}

---@param owner WoWObject Client event owner.
---@param buttonUUID number Test button UUID from the editor canvas.
---@param targetUUID number Existing target widget UUID.
function Example.Run(owner, buttonUUID, targetUUID)
    assert(WoWClient, "Run on the client")
    local green = false
    owner:AddVPEvent(RcEventIdDefine.CustomUIClicked, function(playerState)
        -- Resolve at click time: the canvas may not exist during actor construction.
        ---@type WoWClientCustomUIButton
        local target = WoWUIMgr:GetUIObjectByUUID(targetUUID)
        if not target then return end
        target:SetButtonText("Button style applied")
        -- X/Y/Z are linear RGB in [0, 1]. The Wrapper clamps them and converts
        -- to sRGB bytes; alpha is fixed to 1. This is not simply RGB * 255.
        target:SetButtonTextColor({X = 0.08, Y = 0.08, Z = 0.08})
        target:SetButtonTextFontSize(22)
    end, nil, buttonUUID)
end

return Example
```
