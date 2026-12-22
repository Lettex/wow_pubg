# WoWActor

Base class for player-defined Actor Editor types; this is not a native UE actor base class.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWActor)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWObject`](WoWObject.md), [`WoWCustomActorBase`](WoWCustomActorBase.md)

**Environment class** · `EnvLua.Core.WoWActor`

## AddActorLocalOffset

**Runtime** · Server, Client

**Mode** · METHOD

Add actor local offset through the env helper alias.

**Parameters**

- `DeltaLocation` · `FVector` Offset in local space.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## AddActorLocalRotation

**Runtime** · Server, Client

**Mode** · METHOD

Add actor local rotation through the env helper alias.

**Parameters**

- `DeltaRotation` · `FRotator` Rotation delta in local space.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## AddActorLocalTransform

**Runtime** · Server, Client

**Mode** · METHOD

Accumulate actor-local translation and rotation through the env helper alias. Scale replaces the current relative scale instead of multiplying it.

**Parameters**

- `NewTransform` · `FTransform` Actor-local translation/rotation delta plus target relative scale. Prefer FTransform(FRotator(Pitch,Yaw,Roll), FVector(X,Y,Z), FVector(ScaleX,ScaleY,ScaleZ)); the constructor converts FRotator to FQuat. For a direct table, Rotation must be a unit FQuat {X,Y,Z,W}. Scale3D becomes the resulting relative scale and is not multiplied by the current scale.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## AddActorWorldOffset

**Runtime** · Server, Client

**Mode** · METHOD

Add actor world offset through the env helper alias.

**Parameters**

- `DeltaLocation` · `FVector` Offset in world space.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## AddActorWorldRotation

**Runtime** · Server, Client

**Mode** · METHOD

Add actor world rotation through the env helper alias.

**Parameters**

- `DeltaRotation` · `FRotator` Rotation delta in world space.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## AddActorWorldTransform

**Runtime** · Server, Client

**Mode** · METHOD

Accumulate actor world translation and rotation through the env helper alias. The current native implementation ignores the input scale and writes unit world scale (1,1,1).

**Parameters**

- `DeltaTransform` · `FTransform` World-space translation/rotation delta. Prefer FTransform(FRotator(Pitch,Yaw,Roll), FVector(X,Y,Z), FVector(1,1,1)); the constructor converts FRotator to FQuat. For a direct table, Rotation must be a unit FQuat {X,Y,Z,W}. Scale3D is currently ignored by this API.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## GetActorLocation

**Runtime** · Server, Client

**Mode** · METHOD

Get actor world location through the env helper alias.

## GetActorRotation

**Runtime** · Server, Client

**Mode** · METHOD

Get actor rotation through the env helper alias.

## OnPostConstruct

**Runtime** · Server, Client

**Mode** · METHOD

**Implementable method**

Callback after Actor construction is complete.

## OnReceiveBeginPlay

**Runtime** · Server, Client

**Mode** · METHOD

**Implementable method**

Callback for Actor BeginPlay.

## OnReceiveEndPlay

**Runtime** · Server, Client

**Mode** · METHOD

**Implementable method**

Callback for Actor EndPlay.

**Parameters**

- `EndPlayReason` · `EndPlayReason` End play reason.

## OnTakeDamage

**Runtime** · Server

**Mode** · METHOD

**Implementable method**

Server-only callback invoked when this damageable actor takes damage; it must never be called on clients. Override it on the server to modify or observe the incoming damage, and return the final damage value to apply.

**Parameters**

- `Damage` · `number` The incoming damage amount before mitigation.
- `DamageEvent` · `FDamageEvent` The damage event payload describing the damage context.
- `EventInstigator` · `WoWController` The controller responsible for causing the damage (may be nil).
- `DamageCauser` · `WoWActorBase` The actor that directly caused the damage (may be nil).
- `HitResult` · `HitResult|nil` The hit result associated with the damage (may be nil for non-point damage).
- `DamageInfo` · `WoWDamageInfo` Mutable damage context. Modify its fields to alter the applied damage.

**Returns**

- `result` · `number` The final damage value to apply after handling.

## SetActorLocation

**Runtime** · Server, Client

**Mode** · METHOD

Set actor world location through the env helper alias.

**Parameters**

- `NewLocation` · `FVector` Target world location.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## SetActorLocationAndRotation

**Runtime** · Server, Client

**Mode** · METHOD

Set actor location and rotation through the env helper alias.

**Parameters**

- `NewLocation` · `FVector` Target world location.
- `NewRotation` · `FRotator` Target rotation.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## SetActorRelativeLocation

**Runtime** · Server, Client

**Mode** · METHOD

Set actor relative location through the env helper alias.

**Parameters**

- `NewRelativeLocation` · `FVector` Target relative location.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## SetActorRelativeRotation

**Runtime** · Server, Client

**Mode** · METHOD

Set actor relative rotation through the env helper alias.

**Parameters**

- `NewRelativeRotation` · `FRotator` Target relative rotation.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## SetActorRelativeTransform

**Runtime** · Server, Client

**Mode** · METHOD

Set actor relative transform through the env helper alias.

**Parameters**

- `NewRelativeTransform` · `FTransform` Target parent-relative transform. Lua table shape: {Translation={X,Y,Z}, Rotation={X,Y,Z,W}, Scale3D={X,Y,Z}}. Rotation must be a unit FQuat; do not pass an FRotator-style {Pitch,Yaw,Roll} table.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## SetActorRotation

**Runtime** · Server, Client

**Mode** · METHOD

Set actor rotation through the env helper alias.

**Parameters**

- `NewRotation` · `FRotator` Target rotation.
- `bTeleportPhysics` · `boolean|nil` Whether to teleport physics state.

## SetActorTransform

**Runtime** · Server, Client

**Mode** · METHOD

Set actor transform through the env helper alias.

**Parameters**

- `NewTransform` · `FTransform` Target transform. Lua table shape: {Translation={X,Y,Z}, Rotation={X,Y,Z,W}, Scale3D={X,Y,Z}}. Rotation must be a unit FQuat; do not pass an FRotator-style {Pitch,Yaw,Roll} table.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.
