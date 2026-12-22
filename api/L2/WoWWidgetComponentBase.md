# WoWWidgetComponentBase

Widget Component wrapper. Provides a 3D surface in the world to render UMG widgets.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWWidgetComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWMeshComponentBase`](WoWMeshComponentBase.md)

## Fields

### `DrawSize` · `Vector2D`

**Runtime** · Server, Client

**Mode** · READ_WRITE

The size of the displayed quad in the world.

**Setter implementation**

```lua
function(self, Value)
    return WrapperRuleUtility.CallByAuthority(self, "DSSetDrawSize", "ClientSetDrawSize", Value)
end
```

### `Space` · `integer`

**Runtime** · Server, Client

**Mode** · READ_WRITE

The coordinate space in which the widget is rendered (0=World, 1=Screen).

**Setter implementation**

```lua
function(self, Value)
    return WrapperRuleUtility.CallByAuthority(self, "DSSetWidgetSpace", "ClientSetWidgetSpace", Value)
end
```

### `bFaceCamera` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether the widget always faces the camera. When true, the widget will continuously rotate to face the camera.

**Getter implementation**

```lua
function(Userdata)
    if not Userdata or not slua.isValid(Userdata) then
        return false
    end

    if Userdata.bFaceCamera ~= nil then
        return Userdata.bFaceCamera == true
    end
    return false
end
```

**Setter implementation**

```lua
function(Userdata, Value)
    if not Userdata or not slua.isValid(Userdata) then
        return
    end

    if Userdata.bFaceCamera ~= nil then
        Userdata.bFaceCamera = Value == true
    end
end
```

## GetDrawSize

**Runtime** · Server, Client

**Mode** · METHOD

Get the draw size of the quad in the world.

## GetUserWidgetObject

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the user widget object displayed by this component. On the server PlayerCharacter is required and the UserWidget proxy for that player is returned; on the client PlayerCharacter is optional and always ignored (a client only ever holds its own player's widget), returning the local player's real canvas widget, or nil if no widget is set (or not loaded yet).

**Parameters**

- `PlayerCharacter` · `WoWCharacter` character (required on server; optional and ignored on client - always the local player's widget)

## GetWidget

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the widget displayed by this component. Same as GetUserWidgetObject.

**Parameters**

- `PlayerCharacter` · `WoWCharacter` character (required on server; optional and ignored on client - always the local player's widget)

## GetWidgetSpace

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the current coordinate space for the widget. Requires reflection via Library.

## RequestRedraw

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Request that the widget be redrawn. On the server this broadcasts the redraw to all clients; on the client it redraws locally.

## SetBackgroundColor

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the background color and opacity for this widget. Server: broadcasts to all clients. Client: applies locally.

**Parameters**

- `NewBackgroundColor` · `LinearColor` The new background color.

## SetBlendMode

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the blend mode for the widget material. Server: broadcasts to all clients. Client: applies locally.

**Parameters**

- `NewBlendMode` · `integer` The new blend mode enum value.

## SetDrawAtDesiredSize

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set whether the widget should draw at its desired size. Server: broadcasts to all clients. Client: applies locally. Requires reflection via Library.

**Parameters**

- `bDrawAtDesiredSize` · `boolean` Whether to draw at desired size.

## SetDrawSize

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the draw size of the quad in the world. Server: replicates to all clients. Client: applies locally.

**Parameters**

- `Size` · `Vector2D` The new draw size.

## SetOpacityFromTexture

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the opacity from texture value. Server: broadcasts to all clients. Client: applies locally. Requires reflection via Library.

**Parameters**

- `Opacity` · `number` The opacity value from texture.

## SetPivot

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the pivot point of the widget. Server: replicates to all clients. Client: applies locally. Requires reflection via Library.

**Parameters**

- `NewPivot` · `Vector2D` The new pivot point.

## SetTintColorAndOpacity

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the tint color and opacity scale for this widget. Server: broadcasts to all clients. Client: applies locally.

**Parameters**

- `NewTintColorAndOpacity` · `LinearColor` The new tint color and opacity.

## SetWidget

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the widget to display by UI asset reference. Accepts either a UI resource preset (downloaded from the asset center) or a canvas preset (canvas already in this map, loads directly with no download - preferred). On the server the widget is created for every player and broadcast to all clients; on the client the asset is loaded locally for the local player only (no server round-trip - later server-side widget changes may override the local one).

**Parameters**

- `WidgetPath` · `UMGPreset` The UI asset to display: a UMGResPreset (asset center resource, downloads then loads) or a UMGCanvasPreset (canvas already in this map, loads directly with no download - recommended). (This parameter involves resource loading/unloading. Please explicitly register the preset in the vscode plugin and pass AssetRef to resolve this resource.)

## SetWidgetSpace

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the coordinate space for the widget (World or Screen). Server: replicates to all clients. Client: applies locally. Requires reflection via Library.

**Parameters**

- `NewSpace` · `integer` The new widget space (0=World, 1=Screen).
