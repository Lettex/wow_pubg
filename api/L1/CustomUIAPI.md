# CustomUIAPI

CustomUIAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/CustomUIAPI)

**Runtime** · Server, Client

**Group** · UI / HUD

## BindHPBarWidget

**Runtime** · Server, Client

**Mode** · METHOD

Bind a monster to a health bar widget.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to bind.
- `InstanceUUID` · `string` The progress bar widget instance UUID (not an EEntityType entity).

## ClearInputText

**Runtime** · Server, Client

**Mode** · METHOD

Clear the input text of an input-box widget at runtime.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to clear.
- `InstanceUUID` · `string` The input-box widget instance UUID (not an EEntityType entity).

**Returns**

- `result` · `boolean` true if the input box was found and cleared, false otherwise.

## CreateRuntimeUI

**Runtime** · Client

**Mode** · METHOD

Client-only: synchronously create one local runtime control (Button/1, Image/2, Text/3, ProgressBar/4, HPBar/5, Frame/8, InputText/9, VFX/10) and mount it on a canvas. The returned widget is ready to use. CanvasUUID is optional: it defaults to the map's Default canvas, or to a client-local host canvas on top of all canvases when the map has none (or it is not ready yet). Button/Image/Text/InputText/Frame classes are preloaded; other types may stall on first creation. Returns nil on failure.

**Parameters**

- `CanvasUUID` · `number|nil` Optional target canvas UUID; when omitted the first argument is ControlType.
- `ControlType` · `number|string` Control type number or name.

**Returns**

- `result` · `userdata|nil` Widget
- `result` · `number|nil` RuntimeWidgetUUID

## GetPointerPosition

**Runtime** · Client

**Mode** · METHOD

Client-only: read mouse/touch position in DPI-adjusted viewport UI units (same units as GetViewportSize). This is not canvas-local space.

**Parameters**

- `FingerIndex` · `number` -1 for mouse, 0..9 for a specific touch.

**Returns**

- `Position` · `FVector2D` DPI-adjusted viewport position.
- `Pressed` · `boolean` Pointer button or finger held down.
- `Valid` · `boolean` Position available for this pointer.

## GetRelativePosition

**Runtime** · Server, Client

**Mode** · METHOD

Get widget center position in viewport pixels relative to its parent widget's origin.
Relative to the parent widget: the origin is its top-left corner; return the widget center in pixels relative to that origin.
- X/Y: viewport pixel coordinates relative to the parent's top-left corner
* X>0 is right of the parent origin; Y>0 is below it (screen coordinates, with positive Y downward)
- Z: always 0; a placeholder with no functional meaning
Although the return type is Vector3D, only X and Y are meaningful.
Root nodes use the canvas as their parent, so the returned pixel coordinates are relative to the canvas origin.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).

**Returns**

- `result` · `FVector` The relative position as a Vector3D: X/Y are viewport pixels of the widget center relative to the parent's top-left corner (X right-positive, Y down-positive in screen space); Z is always 0. Only the first two (X, Y) components are meaningful - Z is padding and can be ignored. Returns (0, 0, 0) if not found.

## GetRelativeScale

**Runtime** · Server, Client

**Mode** · METHOD

Get widget scale (center position) relative to its parent widget.
Relative to the parent widget: the origin is its top-left corner; return the widget center as proportions of the parent size.
- X/Y: dimensionless proportions of the parent size in [0, 1]
* X=0 places the center at the parent's left edge; X=1 places it at the right edge
* Y=0 places the center at the parent's top edge; Y=1 places it at the bottom edge
- Z: always 0; a placeholder with no functional meaning
Although the return type is Vector3D, only X and Y are meaningful; a component is 0 if the corresponding parent dimension is 0.
Root nodes use the canvas as their parent, so the returned proportions are relative to the canvas.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).

**Returns**

- `result` · `FVector` The relative scale as a Vector3D: X/Y are dimensionless ratios [0, 1] of the widget center relative to the parent's top-left corner (0 = parent left/top edge, 1 = parent right/bottom edge); Z is always 0. Only the first two (X, Y) components are meaningful - Z is padding and can be ignored. Returns (0, 0, 0) if not found.

## GetUMGVisible

**Runtime** · Server, Client

**Mode** · METHOD

Get UMG canvas visibility for a specified player.

**Parameters**

- `PlayerUUID` · `number` The player UUID.
- `InstanceUUID` · `string` The UMG canvas instance UUID (not an EEntityType entity).

**Returns**

