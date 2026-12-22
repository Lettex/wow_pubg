# WoWCustomUIWidget

WoWCustomWidget base wrapper - common UI control methods for all widget types

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCustomUIWidget)

**Runtime** · Server

**Group** · UI Widgets

**Extends** · [`WoWWidget`](WoWWidget.md)

## ClearInputText

**Runtime** · Server

**Mode** · METHOD

Clear the input text of an input-box widget at runtime. Only meaningful for input-box widgets.

**Returns**

- `result` · `boolean` true if the input box was found and cleared, false otherwise

## GetRelativePosition

**Runtime** · Server

**Mode** · METHOD

Get widget position (pixels) relative to its parent widget

**Returns**

- `result` · `FVector2D` The relative position (X, Y) in pixels

## GetRelativeScale

**Runtime** · Server

**Mode** · METHOD

Get widget scale relative to its parent widget

**Returns**

- `result` · `FVector2D` The relative scale (X, Y) in range 0~1

## GetVisible

**Runtime** · Server

**Mode** · METHOD

Get widget (or UMG canvas) current visibility state

**Returns**

- `result` · `boolean` Whether the widget is currently visible

## HideAndStopVFX

**Runtime** · Server

**Mode** · METHOD

Hide the VFX widget and stop its effect. Only meaningful for VFX widgets.

## PauseAnimation

**Runtime** · Server

**Mode** · METHOD

Pause widget animation

## PlayAnimation

**Runtime** · Server

**Mode** · METHOD

Play widget animation. Position, Opacity, Scale and Angle are animated.

**Parameters**

- `AnimationTweenInfo` · `table` Tween config: Time(> 0, required), EasingStyle(0-9, default:0), EasingDirection(0-2, default:0), RepeatCount(default:0, -1=inf), Reverses(boolean, default:false), DelayTime(>= 0, default:0)
- `AnimationGoal` · `table` Target values: PositionX(number|nil), PositionY(number|nil), Opacity(number|nil, 0.0-1.0), Rotation(number|nil, -180-180), Scale(number|nil, >= 0)

## ResumeAnimation

**Runtime** · Server

**Mode** · METHOD

Resume widget animation

## SetAbsolutePosition

**Runtime** · Server

**Mode** · METHOD

Set widget position with screen(canvas)-based mixed positioning (scale + pixel offset)

**Parameters**

- `ScaleX` · `number` Horizontal scale relative to the canvas (0~1)
- `OffsetX` · `number` Horizontal pixel offset
- `ScaleY` · `number` Vertical scale relative to the canvas (0~1)
- `OffsetY` · `number` Vertical pixel offset

## SetBackGroundOpacity

**Runtime** · Server

**Mode** · METHOD

Set widget background opacity (0.0~1.0)

**Parameters**

- `Opacity` · `number` Background opacity value (0.0~1.0)

## SetFrameVisibility

**Runtime** · Server

**Mode** · METHOD

Set widget frame is visible

**Parameters**

- `bVisible` · `boolean` Whether the frame is visible

## SetImageOpacity

**Runtime** · Server

**Mode** · METHOD

Set widget image opacity (0.0~1.0)

**Parameters**

- `Opacity` · `number` Image opacity value (0.0~1.0)

## SetInteraction

**Runtime** · Server

**Mode** · METHOD

Set whether the widget can be clicked and interacted with

**Parameters**

- `bInteractive` · `boolean` Whether the widget is interactive

## SetOpacity

**Runtime** · Server

**Mode** · METHOD

Set widget overall opacity (0.0~1.0)

**Parameters**

- `Opacity` · `number` Opacity value (0.0~1.0)

## SetPosition

**Runtime** · Server

**Mode** · METHOD

[Deprecated, no longer maintained] Set widget position using percentage coordinates (0~100). Prefer SetAbsolutePosition (canvas-based) or SetRelativePosition (parent-based) for new code.

**Parameters**

- `X` · `number` X position percentage (0~100)
- `Y` · `number` Y position percentage (0~100)

## SetRelativePosition

**Runtime** · Server

**Mode** · METHOD

Set widget position with parent-based mixed positioning (scale + pixel offset)

**Parameters**

- `ScaleX` · `number` Horizontal scale relative to the parent widget (0~1)
- `OffsetX` · `number` Horizontal pixel offset
- `ScaleY` · `number` Vertical scale relative to the parent widget (0~1)
- `OffsetY` · `number` Vertical pixel offset

## SetSize

**Runtime** · Server

**Mode** · METHOD

Set widget size (clamped by asset-defined max/min values)

**Parameters**

- `Width` · `number` Widget width
- `Height` · `number` Widget height

## SetText

**Runtime** · Server

**Mode** · METHOD

Set widget text content

**Parameters**

- `Text` · `string` Text content to display

## SetTextOpacity

**Runtime** · Server

**Mode** · METHOD

Set widget text opacity (0.0~1.0)

**Parameters**

- `Opacity` · `number` Text opacity value (0.0~1.0)

## SetVisible

**Runtime** · Server

**Mode** · METHOD

Set widget visibility

**Parameters**

- `bVisible` · `boolean` Whether to show the widget

## ShowAndPlayVFX

**Runtime** · Server

**Mode** · METHOD

Show the VFX widget and play its effect. Only meaningful for VFX widgets.

## StopAnimation

**Runtime** · Server

**Mode** · METHOD

Stop widget animation

**Parameters**

- `bReset` · `boolean` Whether Reset Animation
