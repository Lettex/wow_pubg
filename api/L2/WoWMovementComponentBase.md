# WoWMovementComponentBase

Movement Component wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWMovementComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWActorComponentBase`](WoWActorComponentBase.md)

## Fields

### `Velocity` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Read/write field Velocity.

**Setter implementation**

```lua
function(Userdata, Vector)
    if not Userdata or not slua.isValid(Userdata) then
        return false
    end

    Userdata.Velocity = WrapperRuleUtility.VectorClamp(Vector, -5000, 5000)
end
```

## GetGravityZ

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Gravity Z.

## GetMaxSpeed

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Max Speed.

## SetUpdatedComponent

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the component to move/update.

**Parameters**

- `NewUpdatedComponent` · `USceneComponent` The new component to move/update.

## StopMovementImmediately

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Stop Movement Immediately.