- `result` · `boolean` Whether the UMG canvas is currently visible.

## GetViewportSize

**Runtime** · Client

**Mode** · METHOD

Client-only: viewport size in DPI-adjusted UI units (viewport pixels / viewport scale), the same units as GetPointerPosition. Returns (0,0) before the viewport is ready.

**Returns**

- `Size` · `FVector2D` Viewport size in UI units.

## HideAndStopVFXWidget

**Runtime** · Server, Client

**Mode** · METHOD

Hide the VFX widget and stop its effect.

**Parameters**

- `PlayerUUID` · `number` The player UUID.
- `InstanceUUID` · `string` The VFX widget instance UUID.

## PauseWidgetAnimation

**Runtime** · Server, Client

**Mode** · METHOD

Pause widget animation for a specified player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to pause.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).

## PlayWidgetAnimation

**Runtime** · Server, Client

**Mode** · METHOD

Play widget animation for a specified player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to play.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).
- `AnimationTweenInfo` · `table` The animation tween information.Tween config: Time(> 0, required), EasingStyle(0-9, default:0), EasingDirection(0-2, default:0), RepeatCount(default:0, -1=inf), Reverses(boolean, default:false), DelayTime(>= 0, default:0).
- `AnimationGoal` · `table` The animation goal parameters.Target values: PositionX(number|nil), PositionY(number|nil), Opacity(number|nil, 0.0-1.0), Rotation(number|nil, -3600-3600), Scale(number|nil, >0)).

## ResumeWidgetAnimation

**Runtime** · Server, Client

**Mode** · METHOD

Resume widget animation for a specified player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to resume.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).

## SetAbsolutePosition

**Runtime** · Server, Client

**Mode** · METHOD

Set widget position with screen(canvas)-based mixed positioning (ratio scale + pixel offset).
Relative to the canvas (screen): the origin is its top-left corner; target center = canvas size * Scale + Offset.
- ScaleX/ScaleY: dimensionless proportions of the canvas size in [0, 1]
* Scale=0 places the center at the canvas origin (top-left); Scale=1 places it at the bottom-right
* For example, 0.5 is the horizontal/vertical midpoint of the canvas
- OffsetX/OffsetY: viewport pixel offsets, added to the scaled position to obtain the final center
* For example, ScaleX=0.5 and OffsetX=10 place the center 10 pixels to the right of the canvas horizontal midpoint
Convert the resolved target center to a parent-relative anchor and replicate it to clients; root nodes use the canvas as their parent.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).
- `ScaleX` · `number` Horizontal scale relative to the canvas, dimensionless ratio [0, 1] (0 = canvas left, 1 = canvas right).
- `OffsetX` · `number` Horizontal pixel offset added to the scaled center, in viewport pixels.
- `ScaleY` · `number` Vertical scale relative to the canvas, dimensionless ratio [0, 1] (0 = canvas top, 1 = canvas bottom).
- `OffsetY` · `number` Vertical pixel offset added to the scaled center, in viewport pixels.

## SetAllPlayerTextContent

**Runtime** · Server

**Mode** · METHOD

Set the text content of text widgets for all players.

**Parameters**

- `InstanceUUID` · `string` The text widget instance UUID (not an EEntityType entity).
- `Text` · `string` The text content.

## SetAllPlayerTextWidgetColor

**Runtime** · Server

**Mode** · METHOD

Set the text color of text widgets for all players.

**Parameters**

- `InstanceUUID` · `string` The text widget instance UUID (not an EEntityType entity).
- `Color` · `FVector` Color (R, G, B components 0-1).

## SetAllPlayerTextWidgetFontSize

**Runtime** · Server

**Mode** · METHOD

Set the font size of text widgets for all players.

**Parameters**

- `InstanceUUID` · `string` The text widget instance UUID (not an EEntityType entity).
- `Size` · `number` The font size.

## SetButtonNormalImage

**Runtime** · Server, Client

**Mode** · METHOD

Set button widget normal state image. The optional UV arguments are client-only and local (ignored on the server); UV cropping applies only to custom images.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The button widget instance UUID (not an EEntityType entity).
- `ImageID` · `number` The image asset ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `Enabled` · `boolean|nil` Omit to retain UV; true enables cropping; false disables cropping. Client only.
- `MinU` · `number|nil` Left U (0..1).
- `MinV` · `number|nil` Top V (0..1).
- `MaxU` · `number|nil` Right U (0..1).
- `MaxV` · `number|nil` Bottom V (0..1).

## SetButtonNormalImageUV

**Runtime** · Client

