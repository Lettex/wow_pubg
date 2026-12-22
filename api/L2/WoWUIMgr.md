# WoWUIMgr

WoWUIMgr

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWUIMgr)

**Runtime** · Server, Client

**Group** · Utility

**Environment class** · `EnvLua.Core.SubManager.WoWUIMgr`

## ClientLoadUMGResAsync

**Runtime** · Client

**Mode** · METHOD

Asynchronously load a UI resource and create a canvas for the local player, without any player argument. Accepts either a UI-resource preset (resource center, downloads on first use) or a canvas preset (map data, no download, faster — recommended). This is the recommended way to create UI in client scripts: client-local loading skips the DS download and replication round-trip. The callback fires only after the canvas and all of its child widgets have finished loading, and receives the real canvas widget, or nil on failure.

**Parameters**

- `AssetRef` · `table` UI resource reference obtained via AssetRef[RefKey]: a UI-resource preset (downloads on first use) or a canvas preset (map data, no download, faster — recommended)
- `Func` · `function` Load-complete callback function(Widget): the real canvas widget on success, nil on failure

**Returns**

- `result` · `number|nil` Request id for future use (e.g. cancel), nil when the request is invalid

## CreateRuntimeUI

**Runtime** · Client

**Mode** · METHOD

Synchronously create one local runtime UI control for the local player and mount it on a canvas, mirroring CustomUIAPI.CreateRuntimeUI. Returns the ready widget (immediately usable) plus its Instance UUID for visual-programming events. CanvasUUID is optional: it defaults to the map's Default canvas, or to a client-local host canvas on top of all canvases when the map has none (or it is not ready yet). ControlType accepts a number or the type name string (Button/1, Image/2, Text/3, ProgressBar/4, HPBar/5, Frame/8, InputText/9, VFX/10). Button/Image/Text/InputText/Frame classes are preloaded; other types may stall on first creation. The caller must handle the nil failure branch.

**Parameters**

- `CanvasUUID` · `number|nil` Optional target UI canvas Instance UUID. Omit it to use the default host canvas.
- `ControlType` · `number|string` Control type: number or name string (Button/1, Image/2, Text/3, ProgressBar/4, HPBar/5, Frame/8, InputText/9, VFX/10).

**Returns**

- `result` · `userdata|nil` The ready runtime widget, nil on failure
- `result` · `number|nil` The widget Instance UUID, nil on failure

## GetUIObjectByUUID

**Runtime** · Client

**Mode** · METHOD

Get a widget's runtime UI object by its Instance UUID (the same UUID used in visual-programming event listen params and returned by GetWidgetUUIDByName). No player argument is needed on the client. Returns the real runtime widget, or nil if not found.

**Parameters**

- `InstanceUUID` · `number` The widget Instance UUID

**Returns**

- `result` · `any` The runtime widget, nil if not found

## IsValid

**Runtime** · Server, Client

**Mode** · METHOD

Check whether a canvas object returned by WoWUIMgr is still valid. On the client this also verifies the real UI object is still alive (not garbage-collected by the engine). Returns false for nil or unregistered widgets.

**Parameters**

- `Widget` · `any` The canvas object received from the load callback (a UserWidget object on the server, the real canvas widget on the client)

**Returns**

- `result` · `boolean` true if the widget is still valid

## LoadUMGResAsync

**Runtime** · Server

**Mode** · METHOD

Asynchronously load a UI resource and create a canvas for the specified player. Accepts either a UI-resource preset (resource center, downloads on first use) or a canvas preset (map data, no download, faster — recommended). In client scripts use WoWUIMgr:ClientLoadUMGResAsync instead (no player argument, local loading with no DS round-trip). The callback receives a UserWidget object once the canvas is created, or nil on failure.

**Parameters**

- `PlayerCharacter` · `userdata` The player character the UI binds to (required)
- `AssetRef` · `table` UI resource reference obtained via AssetRef[RefKey]: a UI-resource preset (downloads on first use) or a canvas preset (map data, no download, faster — recommended)
- `Func` · `function` Load-complete callback function(Widget): a UserWidget object on success, nil on failure

**Returns**

- `result` · `number|nil` Request id for future use (e.g. cancel), nil when the request is invalid

## RemoveUMGRes

**Runtime** · Server, Client

**Mode** · METHOD

Destroy a canvas created by WoWUIMgr:LoadUMGResAsync (server) or WoWUIMgr:ClientLoadUMGResAsync (client). Creating and destroying UI on the client side via WoWUIMgr is encouraged (local and immediate, no replication cost).

**Parameters**

- `Widget` · `any` The canvas object received from the load callback (a UserWidget object on the server, the real canvas widget on the client)

## Example

[Lua example `WoWUIMgrExample`](../Examples/31-WoWUIMgr.lua)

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

---@class WoWUIMgrExample
local Example = {}

-- Call after the canvas has been loaded/shown by the surrounding UI flow.
-- WoWUIMgr is a global variable available directly in client scripts.
-- Use it directly; no require, construction or manager lookup is needed.
---@param owner WoWObject Client event owner; initialize once.
---@param queryButtonUUID number Editor button used to inspect the target.
---@param targetUUID number Editor target widget UUID.
function Example.Run(owner, queryButtonUUID, targetUUID)
    assert(WoWClient, "Run on the client")
    owner:AddVPEvent(RcEventIdDefine.CustomUIClicked, function(playerState)
        local widget = WoWUIMgr:GetUIObjectByUUID(targetUUID)
        if not widget then
            print("Target not loaded; check canvas visibility and UUID")
            return
        end
        -- The manager returns any. Its result alone does not prove a button type.
        print("Runtime UUID:", widget:GetInstanceUUID())
        print("Visible / enabled:", widget:GetVisible(), widget:GetIsEnabled())
    end, nil, queryButtonUUID)
end

return Example
```
