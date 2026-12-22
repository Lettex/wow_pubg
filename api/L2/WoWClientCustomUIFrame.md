# WoWClientCustomUIFrame

Client-side WoWCustomUIFrame wrapper - wraps the real Frame(group) widget

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClientCustomUIFrame)

**Runtime** · Server, Client

**Group** · UI Widgets

**Extends** · [`WoWClientCustomUIWidget`](WoWClientCustomUIWidget.md)

## AddChild

**Runtime** · Unspecified

**Mode** · METHOD

**Has override**

Attach a local runtime widget to this runtime Frame. Both must be created by CreateRuntimeUI on the same canvas. The child keeps its on-screen position; afterwards its position is relative to the Frame, and the Frame's visibility, opacity, layout, animation, ZOrder and destruction apply to the subtree.

**Parameters**

- `Child` · `userdata` Local runtime child widget

**Returns**

- `Success` · `boolean` Whether attachment succeeded