**Mode** · METHOD

Client-only, local (not replicated or saved): set normalized UV cropping of a button's normal image. Same rules as SetImageWidgetUV.

**Parameters**

- `PlayerUUID` · `WoWPlayerStateBase` Ignored on the client (always the local player).
- `InstanceUUID` · `string` Target button instance UUID, not an entity UUID.
- `Enabled` · `boolean` true enables cropping; false disables cropping and keeps omitted coordinates.
- `MinU` · `number|nil` Left U (0..1).
- `MinV` · `number|nil` Top V (0..1).
- `MaxU` · `number|nil` Right U (0..1).
- `MaxV` · `number|nil` Bottom V (0..1).

**Returns**

- `Accepted` · `boolean` Whether any target widget accepted the request.

## SetButtonPressedImage

**Runtime** · Server, Client

**Mode** · METHOD

Set button widget pressed state image. The optional UV arguments are client-only and local (ignored on the server); UV cropping applies only to custom images.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The button widget instance UUID (not an EEntityType entity).
- `ImageID` · `number` The image asset ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `Enabled` · `boolean|nil` Omit to retain UV; true enables cropping; false disables cropping. Client only.
- `MinU` · `number|nil` Left U (0..1).
- `MinV` · `number|nil` Top V (0..1).
- `MaxU` · `number|nil` Right U (0..1).
- `MaxV` · `number|nil` Bottom V (0..1).

## SetButtonPressedImageUV

**Runtime** · Client

**Mode** · METHOD

Client-only, local (not replicated or saved): set normalized UV cropping of a button's pressed image. Same rules as SetImageWidgetUV.

**Parameters**

- `PlayerUUID` · `WoWPlayerStateBase` Ignored on the client (always the local player).
- `InstanceUUID` · `string` Target button instance UUID, not an entity UUID.
- `Enabled` · `boolean` true enables cropping; false disables cropping and keeps omitted coordinates.
- `MinU` · `number|nil` Left U (0..1).
- `MinV` · `number|nil` Top V (0..1).
- `MaxU` · `number|nil` Right U (0..1).
- `MaxV` · `number|nil` Bottom V (0..1).

**Returns**

- `Accepted` · `boolean` Whether any target widget accepted the request.

## SetButtonText

**Runtime** · Server, Client

**Mode** · METHOD

Set button widget text.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The button widget instance UUID (not an EEntityType entity).
- `Text` · `string` The text content.

## SetButtonTextColor

**Runtime** · Server, Client

**Mode** · METHOD

Set button widget text color.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The button widget instance UUID (not an EEntityType entity).
- `Color` · `FVector` Color (R, G, B components 0-1).

## SetButtonTextFontSize

**Runtime** · Server, Client

**Mode** · METHOD

Set button widget text font size.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The button widget instance UUID (not an EEntityType entity).
- `Size` · `number` The font size.

## SetHPBarWidgetParameter

**Runtime** · Server, Client

**Mode** · METHOD

Set the parameters of a health bar widget.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `InstanceUUID` · `string` The progress bar widget instance UUID (not an EEntityType entity).
- `HPColor` · `FVector` HP bar color (R, G, B components 0-1).
- `IsShowHPNumber` · `boolean` Whether to display health value as number.
- `NameLocation` · `number` The monster name display position.
- `NameColor` · `FVector` Name text color (R, G, B components 0-1).
- `NameFontSize` · `number` The monster name font size.

## SetImageWidgetColor

**Runtime** · Server, Client

**Mode** · METHOD

Set the color of an image widget.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The image widget instance UUID (not an EEntityType entity).
- `Color` · `FVector` Color (R, G, B components 0-1).

## SetImageWidgetContent

**Runtime** · Server, Client

**Mode** · METHOD

Set the image content of an image widget. The optional UV arguments are client-only and local (ignored on the server); UV cropping applies only to custom images.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The image widget instance UUID (not an EEntityType entity).
- `ImageID` · `number` The image asset ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `Enabled` · `boolean|nil` Omit to retain UV; true enables cropping; false disables cropping. Client only.
- `MinU` · `number|nil` Left U (0..1).
- `MinV` · `number|nil` Top V (0..1).
- `MaxU` · `number|nil` Right U (0..1).
- `MaxV` · `number|nil` Bottom V (0..1).

## SetImageWidgetContentByAvatarImageID

**Runtime** · Server

**Mode** · METHOD

A later SetImageWidgetContent(ImageID) call will override the image.

**Parameters**

