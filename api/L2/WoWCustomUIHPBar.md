# WoWCustomUIHPBar

WoWCustomHPBar wrapper - sandbox OOP wrapper for HP bar widget control

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCustomUIHPBar)

**Runtime** · Server

**Group** · UI Widgets

**Extends** · [`WoWCustomUIWidget`](WoWCustomUIWidget.md)

## BindMonster

**Runtime** · Server

**Mode** · METHOD

Bind HP bar widget to the specified monster; the bar will automatically track the monster's HP changes

**Parameters**

- `Monster` · `WoWCharacter` Monster

## SetHPBarParameter

**Runtime** · Server

**Mode** · METHOD

Set HP bar display parameters (color, show HP number, name location, name color, name font size)

**Parameters**

- `Monster` · `WoWCharacter` Monster
- `HPColor` · `table` HP bar color {X=R, Y=G, Z=B}, each component range 0.0~1.0
- `IsShowHPNumber` · `boolean` Whether to show HP number
- `NameLocation` · `number` Name location enum (0=top center, 1=top left, 2=top right, 3=bottom center, 4=bottom left, 5=bottom right, 6=hide name)
- `NameColor` · `table` Name color {X=R, Y=G, Z=B}, each component range 0.0~1.0
- `NameFontSize` · `number` Name font size
