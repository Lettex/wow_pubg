# WoWBounceMovementComponentBase

Bounce Movement Component wrapper - extends ProjectileMovementComponent with momentum-based two-body collision, floor sliding and wall bouncing.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWBounceMovementComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWProjectileMovementComponentBase`](WoWProjectileMovementComponentBase.md)

## Fields

### `BaseFloor` · `WoWSceneComponentBase`

**Runtime** · Server, Client

**Mode** · READ_ONLY

BaseFloor of Movement

### `Bounciness` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Bounce restitution coefficient. 0 means no bounce, 1 means perfect bounce. Range 0~1.

**Setter implementation**

```lua
function(Userdata, Value)
    if not Userdata or not slua.isValid(Userdata) then
        return false
    end
    local v = math.max(0, math.min(1, Value))
    if IsClient then
        Userdata.Bounciness = v
    else
        InvokeDual(Userdata, "SetBouncinessDS", nil, v)
    end
end
```

### `Friction` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Friction coefficient for ground sliding deceleration. Range 0~1.

**Setter implementation**

```lua
function(Userdata, Value)
    if not Userdata or not slua.isValid(Userdata) then
        return false
    end
    local v = math.max(0, math.min(1, Value))
    if IsClient then
        Userdata.Friction = v
    else
        InvokeDual(Userdata, "SetFrictionDS", nil, v)
    end
end
```

### `Mass` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Object mass for two-body momentum conservation calculation. Minimum 0.01.

**Setter implementation**

```lua
function(Userdata, Value)
    if not Userdata or not slua.isValid(Userdata) then
        return false
    end
    local v = math.max(0.01, Value)
    if IsClient then
        Userdata.Mass = v
    else
        InvokeDual(Userdata, "SetMassDS", nil, v)
    end
end
```

### `OnBaseFloorChanged` · `delegate`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Delegate OnBaseFloorChanged

### `OnProjectileBounce` · `delegate`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Delegate OnProjectileBounce

### `OnProjectileStop` · `delegate`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Delegate OnProjectileStop

### `ProjectileGravityScale` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Gravity scale for projectile movement. 0 means no gravity, 1 means normal gravity.

**Setter implementation**

```lua
function(Userdata, Value)
    if not Userdata or not slua.isValid(Userdata) then
        return false
    end
    if IsClient then
        Userdata.ProjectileGravityScale = Value
    else
        InvokeDual(Userdata, "SetProjectileGravityScaleDS", nil, Value)
    end
end
```

### `SlideableFloorAngle` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Maximum floor angle (degrees) for sliding. Surfaces with normal angle less than this are treated as floor (slide), otherwise as wall (bounce). Default 44.76.

**Setter implementation**

```lua
function(Userdata, Value)
    if not Userdata or not slua.isValid(Userdata) then
        return false
    end
    local v = math.max(0, math.min(90, Value))
    InvokeDual(Userdata, "SetSlideableFloorAngleDS", "SetSlideableFloorAngle", v)
end
```

## AddForce

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Add a force to the movement, applied over the next tick

**Parameters**

- `InForce` · `Vector` The force vector in local space.

## SetSlideableFloorAngle

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the maximum floor angle for sliding. Automatically updates the internal Z threshold.

**Parameters**

- `InAngle` · `number` The floor angle in degrees (0~90).

## SetUpdatedComponent

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the scene component that this movement component should move. Also sets up tick dependencies.

**Parameters**

- `NewUpdatedComponent` · `SceneComponent` The scene component to be moved by this movement component.

## SetVelocityInLocalSpace

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the velocity of the movement component in local space. The velocity will be transformed to world space based on the UpdatedComponent's transform.

**Parameters**

- `InVelocity` · `Vector` The velocity vector in local space.
