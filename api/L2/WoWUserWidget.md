# WoWUserWidget

Env-facing WoWUserWidget wrapper - UserWidget viewport and appearance methods

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWUserWidget)

**Runtime** · Server

**Group** · UI Widgets

**Extends** · [`WoWWidget`](WoWWidget.md)

## GetAllWidgets

**Runtime** · Server

**Mode** · METHOD

Return an array of all accessible child Widget instances under this UserWidget

## GetRootWidget

**Runtime** · Server

**Mode** · METHOD

Return the root child Widget instance under this UserWidget; returns nil if there is no root

## GetWidgetFromName

**Runtime** · Server

**Mode** · METHOD

Find and return the child Widget instance by name, commonly used to locate a child widget inside a UMG by its name

**Parameters**

- `WidgetName` · `string` The name of the target child widget
