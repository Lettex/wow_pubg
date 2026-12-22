# WoWSceneComponentBase

Scene Component base wrapper for exported runtime interfaces.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWSceneComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWActorComponentBase`](WoWActorComponentBase.md)

## Fields

### `AttachChildren` · `WoWSceneComponentBase[]`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Read-only field Relative Scale3 D.

### `Mobility` · `integer`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Mobility setting of the component (EComponentMobility).

### `RelativeLocation` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Read-only field Relative Location.

### `RelativeRotation` · `FRotator`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Read-only field Relative Rotation.

### `RelativeScale3D` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Read-only field Relative Scale3 D.

### `bAbsoluteLocation` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Whether the component location is in absolute world space.

### `bAbsoluteRotation` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Whether the component rotation is in absolute world space.

### `bAbsoluteScale` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Whether the component scale is in absolute world space.

### `bHiddenInGame` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Whether the component is hidden in game.

### `bVisible` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Whether the component is visible.

## AddLocalOffset

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Add component local offset through K2_AddLocalOffset.

**Parameters**

- `DeltaLocation` · `FVector` Local offset delta.
- `bSweep` · `boolean|nil` Defaults to false. Sweeps translation; rotation sweep is not supported.
- `SweepHitResult` · `FHitResult|nil` Optional output placeholder; keep this argument slot when passing bTeleport. Also returned by slua.
- `bTeleport` · `boolean|nil` Defaults to false; true preserves physics velocity (TeleportPhysics).

**Returns**

- `SweepHitResult` · `FHitResult` Sweep output returned by slua.

## AddLocalRotation

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Add component local rotation through K2_AddLocalRotation.

**Parameters**

- `DeltaRotation` · `FRotator` Local rotation delta.
- `bSweep` · `boolean|nil` Defaults to false. Sweeps translation; rotation sweep is not supported.
- `SweepHitResult` · `FHitResult|nil` Optional output placeholder; keep this argument slot when passing bTeleport. Also returned by slua.
- `bTeleport` · `boolean|nil` Defaults to false; true preserves physics velocity (TeleportPhysics).

**Returns**

- `SweepHitResult` · `FHitResult` Sweep output returned by slua.

## AddLocalTransform

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Add component local transform through K2_AddLocalTransform.

**Parameters**

- `DeltaTransform` · `FTransform` Local transform delta; UE composes against the current transform with its scale removed.
- `bSweep` · `boolean|nil` Defaults to false. Sweeps translation; rotation sweep is not supported.
- `SweepHitResult` · `FHitResult|nil` Optional output placeholder; keep this argument slot when passing bTeleport. Also returned by slua.
- `bTeleport` · `boolean|nil` Defaults to false; true preserves physics velocity (TeleportPhysics).

**Returns**

- `SweepHitResult` · `FHitResult` Sweep output returned by slua.

## AddRelativeLocation

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Add component relative location through K2_AddRelativeLocation.

**Parameters**

- `DeltaLocation` · `FVector` Relative location delta.
- `bSweep` · `boolean|nil` Defaults to false. Sweeps translation; rotation sweep is not supported.
- `SweepHitResult` · `FHitResult|nil` Optional output placeholder; keep this argument slot when passing bTeleport. Also returned by slua.
- `bTeleport` · `boolean|nil` Defaults to false; true preserves physics velocity (TeleportPhysics).

**Returns**

- `SweepHitResult` · `FHitResult` Sweep output returned by slua.

## AddRelativeRotation

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Add component relative rotation through K2_AddRelativeRotation.

**Parameters**

- `DeltaRotation` · `FRotator` Relative rotation delta.
- `bSweep` · `boolean|nil` Defaults to false. Sweeps translation; rotation sweep is not supported.
- `SweepHitResult` · `FHitResult|nil` Optional output placeholder; keep this argument slot when passing bTeleport. Also returned by slua.
- `bTeleport` · `boolean|nil` Defaults to false; true preserves physics velocity (TeleportPhysics).

**Returns**

- `SweepHitResult` · `FHitResult` Sweep output returned by slua.

## AddWorldOffset

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Add component world offset through K2_AddWorldOffset.

**Parameters**

- `DeltaLocation` · `FVector` Offset in world space.
- `bSweep` · `boolean|nil` Defaults to false. Sweeps translation; rotation sweep is not supported.
- `SweepHitResult` · `FHitResult|nil` Optional output placeholder; keep this argument slot when passing bTeleport. Also returned by slua.
- `bTeleport` · `boolean|nil` Defaults to false; true preserves physics velocity (TeleportPhysics).

**Returns**

- `SweepHitResult` · `FHitResult` Sweep output returned by slua.

## AddWorldRotation

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Add component world rotation through K2_AddWorldRotation.

**Parameters**

- `DeltaRotation` · `FRotator` Rotation delta in world space.
- `bSweep` · `boolean|nil` Defaults to false. Sweeps translation; rotation sweep is not supported.
- `SweepHitResult` · `FHitResult|nil` Optional output placeholder; keep this argument slot when passing bTeleport. Also returned by slua.
- `bTeleport` · `boolean|nil` Defaults to false; true preserves physics velocity (TeleportPhysics).

**Returns**

- `SweepHitResult` · `FHitResult` Sweep output returned by slua.

## AddWorldTransform

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Add component world transform through K2_AddWorldTransform.

**Parameters**

- `DeltaTransform` · `FTransform` World translation/rotation delta; this UE implementation sets world scale to (1, 1, 1).
- `bSweep` · `boolean|nil` Defaults to false. Sweeps translation; rotation sweep is not supported.
- `SweepHitResult` · `FHitResult|nil` Optional output placeholder; keep this argument slot when passing bTeleport. Also returned by slua.
- `bTeleport` · `boolean|nil` Defaults to false; true preserves physics velocity (TeleportPhysics).

**Returns**

- `SweepHitResult` · `FHitResult` Sweep output returned by slua.

## AttachToComponent

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Attach to another component through K2_AttachToComponent.

**Parameters**

- `Parent` · `WoWSceneComponent` Target parent component.
- `SocketName` · `string|nil` Defaults to the empty name (no socket).
- `LocationRule` · `EAttachmentRule|nil` Defaults to KeepRelative (0).
- `RotationRule` · `EAttachmentRule|nil` Defaults to KeepRelative (0).
- `ScaleRule` · `EAttachmentRule|nil` Defaults to KeepRelative (0).
- `bWeldSimulatedBodies` · `boolean|nil` Defaults to true, matching the K2 Blueprint default.

**Returns**

- `result` · `boolean` Result from K2_AttachToComponent.

## DetachFromComponent

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Detach from parent component through K2_DetachFromComponent.

**Parameters**

- `LocationRule` · `EDetachmentRule|nil` Defaults to KeepRelative (0).
- `RotationRule` · `EDetachmentRule|nil` Defaults to KeepRelative (0).
- `ScaleRule` · `EDetachmentRule|nil` Defaults to KeepRelative (0).
- `bCallModify` · `boolean|nil` Defaults to true, matching UE K2_DetachFromComponent.

## DoesSocketExist

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Does Socket Exist.

**Parameters**

- `SocketName` · `string` Parameter Socket Name.

**Returns**

- `result` · `boolean` Whether the socket exists.

## GetAllSocketNames

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get All Socket Names.

**Returns**

- `result` · `string[]` All socket names on this component.

## GetAttachParent

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Attach Parent.

**Returns**

- `result` · `WoWSceneComponentBase|nil` Attached parent scene component.

## GetAttachSocketName

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Attach Socket Name.

**Returns**

- `result` · `string` Attach socket name.

## GetChildComponent

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Child Component.

**Parameters**

- `ChildIndex` · `number` Parameter Child Index.

**Returns**

- `result` · `WoWSceneComponentBase|nil` Child scene component at the index.

## GetComponentLocation

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get component world location through K2_GetComponentLocation.

**Returns**

- `result` · `FVector` Result from K2_GetComponentLocation.

## GetComponentRotation

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get component world rotation through K2_GetComponentRotation.

**Returns**

- `result` · `FRotator` Result from K2_GetComponentRotation.

## GetComponentScale

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get component world scale through K2_GetComponentScale.

**Returns**

- `result` · `FVector` Result from K2_GetComponentScale.

## GetComponentTransform

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get component world transform through K2_GetComponentToWorld.

**Returns**

- `result` · `FTransform` Result from K2_GetComponentToWorld.

## GetComponentVelocity

**Runtime** · Server, Client

**Mode** · METHOD

Get the velocity of this component.

**Returns**

- `result` · `FVector` Component velocity in world space.

## GetForwardVector

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Forward Vector.

**Returns**

- `result` · `FVector` Component forward unit vector in world space.

## GetNumChildrenComponents

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Num Children Components.

**Returns**

- `result` · `number` Number of attached child components.

## GetPhysicsVolume

**Runtime** · Server, Client

**Mode** · METHOD

Get the physics volume that this component overlaps.

## GetRelativeTransform

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Relative Transform.

**Returns**

- `result` · `FTransform` The component transform relative to its parent.

## GetRightVector

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Right Vector.

**Returns**

- `result` · `FVector` Component right unit vector in world space.

## GetSocketLocation

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Socket Location.

**Parameters**

- `SocketName` · `string` Parameter Socket Name.

**Returns**

- `result` · `FVector` Socket world location.

## GetSocketRotation

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Socket Rotation.

**Parameters**

- `SocketName` · `string` Parameter Socket Name.

**Returns**

- `result` · `FRotator` Socket world rotation.

## GetSocketTransform

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Socket Transform.

**Parameters**

- `SocketName` · `string` Parameter Socket Name.

**Returns**

- `result` · `FTransform` Socket world transform.

## GetUpVector

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Up Vector.

**Returns**

- `result` · `FVector` Component up unit vector in world space.

## IsAnySimulatingPhysics

**Runtime** · Server, Client

**Mode** · METHOD

Check if any body in this component is simulating physics.

**Returns**

- `result` · `boolean` Whether any body is simulating physics.

## IsSimulatingPhysics

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Is Simulating Physics.

**Parameters**

- `BoneName` · `string|nil` Parameter Bone Name.

**Returns**

- `result` · `boolean` Whether physics simulation is enabled for the body.

## IsVisible

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Is Visible.

**Returns**

- `result` · `boolean` Whether the component is visible.

## K2_AddLocalOffset

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use AddLocalOffset instead. Exposed method K2 Add Local Offset.

**Parameters**

- `DeltaLocation` · `FVector` Parameter Delta Location.
- `bSweep` · `boolean` Parameter b Sweep.
- `SweepHitResult` · `FHitResult` Output hit result when sweep is enabled and a blocking collision occurs.
- `bTeleport` · `boolean` Parameter b Teleport.

## K2_AddLocalRotation

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use AddLocalRotation instead. Exposed method K2 Add Local Rotation.

**Parameters**

- `DeltaRotation` · `FRotator` Parameter Delta Rotation.
- `bSweep` · `boolean` Parameter b Sweep.
- `SweepHitResult` · `FHitResult` Output hit result when sweep is enabled and a blocking collision occurs.
- `bTeleport` · `boolean` Parameter b Teleport.

## K2_AddLocalTransform

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use AddLocalTransform instead. Exposed method K2 Add Local Transform.

**Parameters**

- `DeltaTransform` · `FTransform` Parameter Delta Transform.
- `bSweep` · `boolean` Parameter b Sweep.
- `SweepHitResult` · `FHitResult` Output hit result when sweep is enabled and a blocking collision occurs.
- `bTeleport` · `boolean` Parameter b Teleport.

## K2_AddRelativeLocation

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use AddRelativeLocation instead. Exposed method K2 Add Relative Location.

**Parameters**

- `DeltaLocation` · `FVector` Parameter Delta Location.
- `bSweep` · `boolean` Parameter b Sweep.
- `SweepHitResult` · `FHitResult` Output hit result when sweep is enabled and a blocking collision occurs.
- `bTeleport` · `boolean` Parameter b Teleport.

## K2_AddRelativeRotation

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use AddRelativeRotation instead. Exposed method K2 Add Relative Rotation.

**Parameters**

- `DeltaRotation` · `FRotator` Parameter Delta Rotation.
- `bSweep` · `boolean` Parameter b Sweep.
- `SweepHitResult` · `FHitResult` Output hit result when sweep is enabled and a blocking collision occurs.
- `bTeleport` · `boolean` Parameter b Teleport.

## K2_AddWorldOffset

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use AddWorldOffset instead. Exposed method K2 Add World Offset.

**Parameters**

- `DeltaLocation` · `FVector` Parameter Delta Location.
- `bSweep` · `boolean` Parameter b Sweep.
- `SweepHitResult` · `FHitResult` Output hit result when sweep is enabled and a blocking collision occurs.
- `bTeleport` · `boolean` Parameter b Teleport.

## K2_AddWorldRotation

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use AddWorldRotation instead. Exposed method K2 Add World Rotation.

**Parameters**

- `DeltaRotation` · `FRotator` Parameter Delta Rotation.
- `bSweep` · `boolean` Parameter b Sweep.
- `SweepHitResult` · `FHitResult` Output hit result when sweep is enabled and a blocking collision occurs.
- `bTeleport` · `boolean` Parameter b Teleport.

## K2_AddWorldTransform

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use AddWorldTransform instead. Exposed method K2 Add World Transform.

**Parameters**

- `DeltaTransform` · `FTransform` Parameter Delta Transform.
- `bSweep` · `boolean` Parameter b Sweep.
- `SweepHitResult` · `FHitResult` Output hit result when sweep is enabled and a blocking collision occurs.
- `bTeleport` · `boolean` Parameter b Teleport.

## K2_AttachToComponent

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use AttachToComponent instead. Exposed method K2 Attach To Component.

**Parameters**

- `Parent` · `WoWSceneComponent` Target parent component.
- `SocketName` · `string|nil` Defaults to the empty name (no socket).
- `LocationRule` · `EAttachmentRule|nil` Defaults to KeepRelative (0).
- `RotationRule` · `EAttachmentRule|nil` Defaults to KeepRelative (0).
- `ScaleRule` · `EAttachmentRule|nil` Defaults to KeepRelative (0).
- `bWeldSimulatedBodies` · `boolean|nil` Defaults to true, matching the K2 Blueprint default.

**Returns**

- `result` · `boolean` True if attachment succeeds or is already attached.

## K2_DetachFromComponent

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use DetachFromComponent instead. Exposed method K2 Detach From Component.

**Parameters**

- `LocationRule` · `EDetachmentRule|nil` Defaults to KeepRelative (0).
- `RotationRule` · `EDetachmentRule|nil` Defaults to KeepRelative (0).
- `ScaleRule` · `EDetachmentRule|nil` Defaults to KeepRelative (0).
- `bCallModify` · `boolean|nil` Defaults to true, matching UE K2_DetachFromComponent.

## K2_GetComponentLocation

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use GetComponentLocation instead. Exposed method K2 Get Component Location.

**Returns**

- `result` · `FVector` Component world location.

## K2_GetComponentRotation

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use GetComponentRotation instead. Exposed method K2 Get Component Rotation.

**Returns**

- `result` · `FRotator` Component world rotation.

## K2_GetComponentScale

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use GetComponentScale instead. Exposed method K2 Get Component Scale.

**Returns**

- `result` · `FVector` Component world scale.

## K2_GetComponentToWorld

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use GetComponentTransform instead. Get the component-to-world transform of this component.

## K2_SetRelativeLocation

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use SetRelativeLocation instead. Set component relative location in parent space. Supports sweep collision checks and teleport-style movement.

**Parameters**

- `NewLocation` · `FVector` Target relative location in parent component space.
- `bSweep` · `boolean` Whether to sweep during movement and stop on blocking collision.
- `SweepHitResult` · `FHitResult` Output hit result when sweep is enabled and a blocking collision occurs.
- `bTeleport` · `boolean` Whether to teleport directly instead of normal movement integration.

## K2_SetRelativeRotation

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use SetRelativeRotation instead. Set component relative rotation in parent space. Can run with sweep and teleport behavior.

**Parameters**

- `NewRotation` · `FRotator` Target relative rotation in parent component space.
- `bSweep` · `boolean` Whether to perform collision sweep during update.
- `SweepHitResult` · `FHitResult` Output hit result when sweep is enabled and a blocking collision occurs.
- `bTeleport` · `boolean` Whether to apply as teleport movement.

## K2_SetRelativeTransform

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use SetRelativeTransform instead. Set full relative transform (location, rotation, scale) in parent space with optional sweep and teleport behavior.

**Parameters**

- `NewTransform` · `FTransform` Target transform in parent component space.
- `bSweep` · `boolean` Whether to sweep when applying movement-related transform changes.
- `SweepHitResult` · `FHitResult` Output hit result when sweep is enabled and a blocking collision occurs.
- `bTeleport` · `boolean` Whether to apply transform as teleport movement.

## K2_SetWorldLocation

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use SetWorldLocation instead. Exposed method K2 Set World Location.

**Parameters**

- `NewLocation` · `FVector` Parameter New Location.
- `bSweep` · `boolean` Parameter b Sweep.
- `SweepHitResult` · `FHitResult` Output hit result when sweep is enabled and a blocking collision occurs.
- `bTeleport` · `boolean` Parameter b Teleport.

## K2_SetWorldRotation

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use SetWorldRotation instead. Exposed method K2 Set World Rotation.

**Parameters**

- `NewRotation` · `FRotator` Parameter New Rotation.
- `bSweep` · `boolean` Parameter b Sweep.
- `SweepHitResult` · `FHitResult` Output hit result when sweep is enabled and a blocking collision occurs.
- `bTeleport` · `boolean` Parameter b Teleport.

## K2_SetWorldTransform

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Use SetWorldTransform instead. Exposed method K2 Set World Transform.

**Parameters**

- `NewTransform` · `FTransform` Parameter New Transform.
- `bSweep` · `boolean` Parameter b Sweep.
- `SweepHitResult` · `FHitResult` Output hit result when sweep is enabled and a blocking collision occurs.
- `bTeleport` · `boolean` Parameter b Teleport.

## SetAbsolute

**Runtime** · Server, Client

**Mode** · METHOD

Set the absolute location of this component.

## SetHiddenInGame

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Set Hidden In Game.

**Parameters**

- `bNewHiddenInGame` · `boolean` Parameter b New Hidden In Game.
- `bPropagateToChildren` · `boolean` Parameter b Propagate To Children.

## SetMobility

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the mobility of this component.

**Parameters**

- `Mobility` · `EMobility` The new mobility value.

## SetRelativeLocation

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set component relative location through K2_SetRelativeLocation.

**Parameters**

- `NewLocation` · `FVector` Target relative location.
- `bSweep` · `boolean|nil` Defaults to false. Sweeps translation; rotation sweep is not supported.
- `SweepHitResult` · `FHitResult|nil` Optional output placeholder; keep this argument slot when passing bTeleport. Also returned by slua.
- `bTeleport` · `boolean|nil` Defaults to false; true preserves physics velocity (TeleportPhysics).

**Returns**

- `SweepHitResult` · `FHitResult` Sweep output returned by slua.

## SetRelativeRotation

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set component relative rotation through K2_SetRelativeRotation.

**Parameters**

- `NewRotation` · `FRotator` Target relative rotation.
- `bSweep` · `boolean|nil` Defaults to false. Sweeps translation; rotation sweep is not supported.
- `SweepHitResult` · `FHitResult|nil` Optional output placeholder; keep this argument slot when passing bTeleport. Also returned by slua.
- `bTeleport` · `boolean|nil` Defaults to false; true preserves physics velocity (TeleportPhysics).

**Returns**

- `SweepHitResult` · `FHitResult` Sweep output returned by slua.

## SetRelativeScale3D

**Runtime** · Server, Client

**Mode** · METHOD

Set component scale relative to its parent transform.

**Parameters**

- `NewScale` · `FVector` Target relative scale for X/Y/Z axes.

## SetRelativeTransform

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set component relative transform through K2_SetRelativeTransform.

**Parameters**

- `NewTransform` · `FTransform` Target relative transform.
- `bSweep` · `boolean|nil` Defaults to false. Sweeps translation; rotation sweep is not supported.
- `SweepHitResult` · `FHitResult|nil` Optional output placeholder; keep this argument slot when passing bTeleport. Also returned by slua.
- `bTeleport` · `boolean|nil` Defaults to false; true preserves physics velocity (TeleportPhysics).

**Returns**

- `SweepHitResult` · `FHitResult` Sweep output returned by slua.

## SetVisibility

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Set Visibility.

**Parameters**

- `bNewVisibility` · `boolean` Parameter b New Visibility.
- `bPropagateToChildren` · `boolean` Parameter b Propagate To Children.

## SetWorldLocation

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set component world location through K2_SetWorldLocation.

**Parameters**

- `NewLocation` · `FVector` Target world location.
- `bSweep` · `boolean|nil` Defaults to false. Sweeps translation; rotation sweep is not supported.
- `SweepHitResult` · `FHitResult|nil` Optional output placeholder; keep this argument slot when passing bTeleport. Also returned by slua.
- `bTeleport` · `boolean|nil` Defaults to false; true preserves physics velocity (TeleportPhysics).

**Returns**

- `SweepHitResult` · `FHitResult` Sweep output returned by slua.

## SetWorldRotation

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set component world rotation through K2_SetWorldRotation.

**Parameters**

- `NewRotation` · `FRotator` Target world rotation.
- `bSweep` · `boolean|nil` Defaults to false. Sweeps translation; rotation sweep is not supported.
- `SweepHitResult` · `FHitResult|nil` Optional output placeholder; keep this argument slot when passing bTeleport. Also returned by slua.
- `bTeleport` · `boolean|nil` Defaults to false; true preserves physics velocity (TeleportPhysics).

**Returns**

- `SweepHitResult` · `FHitResult` Sweep output returned by slua.

## SetWorldScale3D

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Set World Scale3 D.

**Parameters**

- `NewScale` · `FVector` Parameter New Scale.

## SetWorldTransform

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set component world transform through K2_SetWorldTransform.

**Parameters**

- `NewTransform` · `FTransform` Target world transform.
- `bSweep` · `boolean|nil` Defaults to false. Sweeps translation; rotation sweep is not supported.
- `SweepHitResult` · `FHitResult|nil` Optional output placeholder; keep this argument slot when passing bTeleport. Also returned by slua.
- `bTeleport` · `boolean|nil` Defaults to false; true preserves physics velocity (TeleportPhysics).

**Returns**

- `SweepHitResult` · `FHitResult` Sweep output returned by slua.

## ToggleVisibility

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Toggle Visibility.

**Parameters**

- `bPropagateToChildren` · `boolean` Parameter b Propagate To Children.
