# WoWWidget

Env-facing WoWWidget wrapper - base widget control methods (visibility, enabled, clipping, render transform)

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWWidget)

**Runtime** · Server

**Group** · UI Widgets

**Extends** · [`WoWObject`](WoWObject.md)

## Fields

### `Visible`

**Runtime** · Server

**Mode** · READ_ONLY

Widget visibility state (boolean)

**Getter implementation**

```lua
function(userdata)
    return userdata:GetVisible()
end
```

### `bIsEnabled`

**Runtime** · Server

**Mode** · READ_ONLY

Whether the widget is enabled (interactive). Disabling makes the widget non-interactive

**Getter implementation**

```lua
function(userdata)
    return userdata:GetIsEnabled()
end
```

## GetIsEnabled

**Runtime** · Server

**Mode** · METHOD

Get whether the widget is currently enabled (interactive)

## GetVisible

**Runtime** · Server

**Mode** · METHOD

Get current widget visibility state

## IsVisible

**Runtime** · Server

**Mode** · METHOD

Check if widget is currently visible. Convenience wrapper around GetVisible

## SetIsEnabled

**Runtime** · Server

**Mode** · METHOD

Set whether the widget is enabled (interactive). Disabling makes the widget non-interactive (no click/drag/hover events)

**Parameters**

- `bInIsEnabled` · `boolean` Whether to enable the widget

## SetRenderAngle

**Runtime** · Server

**Mode** · METHOD

Set render rotation angle (degrees). Modifies the widget's render transform rotation

**Parameters**

- `Angle` · `number` Rotation angle in degrees (-360 to 360)

## SetVisible

**Runtime** · Server

**Mode** · METHOD

Set widget visibility state, including all children. This is the most commonly used method to control UI show/hide

**Parameters**

- `bVisible` · `boolean` Whether to show the widget (true=visible, false=hidden)