- `PlayerUUID` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The image widget instance UUID (not an EEntityType entity).
- `AvatarImageID` · `number` The opaque avatar image token from FriendAPI or PlayerAPI.GetPlayerAvatarImageID.

## SetImageWidgetUV

**Runtime** · Client

**Mode** · METHOD

Client-only, local (not replicated or saved): set normalized UV cropping of an image widget (or a button's normal image).
UV cropping applies only to custom images; official images keep their built-in atlas region.
Supplied coordinates are rounded to one decimal place; precision adjustments emit a warning.
When enabled, coordinates are clamped to 0..1, endpoints are sorted and empty rectangles show the full image.

**Parameters**

- `PlayerUUID` · `WoWPlayerStateBase` Ignored on the client (always the local player).
- `InstanceUUID` · `string` Target widget instance UUID, not an entity UUID.
- `Enabled` · `boolean` true enables cropping; false disables cropping and keeps omitted coordinates.
- `MinU` · `number|nil` Left U (0..1); omitted: 0 when enabled, unchanged when disabled.
- `MinV` · `number|nil` Top V (0..1); omitted: 0 when enabled, unchanged when disabled.
- `MaxU` · `number|nil` Right U (0..1); omitted: 1 when enabled, unchanged when disabled.
- `MaxV` · `number|nil` Bottom V (0..1); omitted: 1 when enabled, unchanged when disabled.

**Returns**

- `Accepted` · `boolean` Whether any target widget accepted the request.

## SetProgressBarWidgetMaxValue

**Runtime** · Server, Client

**Mode** · METHOD

Set the maximum value of a progress bar widget.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The progress bar widget instance UUID (not an EEntityType entity).
- `MaxValue` · `number` The maximum value.

## SetProgressBarWidgetMinValue

**Runtime** · Server, Client

**Mode** · METHOD

Set the minimum value of a progress bar widget.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The progress bar widget instance UUID (not an EEntityType entity).
- `MinValue` · `number` The minimum value.

## SetProgressBarWidgetValue

**Runtime** · Server, Client

**Mode** · METHOD

Set the value of a progress bar widget.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The progress bar widget instance UUID (not an EEntityType entity).
- `Value` · `number` The current value.

## SetRelativePosition

**Runtime** · Server, Client

**Mode** · METHOD

Set widget position with parent-based mixed positioning (ratio scale + pixel offset).
Relative to the parent widget: the origin is its top-left corner; target center = parent origin + parent size * Scale + Offset.
- ScaleX/ScaleY: dimensionless proportions of the parent size in [0, 1]
* Scale=0 places the center at the parent origin (top-left); Scale=1 places it at the bottom-right
* For example, 0.5 is the horizontal/vertical midpoint of the parent
- OffsetX/OffsetY: viewport pixel offsets, added to the scaled position to obtain the final center
* For example, ScaleX=0.5 and OffsetX=10 place the center 10 pixels to the right of the parent horizontal midpoint
Convert the resolved target center to a parent-relative anchor and replicate it to clients; root nodes use the canvas as their parent.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).
- `ScaleX` · `number` Horizontal scale relative to the parent widget, dimensionless ratio [0, 1] (0 = parent left, 1 = parent right).
- `OffsetX` · `number` Horizontal pixel offset added to the scaled center, in viewport pixels.
- `ScaleY` · `number` Vertical scale relative to the parent widget, dimensionless ratio [0, 1] (0 = parent top, 1 = parent bottom).
- `OffsetY` · `number` Vertical pixel offset added to the scaled center, in viewport pixels.

## SetTextContent

**Runtime** · Server, Client

**Mode** · METHOD

Set the text content of a text widget.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to set; nil means all players on DS; on client it means the local player.
- `InstanceUUID` · `string` The text widget instance UUID (not an EEntityType entity).
- `Text` · `string` The text content.

## SetTextWidgetColor

**Runtime** · Server, Client

**Mode** · METHOD

Set the text color of a text widget.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to set; nil means all players on DS; on client it means the local player.
- `InstanceUUID` · `string` The text widget instance UUID (not an EEntityType entity).
- `Color` · `FVector` Color (R, G, B components 0-1).

## SetTextWidgetFontSize

**Runtime** · Server, Client

**Mode** · METHOD

Set the font size of a text widget.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to set; nil means all players on DS; on client it means the local player.
- `InstanceUUID` · `string` The text widget instance UUID (not an EEntityType entity).
- `Size` · `number` The font size.

## SetUMGVisible

**Runtime** · Server, Client

**Mode** · METHOD

