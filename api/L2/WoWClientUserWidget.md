# WoWClientUserWidget

Client-side WoWUserWidget wrapper - wraps the real canvas LuaUserWidget, navigation methods return real child widget proxies

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClientUserWidget)

**Runtime** · Server, Client

**Group** · UI Widgets

**Extends** · [`WoWClientWidget`](WoWClientWidget.md)

**Environment class** · `EnvLua.Core.WoWClientUserWidget`

## GetAllWidgets

**Runtime** · Client

**Mode** · METHOD

**Has override**

Return an array of all child Widget instances under this canvas. Only valid after OnAllChildrenReady

## GetRootWidget

**Runtime** · Client

**Mode** · METHOD

**Has override**

Return the root child Widget instance under this canvas; returns nil if there is no root. Only valid after OnAllChildrenReady

## GetVisible

**Runtime** · Client

**Mode** · METHOD

**Has override**

Get current canvas widget visibility state

## GetWidgetFromName

**Runtime** · Client

**Mode** · METHOD

**Has override**

Find and return the child Widget instance by name, commonly used to locate a child widget inside a canvas by its name. Only valid after OnAllChildrenReady

**Parameters**

- `WidgetName` · `string` The name of the target child widget

## OnAllChildrenReady

**Runtime** · Client

**Mode** · METHOD

**Implementable method**

Callback when the canvas and all its child widgets have finished loading. Fired once per runtime canvas instance.

**Parameters**

- `bAllSuccess` · `boolean` Whether all child widgets loaded successfully

## OnPostConstruct

**Runtime** · Client

**Mode** · METHOD

**Implementable method**

Callback after canvas construction is complete (hook finished). Child widgets may not be fully loaded yet - prefer OnAllChildrenReady when child references are needed.

## OnReceiveDestruct

**Runtime** · Client

**Mode** · METHOD

**Implementable method**

Callback before the canvas is destroyed. After it returns, the host automatically unhooks the sandbox binding and destroys the widget. No parameters; the destruct reason is only logged host-side.

## SetRenderAngle

**Runtime** · Client

**Mode** · METHOD

**Has override**

Set render rotation angle (degrees). Modifies the canvas widget's render transform rotation

**Parameters**

- `Angle` · `number` Rotation angle in degrees (-360 to 360)

## SetVisible

**Runtime** · Client

**Mode** · METHOD

Set canvas widget visibility state

**Parameters**

- `bVisible` · `boolean` Whether to show the canvas (true=visible, false=hidden)

## SetZOrder

**Runtime** · Client

**Mode** · METHOD

Set the canvas z-order (stacking order among canvases; larger values render on top). Imported/script-created canvases default to 0, so use this to dynamically restack canvases loaded via WoWUIMgr

**Parameters**

- `ZOrder` · `number` New z-order value (larger renders on top)
