# WoWCharacterMovementComponentBase

WoW character movement component - movement state information

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCharacterMovementComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWPawnMovementComponentBase`](WoWPawnMovementComponentBase.md)

## Fields

### `AirControl` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Air control (0~1). Default 0.05

### `BrakingDecelerationFalling` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Deceleration when falling and not applying acceleration

### `BrakingDecelerationFlying` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Deceleration when flying and not applying acceleration

### `BrakingDecelerationSwimming` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Deceleration when swimming and not applying acceleration

### `BrakingDecelerationWalking` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Deceleration when walking and not applying acceleration

### `BrakingFriction` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Friction coefficient applied when braking. Default 2

### `FallingLateralFriction` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Lateral friction applied when falling. Default 0

### `GravityScale` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Gravity scale multiplier. 1.0=normal, 0=no gravity

### `GroundFriction` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Ground friction applied when not accelerating

### `JumpZVelocity` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Jump Z velocity (cm/s). Default 420

### `MaxAcceleration` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Max Acceleration (rate of change of velocity). Default 2048

### `MaxCustomMovementSpeed` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Maximum speed for custom movement mode (cm/s)

### `MaxFlySpeed` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Maximum flying speed (cm/s)

### `MaxSwimSpeed` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Maximum swimming speed (cm/s)

### `MaxWalkSpeed` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Maximum walking speed (cm/s). Default 600

### `MaxWalkSpeedCrouched` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Maximum walking speed when crouched (cm/s). Default 300

### `RotationRate` · `FRotator`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Maximum rotation rate per second for character orientation

### `bOrientRotationToMovement` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

If true, rotate the character toward the direction of acceleration

### `bUseControllerDesiredRotation` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

If true, smoothly rotate the character toward the controller desired rotation

## AddForce

**Runtime** · Server, Client

**Mode** · METHOD

Add a force to the character on the next movement tick. Call it every tick for a sustained force. On clients this only affects local presentation and networked player movement may be corrected by the authoritative server.

**Parameters**

- `Force` · `FVector` Force to apply

## AddImpulse

**Runtime** · Server, Client

**Mode** · METHOD

Add an impulse to the character, applied instantly

**Parameters**

- `Impulse` · `FVector` Impulse to apply
- `bVelocityChange` · `boolean` If true, treat the impulse as a direct change in velocity

## GetCurrentAcceleration

**Runtime** · Server, Client

**Mode** · METHOD

Get current acceleration vector

## GetMaxAcceleration

**Runtime** · Server, Client

**Mode** · METHOD

Get the maximum acceleration for the current movement mode

## GetMovementMode

**Runtime** · Client

**Mode** · METHOD

**Has override**

Not publicly available. Read the movement mode. 1=Walking, 3=Falling.

**Returns**

- `result` · `number` Movement mode enum.

## SetMovementMode

**Runtime** · Server, Client

**Mode** · METHOD

Set the movement mode of the character

**Parameters**

- `NewMovementMode` · `number` 0=None, 1=Walking, 2=NavWalking, 3=Falling, 4=Swimming, 5=Flying, 6=Custom

## Example

[Lua example `WoWCharacterMovementComponentBaseExample`](../Examples/2-WoWCharacterMovementComponentBase.lua)

```lua
-- Host setup: in the Advanced Editor PC interface, select the target Actor
-- and bind its corresponding Actor script. Call this helper from that bound
-- script at the lifecycle point described below, passing the required objects.
-- This file exports helper functions; it is not an Actor lifecycle class to bind.

---@class WoWCharacterMovementComponentBaseExample
local Example = {}

-- Use from the server input manager when the game changes movement permission.
-- The source resolves the player's current pawn instead of retaining a stale pawn.
---@param playerState WoWPlayerStateBase
---@param enabled boolean false disables movement; true restores the source walk speeds.
function Example.Run(playerState, enabled)
    assert(not WoWClient, "Run on the server")
    local key = playerState:GetPlayerKey()
    local pawns = Game:GetAllPlayerPawns()
    -- This is a LuaArray: Num/Get use zero-based indices, unlike ipairs.
    for i = 0, pawns:Num() - 1 do
        local pawn = pawns:Get(i)
        local state = pawn:GetPlayerState()
        if state and state:GetPlayerKey() == key then
            local movement = pawn:GetCharacterMovement()
            if not movement then return end
            -- Current Wrapper exposes one NewMovementMode argument.
            -- Native movement modes: 0 = None, 1 = Walking. None stops movement.
            -- This restores ground walking, not a previous swim/fly/custom mode.
            -- MaxWalkSpeed is a speed limit in cm/s, not an immediate velocity.
            movement:SetMovementMode(enabled and 1 or 0)
            if enabled then
                movement.MaxWalkSpeed = 600
                movement.MaxWalkSpeedCrouched = 300
            end
            return
        end
    end
end

return Example
```
