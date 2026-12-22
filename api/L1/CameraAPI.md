# CameraAPI

CameraAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/CameraAPI)

**Runtime** · Server, Client

## AddCameraDistance

**Runtime** · Server, Client

**Mode** · METHOD

Dual-end callable (DS/Client). On DS, pass PlayerUUID to locate the target player; the change is broadcast to the target client via property replication. On Client, pass nil for PlayerUUID; the change is applied only locally.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` DS: required; Client: nil (auto uses local owning player).
- `DeltaDistanceM` · `number` The delta distance in meters (can be negative).
- `BlendTimeSec` · `number` Transition-speed reference time in seconds. For the same value change, larger positive values produce slower transitions and smaller positive values produce faster transitions; the actual duration is not guaranteed to equal this value. A non-positive or nil value uses the current/default interpolation behavior.

**Returns**

- `result` · `boolean` DS side: whether the request was accepted; Client side: whether the local apply succeeded.

## AddCameraFOV

**Runtime** · Server, Client

**Mode** · METHOD

Dual-end callable (DS/Client). On DS, pass PlayerUUID to locate the target player; the change is broadcast to the target client via property replication. On Client, pass nil for PlayerUUID; the change is applied only locally.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` DS: required; Client: nil (auto uses local owning player).
- `DeltaDeg` · `number` The FOV delta in degrees (can be negative).
- `BlendTimeSec` · `number` Transition-speed reference time in seconds. For the same value change, larger positive values produce slower transitions and smaller positive values produce faster transitions; the actual duration is not guaranteed to equal this value. A non-positive or nil value uses the current/default interpolation behavior.

**Returns**

- `result` · `boolean` DS side: whether the request was accepted; Client side: whether the local apply succeeded.

## AddCameraOffset

**Runtime** · Server, Client

**Mode** · METHOD

Dual-end callable (DS/Client). On DS, pass PlayerUUID to locate the target player; the change is broadcast to the target client via property replication. On Client, pass nil for PlayerUUID; the change is applied only locally.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` DS: required; Client: nil (auto uses local owning player).
- `DeltaOffsetM` · `Vector` The offset delta vector in meters.
- `BlendTimeSec` · `number` Transition-speed reference time in seconds. For the same value change, larger positive values produce slower transitions and smaller positive values produce faster transitions; the actual duration is not guaranteed to equal this value. A non-positive or nil value uses the current/default interpolation behavior.

**Returns**

- `result` · `boolean` DS side: whether the request was accepted; Client side: whether the local apply succeeded.

## GetCameraDistance

**Runtime** · Client

**Mode** · METHOD

Get the current camera distance in meters. Client-only.

**Returns**

- `result` · `number` Current camera distance in meters. Returns 0 on failure.

## GetCameraFOV

**Runtime** · Client

**Mode** · METHOD

Get the current camera field of view in degrees. Client-only.

**Returns**

- `result` · `number` Current FOV in degrees. Returns 0 on failure.

## GetCameraLocation

**Runtime** · Client

**Mode** · METHOD

Get the camera world location in centimeters. Client-only.

**Returns**

- `result` · `Vector` Camera world location in centimeters.

## GetCameraMode

**Runtime** · Client

**Mode** · METHOD

Get the current camera mode. Client-only.

**Returns**

- `result` · `Enum_CameraMode` Current camera mode. Returns CM_ThirdPerson on failure.

## GetCameraOffset

**Runtime** · Client

**Mode** · METHOD

Get the current camera offset in meters. Client-only.

**Returns**

- `result` · `Vector` Current camera offset in meters.

## GetCameraRotation

**Runtime** · Client

**Mode** · METHOD

Get the camera world rotation. Client-only.

**Returns**

- `result` · `FRotator` Camera world rotation.

## IsCameraInputLocked

**Runtime** · Server, Client

**Mode** · METHOD

Dual-end callable (DS/Client). On DS, pass PlayerUUID to query the target player. On Client, pass nil for PlayerUUID; the call returns the local owning player's lock state only.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` DS: required; Client: nil (auto uses local owning player).

**Returns**

- `result` · `boolean` Whether camera input is locked.

## LockCameraInput

**Runtime** · Server, Client

**Mode** · METHOD

