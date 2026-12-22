# FColor

Auto-generated wrapper for FColor

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FColor)

**Runtime** · Server, Client

**Group** · DataTypes

## Fields

### `A` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Alpha channel component.

### `B` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Blue channel component.

### `G` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Green channel component.

### `R` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Red channel component.

## DWColor

**Runtime** · Server, Client

**Mode** · METHOD

Calls DWColor.

## FromRGBE

**Runtime** · Server, Client

**Mode** · METHOD

Calls FromRGBE.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.

## InitFromString

**Runtime** · Server, Client

**Mode** · METHOD

Initializes value via InitFromString.

**Parameters**

- `InSourceString` · `string` Source text input.

## ReinterpretAsLinear

**Runtime** · Server, Client

**Mode** · METHOD

Calls ReinterpretAsLinear.

**Returns**

- `ret1` · `FLinearColor` Resulting linear color.

## ToHex

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToHex.

## ToPackedABGR

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToPackedABGR.

## ToPackedARGB

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToPackedARGB.

## ToPackedBGRA

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToPackedBGRA.

## ToPackedRGBA

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToPackedRGBA.

## ToString

**Runtime** · Server, Client

**Mode** · METHOD

Converts this value using ToString.

## WithAlpha

**Runtime** · Server, Client

**Mode** · METHOD

Calls WithAlpha.

**Parameters**

- `Alpha` · `integer` Alpha value.

**Returns**

- `ret1` · `FColor` Resulting color.

## clone

**Runtime** · Server, Client

**Mode** · METHOD

Creates a cloned copy of this value.

**Returns**

- `ret1` · `FColor` Resulting color.

## Example

[Lua example `ColorExampleGameMain`](../Examples/4-FColor.lua)

```lua
-- ColorExampleGameMain
-- Demonstrates basic FColor wrapper access from sandbox.

---@class ColorExampleGameMain:ServerGameMain
local ColorExampleGameMain = {}

local CServerGameMain = require("EnvLua.Core.WoWGameMain")
local FColor = import("Color")

function ColorExampleGameMain:OnStart()
    ColorExampleGameMain.__super.OnStart(self)
    print("[ColorExampleGameMain] OnStart")
end

function ColorExampleGameMain:OnGameProcessEvent(GameProcessType, Round, ...)
    if GameProcessType ~= Enum_GameProcessType.EnterGameProcess then
        return
    end

    print("[ColorExampleGameMain] EnterGameProcess Round=" .. tostring(Round))
    local color = FColor:New(255, 128, 0, 255)
    if not color then
        print("[ColorExampleGameMain] FColor.New failed")
        return
    end

    local hex = color:ToHex()
    print("[ColorExampleGameMain] color hex=" .. tostring(hex))
end

function ColorExampleGameMain:OnDestroy()
    ColorExampleGameMain.__super.OnDestroy(self)
    print("[ColorExampleGameMain] OnDestroy")
end

local CColorExampleGameMain = WoWClass(CServerGameMain, nil, ColorExampleGameMain)
return CColorExampleGameMain
```
