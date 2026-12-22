# WoWPlayerControllerBase

Player Controller wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWPlayerControllerBase)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWControllerBase`](WoWControllerBase.md)

## Fields

### `InputPitchScale` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Pitch input speed scaling.

**Setter implementation**

```lua
function(Userdata, Value)
    if not Userdata or not slua.isValid(Userdata) then
        return
    end

    if Userdata.SetInputPitchScaleOverride ~= nil then
        Userdata:SetInputPitchScaleOverride(Value)
    else
        Userdata.InputPitchScale = Value
    end
end
```

### `InputRollScale` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Roll input speed scaling.

**Setter implementation**

```lua
function(Userdata, Value)
    if not Userdata or not slua.isValid(Userdata) then
        return
    end

    if Userdata.SetInputRollScaleOverride ~= nil then
        Userdata:SetInputRollScaleOverride(Value)
    else
        Userdata.InputRollScale = Value
    end
end
```

### `InputYawScale` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Yaw input speed scaling.

**Setter implementation**

```lua
function(Userdata, Value)
    if not Userdata or not slua.isValid(Userdata) then
        return
    end

    if Userdata.SetInputYawScaleOverride ~= nil then
        Userdata:SetInputYawScaleOverride(Value)
    else
        Userdata.InputYawScale = Value
    end
end
```

### `TargetViewRotation` · `FRotator`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Read-only field Target View Rotation.

### `bPlayerIsWaiting` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Read-only field b Player Is Waiting.

## AddPitchInput

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Add Pitch Input.

**Parameters**

- `Val` · `number` Parameter Val.

## AddYawInput

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Add Yaw Input.

**Parameters**

- `Val` · `number` Parameter Val.

## DeprojectMousePositionToWorld

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Deproject Mouse Position To World.

## DeprojectScreenPositionToWorld

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Deproject Screen Position To World.

**Parameters**

- `ScreenX` · `number` Parameter Screen X.

## GetHitResultUnderFingerByChannel

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Hit Result Under Finger By Channel.

**Parameters**

- `FingerIndex` · `number` Parameter Finger Index.

## GetInputMotionState

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Input Motion State.

## GetInputTouchState

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Input Touch State.

**Parameters**

- `FingerIndex` · `number` Parameter Finger Index.

## GetUIByInstanceUUID

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get UI By InstanceUUID.

**Parameters**

- `Val` · `number` InstanceUUID

## GetViewTarget

**Runtime** · Server, Client

**Mode** · METHOD

Get the current view target of the player controller (Actor being viewed through PlayerCameraManager). Returns nil if no PlayerCameraManager exists.

**Parameters**

- `unnamed` · `Actor|nil` The current view target actor, or nil.

## IsInputKeyDown

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Is Input Key Down.

**Parameters**

- `Key` · `string` Parameter Key.

## IsMoveInputIgnored

**Runtime** · Client

**Mode** · METHOD

Return whether movement input is currently ignored by this player controller.

**Returns**

- `Result` · `boolean` True when controller movement input is ignored.

## ProjectWorldLocationToScreen

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Project World Location To Screen.

**Parameters**

- `WorldLocation` · `FVector` Parameter World Location.

## SetIgnoreMoveInput

**Runtime** · Client

**Mode** · METHOD

Increment the move-input ignore counter when true and decrement it when false; calls must be paired.

**Parameters**

- `bNewMoveInput` · `boolean` True to ignore movement input; false to undo one matching call.

## WasInputKeyJustPressed

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Was Input Key Just Pressed.

**Parameters**

- `Key` · `string` Parameter Key.

## WasInputKeyJustReleased

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Was Input Key Just Released.

**Parameters**

- `Key` · `string` Parameter Key.