Dual-end callable (DS/Client). On DS, pass PlayerUUID to locate the target player; the change is broadcast to the owning client via property replication. On Client, pass nil for PlayerUUID; the change is applied only locally.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` DS: required; Client: nil (auto uses local owning player).
- `bLocked` · `boolean` Whether to lock camera input.

**Returns**

- `result` · `boolean` DS side: whether the request was accepted; Client side: whether the local apply succeeded.

## ResetCameraDistance

**Runtime** · Server, Client

**Mode** · METHOD

Dual-end callable (DS/Client). On DS, pass PlayerUUID to locate the target player; the change is broadcast to the target client via property replication. On Client, pass nil for PlayerUUID; the change is applied only locally.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` DS: required; Client: nil (auto uses local owning player).
- `BlendTimeSec` · `number` Transition-speed reference time in seconds. For the same value change, larger positive values produce slower transitions and smaller positive values produce faster transitions; the actual duration is not guaranteed to equal this value. A non-positive or nil value uses the current/default interpolation behavior.

**Returns**

- `result` · `boolean` DS side: whether the request was accepted; Client side: whether the local apply succeeded.

## ResetCameraFOV

**Runtime** · Server, Client

**Mode** · METHOD

Dual-end callable (DS/Client). On DS, pass PlayerUUID to locate the target player; the change is broadcast to the target client via property replication. On Client, pass nil for PlayerUUID; the change is applied only locally.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` DS: required; Client: nil (auto uses local owning player).
- `BlendTimeSec` · `number` Transition-speed reference time in seconds. For the same value change, larger positive values produce slower transitions and smaller positive values produce faster transitions; the actual duration is not guaranteed to equal this value. A non-positive or nil value uses the current/default interpolation behavior.

**Returns**

- `result` · `boolean` DS side: whether the request was accepted; Client side: whether the local apply succeeded.

## ResetCameraOffset

**Runtime** · Server, Client

**Mode** · METHOD

Dual-end callable (DS/Client). On DS, pass PlayerUUID to locate the target player; the change is broadcast to the target client via property replication. On Client, pass nil for PlayerUUID; the change is applied only locally.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` DS: required; Client: nil (auto uses local owning player).
- `BlendTimeSec` · `number` Transition-speed reference time in seconds. For the same value change, larger positive values produce slower transitions and smaller positive values produce faster transitions; the actual duration is not guaranteed to equal this value. A non-positive or nil value uses the current/default interpolation behavior.

**Returns**

- `result` · `boolean` DS side: whether the request was accepted; Client side: whether the local apply succeeded.

## ResetViewTarget

**Runtime** · Server, Client

**Mode** · METHOD

Dual-end callable (DS/Client). On DS, pass PlayerUUID to locate the target player; the change is delivered to the owning client via ClientRPC. On Client, pass nil for PlayerUUID; the change is applied only locally.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` DS: required; Client: nil (auto uses local owning player).
- `BlendTimeSec` · `number` The blend time in seconds.

**Returns**

- `result` · `boolean` DS side: whether the request was accepted; Client side: whether the local apply succeeded.

## SetCameraCollisionEnabled

**Runtime** · Client

**Mode** · METHOD

Enable or disable camera wall-collision (anti-clipping). Client-only.

**Parameters**

- `bEnable` · `boolean` Whether camera collision detection is enabled.

## SetCameraDistance

**Runtime** · Server, Client

**Mode** · METHOD

Dual-end callable (DS/Client). On DS, pass PlayerUUID to locate the target player; the change is broadcast to the target client via property replication. On Client, pass nil for PlayerUUID; the change is applied only locally.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` DS: required; Client: nil (auto uses local owning player).
- `DistanceM` · `number` The camera distance in meters.
- `BlendTimeSec` · `number` Transition-speed reference time in seconds. For the same value change, larger positive values produce slower transitions and smaller positive values produce faster transitions; the actual duration is not guaranteed to equal this value. A non-positive or nil value uses the current/default interpolation behavior.

**Returns**

- `result` · `boolean` DS side: whether the request was accepted; Client side: whether the local apply succeeded.

## SetCameraFOV

**Runtime** · Server, Client

**Mode** · METHOD

