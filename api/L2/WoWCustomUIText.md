# WoWCustomUIText

WoWCustomText wrapper - sandbox OOP wrapper for text widget control

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCustomUIText)

**Runtime** · Server

**Group** · UI Widgets

**Extends** · [`WoWCustomUIWidget`](WoWCustomUIWidget.md)

## SetTextColor

**Runtime** · Server

**Mode** · METHOD

Set text widget color for the specified player

**Parameters**

- `Color` · `table` Color value {X=R, Y=G, Z=B}, each component range 0.0~1.0

## SetTextContent

**Runtime** · Server

**Mode** · METHOD

Set text widget content for the specified player

**Parameters**

- `Text` · `string` Text content to display

## SetTextFontSize

**Runtime** · Server

**Mode** · METHOD

Set text widget font size for the specified player (1~72)

**Parameters**

- `Size` · `int` Font size (1~72)
