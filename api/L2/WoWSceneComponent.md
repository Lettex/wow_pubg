# WoWSceneComponent

Env-facing WoWSceneComponent wrapper for player inheritance and core helper methods.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWSceneComponent)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWSceneComponentBase`](WoWSceneComponentBase.md)

**Environment class** · `EnvLua.Core.WoWSceneComponent`

## AddLocalOffset

**Runtime** · Server, Client

**Mode** · METHOD

Add component local offset through the env helper alias.

**Parameters**

- `DeltaLocation` · `FVector` Local offset delta.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## AddLocalRotation

**Runtime** · Server, Client

**Mode** · METHOD

Add component local rotation through the env helper alias.

**Parameters**

- `DeltaRotation` · `FRotator` Local rotation delta.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## AddLocalTransform

**Runtime** · Server, Client

**Mode** · METHOD

Add component local transform through the env helper alias.

**Parameters**

- `DeltaTransform` · `FTransform` Local transform delta.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## AddRelativeLocation

**Runtime** · Server, Client

**Mode** · METHOD

Add component relative location through the env helper alias.

**Parameters**

- `DeltaLocation` · `FVector` Relative location delta.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## AddRelativeRotation

**Runtime** · Server, Client

**Mode** · METHOD

Add component relative rotation through the env helper alias.

**Parameters**

- `DeltaRotation` · `FRotator` Relative rotation delta.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## AddWorldOffset

**Runtime** · Server, Client

**Mode** · METHOD

Add component world offset through the env helper alias.

**Parameters**

- `DeltaLocation` · `FVector` Offset in world space.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## AddWorldRotation

**Runtime** · Server, Client

**Mode** · METHOD

Add component world rotation through the env helper alias.

**Parameters**

- `DeltaRotation` · `FRotator` Rotation delta in world space.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## AddWorldTransform

**Runtime** · Server, Client

**Mode** · METHOD

Add component world transform through the env helper alias.

**Parameters**

- `DeltaTransform` · `FTransform` Transform delta in world space.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## AttachToComponent

**Runtime** · Server, Client

**Mode** · METHOD

Attach to another component through the env helper alias.

**Parameters**

- `Parent` · `WoWSceneComponent` Target parent component.
- `SocketName` · `string|nil` Optional socket name.
- `LocationRule` · `EAttachmentRule|nil` Location attachment rule.
- `RotationRule` · `EAttachmentRule|nil` Rotation attachment rule.
- `ScaleRule` · `EAttachmentRule|nil` Scale attachment rule.
- `bWeldSimulatedBodies` · `boolean|nil` Whether to weld simulated bodies.

## DetachFromComponent

**Runtime** · Server, Client

**Mode** · METHOD

Detach from parent component through the env helper alias.

**Parameters**

- `LocationRule` · `EDetachmentRule|nil` Location detachment rule.
- `RotationRule` · `EDetachmentRule|nil` Rotation detachment rule.
- `ScaleRule` · `EDetachmentRule|nil` Scale detachment rule.
- `bCallModify` · `boolean|nil` Whether to call modify.

## GetComponentLocation

**Runtime** · Server, Client

**Mode** · METHOD

Get component world location through the env helper alias.

## GetComponentRotation

**Runtime** · Server, Client

**Mode** · METHOD

Get component world rotation through the env helper alias.

## GetComponentScale

**Runtime** · Server, Client

**Mode** · METHOD

Get component world scale through the env helper alias.

## GetComponentTransform

**Runtime** · Server, Client

**Mode** · METHOD

Get component world transform through the env helper alias.

## SetRelativeLocation

**Runtime** · Server, Client

**Mode** · METHOD

Set component relative location through the env helper alias.

**Parameters**

- `NewLocation` · `FVector` Target relative location.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## SetRelativeRotation

**Runtime** · Server, Client

**Mode** · METHOD

Set component relative rotation through the env helper alias.

**Parameters**

- `NewRotation` · `FRotator` Target relative rotation.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## SetRelativeTransform

**Runtime** · Server, Client

**Mode** · METHOD

Set component relative transform through the env helper alias.

**Parameters**

- `NewTransform` · `FTransform` Target relative transform.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## SetWorldLocation

**Runtime** · Server, Client

**Mode** · METHOD

Set component world location through the env helper alias.

**Parameters**

- `NewLocation` · `FVector` Target world location.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## SetWorldRotation

**Runtime** · Server, Client

**Mode** · METHOD

Set component world rotation through the env helper alias.

**Parameters**

- `NewRotation` · `FRotator` Target world rotation.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.

## SetWorldTransform

**Runtime** · Server, Client

**Mode** · METHOD

Set component world transform through the env helper alias.

**Parameters**

- `NewTransform` · `FTransform` Target world transform.
- `bSweep` · `boolean|nil` Whether to sweep during movement.
- `SweepHitResult` · `HitResult|nil` Optional sweep hit result.
- `bTeleport` · `boolean|nil` Whether to teleport.