Dual-end callable (DS/Client). On DS, pass PlayerUUID to locate the target player; the change is broadcast to the target client via property replication. On Client, pass nil for PlayerUUID; the change is applied only locally.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` DS: required; Client: nil (auto uses local owning player).
- `FOVDeg` · `number` The field of view in degrees.
- `BlendTimeSec` · `number` Transition-speed reference time in seconds. For the same value change, larger positive values produce slower transitions and smaller positive values produce faster transitions; the actual duration is not guaranteed to equal this value. A non-positive or nil value uses the current/default interpolation behavior.

**Returns**

- `result` · `boolean` DS side: whether the request was accepted; Client side: whether the local apply succeeded.

## SetCameraLocationAndRotation

**Runtime** · Client

**Mode** · METHOD

Set free-camera pose. Only effective when mode is CM_Free. Client-only.

**Parameters**

- `Location` · `Vector` Target world location in centimeters.
- `Rotation` · `FRotator` Target world rotation.
- `BlendTimeSec` · `number` Optional blend time in seconds, default 0 (immediate).

## SetCameraMode

**Runtime** · Client

**Mode** · METHOD

Switch camera mode (first person / third person / free). Client-only.

**Parameters**

- `Mode` · `Enum_CameraMode` Valid values: CM_FirstPerson, CM_ThirdPerson, CM_Free.

## SetCameraOffset

**Runtime** · Server, Client

**Mode** · METHOD

Dual-end callable (DS/Client). On DS, pass PlayerUUID to locate the target player; the change is broadcast to the target client via property replication. On Client, pass nil for PlayerUUID; the change is applied only locally.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` DS: required; Client: nil (auto uses local owning player).
- `OffsetM` · `Vector` The offset vector in meters.
- `BlendTimeSec` · `number` Transition-speed reference time in seconds. For the same value change, larger positive values produce slower transitions and smaller positive values produce faster transitions; the actual duration is not guaranteed to equal this value. A non-positive or nil value uses the current/default interpolation behavior.

**Returns**

- `result` · `boolean` DS side: whether the request was accepted; Client side: whether the local apply succeeded.

## SetViewTarget

**Runtime** · Server, Client

**Mode** · METHOD

Dual-end callable (DS/Client). On DS, pass PlayerUUID to locate the target player; the change is delivered to the owning client via ClientRPC. On Client, pass nil for PlayerUUID; the change is applied only locally.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` DS: required; Client: nil (auto uses local owning player).
- `TargetActor` · `WoWActorBase` The actor to observe.
- `BlendTimeSec` · `number` The blend time in seconds.

**Returns**

- `result` · `boolean` DS side: whether the request was accepted; Client side: whether the local apply succeeded.

## Example

[Lua example `CameraAPIExample`](../Examples/37-CameraAPI.lua)

```lua
-- Call Run() from a client script after the local player is ready.
-- CameraAPIExample.Run()
-- To observe an actor that owns a camera: CameraAPIExample.Observe(nil, cameraActor).
---@class CameraAPIExample
local CameraAPIExample = {}

---Set the local player's follow distance and field of view.
function CameraAPIExample.Run()
    assert(WoWClient, "Run this example on the client")

    -- CameraAPI distances use meters; field of view uses degrees.
    -- nil selects the local player. These namespace functions use dot calls.
    assert(CameraAPI.SetCameraDistance(nil, 5, 0.3), "Camera distance request failed")
    assert(CameraAPI.SetCameraFOV(nil, 90, 0.3), "Camera FOV request failed")

    -- Readback is diagnostic; a transition may still be in progress.
    print("Camera distance:", CameraAPI.GetCameraDistance())
    print("Camera FOV:", CameraAPI.GetCameraFOV())
end

---Switch to an actor that owns a camera, blending over 0.3 seconds.
---@param playerState WoWPlayerStateBase|nil Required on the server; nil selects the local player on the client.
---@param targetActor WoWActorBase Live actor that owns the camera to observe.
---@return boolean accepted Whether the request was accepted, not whether blending has finished.
function CameraAPIExample.Observe(playerState, targetActor)
    assert(targetActor, "A camera-owning actor is required")
    if not WoWClient then assert(playerState, "Server calls require a player state") end
    return CameraAPI.SetViewTarget(playerState, targetActor, 0.3)
end

return CameraAPIExample
```
