# WoWSTExtraBaseCharacterBase

WoWSTExtraBaseCharacterBase

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWSTExtraBaseCharacterBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWSTExtraCharacterBase`](WoWSTExtraCharacterBase.md)

## Fields

### `SpeedRate` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Character speed multiplier with custom getter/setter

**Getter implementation**

```lua
function(Userdata)
    if not Userdata or not slua.isValid(Userdata) then
        return nil
    end

    return Userdata.SpeedRate
end
```

**Setter implementation**

```lua
function(Userdata, SpeedRate)
    if not Userdata or not slua.isValid(Userdata) then
        return false
    end

    local NumericSpeedRate = tonumber(SpeedRate)
    if NumericSpeedRate == nil then
        return false
    end

    local PlayerKey = Userdata.PlayerKey
    if PlayerKey == nil and Userdata.GetPlayerKey then
        local ok, RetPlayerKey = pcall(Userdata.GetPlayerKey, Userdata)
        if ok then
            PlayerKey = RetPlayerKey
        end
    end
    if PlayerKey == nil then
        return false
    end

    local ApiManager = GetCreativeLuaSignalManager()
    if not ApiManager then
        return false
    end

    local PlayerAPI = ApiManager:GetAPIObject("PlayerAPI")
    if not PlayerAPI or not slua.isValid(PlayerAPI) then
        return false
    end

    local PlayerUUID = PlayerAPI:GetPlayerUUIDByPlayerKey(PlayerKey)
    if PlayerUUID == nil then
        return false
    end

    return PlayerAPI:SetPlayerSpeedMul(PlayerUUID, NumericSpeedRate)
end
```

## GetCharacterMovement

**Runtime** · Client

**Mode** · METHOD

**Has override**

Character movement component. Use GetMovementMode to tell walk from fall.

**Returns**

- `result` · `WoWCharacterMovementComponent` Movement component, or nil.

## GetPlayerState

**Runtime** · Server, Client

**Mode** · METHOD

Get owning player state (returns WoWPlayerState)

## IsArmLengthAdaptiveEnable

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Check whether the spring arm length adaptive feature is currently enabled

## SetCharacterCameraConfig

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set character camera config

**Parameters**

- `TargetOffset` · `FVector` Offset between the spring arm component and the character. Sets PetCameraParams.TargetOffset. Pass nil to keep current value.
- `SpringArmLength` · `float` Length of the spring arm component. Sets PetCameraParams.SpringArmLength. Pass nil to keep current value.

## SetCharacterMeshVisibility

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set character mesh visibility by bool

**Parameters**

- `bVisible` · `bool` Parameter bVisible.

## SetCharacterScale

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set character scale by float

**Parameters**

- `NewScale` · `float` Parameter New Scale.

## SetEnableArmLengthAdaptive

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set whether to enable spring arm length adaptive feature

**Parameters**

- `bEnable` · `bool` Whether to enable arm length adaptive.
