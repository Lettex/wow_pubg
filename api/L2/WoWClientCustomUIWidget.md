# WoWClientCustomUIWidget

Client-side WoWCustomUIWidget base wrapper - common methods forwarded to the real widget's host lua class

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClientCustomUIWidget)

**Runtime** · Server, Client

**Group** · UI Widgets

**Extends** · [`WoWClientWidget`](WoWClientWidget.md)

**Environment class** · `EnvLua.Core.WoWClientCustomUIWidget`

## Destroy

**Runtime** · Client

**Mode** · METHOD

**Has override**

Destroy a client-created runtime widget (CreateRuntimeUI) and its runtime children. Preset widgets are protected and return false.

**Returns**

- `Success` · `boolean` Whether cleanup completed.

## GetRelativePosition

**Runtime** · Client

**Mode** · METHOD

**Has override**

Get widget position (pixels) relative to its parent widget

**Returns**

- `result` · `FVector2D` The relative position (X, Y) in pixels

## GetRelativeScale

**Runtime** · Client

**Mode** · METHOD

**Has override**

Get widget scale relative to its parent widget

**Returns**

- `result` · `FVector2D` The relative scale (X, Y) in range 0~1

## GetVisible

**Runtime** · Client

**Mode** · METHOD

**Has override**

Get the widget's own visibility flag (same value as CustomUIAPI GetWidgetVisible)

## PauseAnimation

**Runtime** · Client

**Mode** · METHOD

**Has override**

Pause widget animation

## PlayAnimation

**Runtime** · Client

**Mode** · METHOD

**Has override**

Play widget animation. Position, Opacity, Scale and Angle are animated.

**Parameters**

- `AnimationTweenInfo` · `table` Tween config: Time(> 0, required), EasingStyle(0-9, default:0), EasingDirection(0-2, default:0), RepeatCount(default:0, -1=inf), Reverses(boolean, default:false), DelayTime(>= 0, default:0)
- `AnimationGoal` · `table` Target values: PositionX(number|nil), PositionY(number|nil), Opacity(number|nil, 0.0-1.0), Rotation(number|nil, -180-180), Scale(number|nil, >= 0)

## ResumeAnimation

**Runtime** · Client

**Mode** · METHOD

**Has override**

Resume widget animation

## SetAbsolutePosition

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set widget position with screen(canvas)-based mixed positioning (scale + pixel offset)

**Parameters**

- `ScaleX` · `number` Horizontal scale relative to the canvas (0~1)
- `OffsetX` · `number` Horizontal pixel offset
- `ScaleY` · `number` Vertical scale relative to the canvas (0~1)
- `OffsetY` · `number` Vertical pixel offset

## SetBackGroundOpacity

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set widget background opacity (0.0~1.0)

**Parameters**

- `Opacity` · `number` Background opacity value (0.0~1.0)

## SetFrameVisibility

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set widget frame is visible

**Parameters**

- `bVisible` · `boolean` Whether the frame is visible

## SetImageOpacity

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set widget image opacity (0.0~1.0). Only meaningful for widget types containing images

**Parameters**

- `Opacity` · `number` Image opacity value (0.0~1.0)

## SetInteraction

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set whether the widget can be clicked and interacted with

**Parameters**

- `bInteractive` · `boolean` Whether the widget is interactive

## SetOpacity

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set widget overall opacity (0.0~1.0)

**Parameters**

- `Opacity` · `number` Opacity value (0.0~1.0)

## SetRelativePosition

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set widget position with parent-based mixed positioning (scale + pixel offset)

**Parameters**

- `ScaleX` · `number` Horizontal scale relative to the parent widget (0~1)
- `OffsetX` · `number` Horizontal pixel offset
- `ScaleY` · `number` Vertical scale relative to the parent widget (0~1)
- `OffsetY` · `number` Vertical pixel offset

## SetRenderAngle

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set render rotation angle (degrees). Modifies the widget's render transform rotation

**Parameters**

- `Angle` · `number` Rotation angle in degrees (-360 to 360)

## SetSize

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set widget size (clamped by asset-defined max/min values)

**Parameters**

- `Width` · `number` Widget width
- `Height` · `number` Widget height

## SetTextOpacity

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set widget text opacity (0.0~1.0)

**Parameters**

- `Opacity` · `number` Text opacity value (0.0~1.0)

## SetVisible

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set widget visibility state, including all children. This is the most commonly used method to control UI show/hide

**Parameters**

- `bVisible` · `boolean` Whether to show the widget (true=visible, false=hidden)

## SetZOrder

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set this widget's ZOrder among its siblings under the same parent; higher values paint above lower values. A runtime Frame moves its whole subtree; inside a Frame the order only applies among that Frame's children. Re-ordering inside a Frame re-mounts its subtree, so avoid calling it every frame during interaction.

**Parameters**

- `ZOrder` · `number` Finite integer in -1000000..1000000, relative to siblings under the same parent.

**Returns**

- `Success` · `boolean` Whether the explicit order was accepted.

## StopAnimation

**Runtime** · Client

**Mode** · METHOD

**Has override**

Stop widget animation

**Parameters**

- `bReset` · `boolean` Whether Reset Animation

## Example

[Lua example `WoWClientCustomUIWidgetExample`](../Examples/14-WoWClientCustomUIWidget.lua)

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
---@class WoWClientCustomUIWidgetExample
local Example = {}

---@param owner WoWObject Client event owner.
---@param buttonUUID number Test button UUID from the editor canvas.
---@param targetUUID number Existing target widget UUID.
function Example.Run(owner, buttonUUID, targetUUID)
    assert(WoWClient, "Run on the client")
    local green = false
    owner:AddVPEvent(RcEventIdDefine.CustomUIClicked, function(playerState)
        -- Resolve at click time: the canvas may not exist during actor construction.
        ---@type WoWClientCustomUIWidget
        local target = WoWUIMgr:GetUIObjectByUUID(targetUUID)
        if not target then return end
        -- Opacity changes rendering; even opacity 0 does not disable hit testing.
        -- Use enabled/visibility settings when you intend to block interaction.
        target:SetOpacity(0.5)
        print("Target instance:", target:GetInstanceUUID())
    end, nil, buttonUUID)
end

return Example
```