Set UMG canvas visibility

**Parameters**

- `PlayerUUID` · `number` The player UUID.
- `InstanceUUID` · `string` The UMG canvas instance UUID (not an EEntityType entity).
- `bVisible` · `boolean` Whether to show the UMG canvas.

## SetWidgetBackGroundOpacity

**Runtime** · Server, Client

**Mode** · METHOD

Set widget background opacity for a specified player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).
- `Opacity` · `number` The opacity value.

## SetWidgetFrameVisibility

**Runtime** · Server, Client

**Mode** · METHOD

Set widget frame visibility for a specified player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).
- `Visibility` · `boolean` The visibility state.

## SetWidgetImageOpacity

**Runtime** · Server, Client

**Mode** · METHOD

Set widget image opacity for a specified player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).
- `Opacity` · `number` The opacity value.

## SetWidgetInteraction

**Runtime** · Server, Client

**Mode** · METHOD

Set widget interactivity for a specified player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).
- `bInteractive` · `boolean` Whether the widget can be interacted with.

## SetWidgetOpacity

**Runtime** · Server, Client

**Mode** · METHOD

Set widget opacity for a specified player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).
- `Opacity` · `number` The opacity value.

## SetWidgetPosition

**Runtime** · Server

**Mode** · METHOD

Set widget position for a specified player (screen-percentage based, parent-relative).
Relative to the parent widget: the origin is its top-left corner; X/Y express the widget center as percentages of the parent size [0, 100]:
- X=0 places the center at the parent's left edge; X=100 places it at the right edge
- Y=0 places the center at the parent's top edge; Y=100 places it at the bottom edge
- Clamp the actual center to keep the entire widget within its parent (when widget width and height are nonzero)
Root nodes use the canvas as their parent; X/Y are always percentages with no pixel offset.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).
- `X` · `number` Horizontal coordinate as a percentage of the parent [0, 100] (0 = left edge, 100 = right edge).
- `Y` · `number` Vertical coordinate as a percentage of the parent [0, 100] (0 = top edge, 100 = bottom edge).

## SetWidgetRenderAngle

**Runtime** · Server, Client

**Mode** · METHOD

Set widget render angle for a specified player.

**Parameters**

- `PlayerUUID` · `number` The player UUID.
- `InstanceUUID` · `string` The widget instance UUID.
- `Angle` · `number` Rotation angle in degrees.

## SetWidgetSize

**Runtime** · Server, Client

**Mode** · METHOD

Set widget size for a specified player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).
- `Width` · `number` The width value.
- `Height` · `number` The height value.

## SetWidgetText

**Runtime** · Server, Client

**Mode** · METHOD

Set widget text for a specified player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).
- `Text` · `string` The text content.

## SetWidgetTextOpacity

**Runtime** · Server, Client

**Mode** · METHOD

Set widget text opacity for a specified player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).
- `Opacity` · `number` The opacity value.

## SetWidgetVisible

**Runtime** · Server, Client

**Mode** · METHOD

Set the visibility of a specified widget for a specified player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).
- `bVisible` · `boolean` Whether to show the widget.

## ShowAndPlayVFXWidget

**Runtime** · Server, Client

**Mode** · METHOD

Show the VFX widget and play its effect.

**Parameters**

- `PlayerUUID` · `number` The player UUID.
- `InstanceUUID` · `string` The VFX widget instance UUID.

## StopWidgetAnimation

**Runtime** · Server, Client

**Mode** · METHOD

Stop widget animation for a specified player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to stop.
- `InstanceUUID` · `string` The widget instance UUID (not an EEntityType entity).
- `bIsReset` · `boolean` Whether to reset the animation to initial state.

## ViewportPixelToUMGRelativePos

**Runtime** · Client

**Mode** · METHOD

Client-only. Convert a viewport pixel position — the Loc from PlayerTouchScreenPressed/Moved events — into the main custom-UI canvas local coordinates, the same space as GetRelativePosition for root widgets, so the result can be compared with widget positions directly for touch hit-testing. Returns nil when the canvas layer is not ready (server, editor mode, or offline build).

**Parameters**

- `Loc` · `FVector|FVector2D` Viewport pixel position; pass the Loc from PlayerTouchScreen* events as-is.

**Returns**

- `Position` · `FVector|nil` Canvas-local position FVector(X, Y, 0) in the same space as GetRelativePosition; nil when unavailable.

## Example

[Lua example `CustomUIAPIExample`](../Examples/36-CustomUIAPI.lua)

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
```
