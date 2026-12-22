# WoWProjectileMovementComponentBase

Projectile Movement Component wrapper - simulates projectile physics with gravity, bouncing, and homing support.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWProjectileMovementComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWMovementComponentBase`](WoWMovementComponentBase.md)

## Fields

### `BounceVelocityStopSimulatingThreshold` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

If bounce velocity is below this threshold, stop simulating.

### `Bounciness` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Coefficient of restitution (0~1). Percentage of velocity maintained after bounce in the direction of the surface normal.

### `Friction` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Friction coefficient (0~1). Applied to tangential velocity on bounce.

### `HomingAccelerationMagnitude` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

The magnitude of the acceleration towards the homing target.

### `HomingTargetComponent` · `WoWSceneComponentBase`

**Runtime** · Server, Client

**Mode** · READ_WRITE

The component that the projectile homes towards. Only effective when bIsHomingProjectile is true. Assign nil to clear.

### `InitialSpeed` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Initial speed of the projectile. Setting this to 0 will use Velocity directly.

### `MaxSimulationIterations` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Maximum number of simulation iterations per frame.

### `MaxSimulationTimeStep` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Maximum simulation time step per iteration (seconds).

### `MaxSpeed` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Maximum speed of the projectile. 0 means no limit.

### `ProjectileGravityScale` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Gravity scale for the projectile. 0 means no gravity, 1 means normal world gravity.

### `bForceSubStepping` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether to force sub-stepping for more accurate simulation.

### `bInitialVelocityInLocalSpace` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether InitialSpeed is applied in local space or world space.

### `bIsHomingProjectile` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether the projectile is homing towards a target.

### `bRotationFollowsVelocity` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether the rotation of the component should follow the velocity direction.

### `bShouldBounce` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether the projectile should bounce instead of stopping on impact.

## SetVelocityInLocalSpace

**Runtime** · Server, Client

**Mode** · METHOD

Set velocity in local space of the updated component.

**Parameters**

- `NewVelocity` · `Vector` The new velocity vector in local space.

## StopSimulating

**Runtime** · Server, Client

**Mode** · METHOD

Stop the movement simulation with a given hit result.

**Parameters**

- `HitResult` · `HitResult` The hit result that caused the stop.
