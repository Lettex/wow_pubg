# WoWActorBase

Actor base wrapper for exported runtime interfaces. Unless noted otherwise,

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWActorBase)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWObjectBase`](WoWObjectBase.md)

## Fields

### `AutoReceiveInput` · `string`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Read-only field Auto Receive Input.

### `Children` · `WoWActor[]`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field Children exposed by WoWActor.

### `CustomTimeDilation` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Read/write field Custom Time Dilation.

### `InitialLifeSpan` · `number`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Read-only field Initial Life Span.

### `OnActorBeginOverlap` · `delegate`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Delegate OnActorBeginOverlap exposed by WoWActor.

### `OnActorEndOverlap` · `delegate`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Delegate OnActorEndOverlap exposed by WoWActor.

### `OnActorHit` · `delegate`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Delegate OnActorHit exposed by WoWActor.

### `OnDestroyed` · `function(DestroyedActor:WoWActor)`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Delegate OnDestroyed exposed by WoWActor.

### `OnEndPlay` · `function(Actor:WoWActor, EndPlayReason:string)`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Delegate OnEndPlay exposed by WoWActor.

### `RootComponent` · `SceneComponent`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Read-only field Root Component.

### `Tags` · `string[]`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Actor tags. Prefer GetTags() which returns a plain Lua table; direct access returns a LuaArray.

### `bAutoDestroyWhenFinished` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Read/write field b Auto Destroy When Finished.

### `bCanBeDamaged` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Read/write field b Can Be Damaged.

### `bHidden` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Read-only field b Hidden.

## ActorHasAllTags

**Runtime** · Server, Client

**Mode** · METHOD

Return true if this actor owns ALL tags in the given list. An empty list returns true. Callable on both Server and Client; each side reads its own local Tags and NO value replication is performed between them.

**Parameters**

- `TagList` · `string[]` Array of tag names to check.

**Returns**

- `Result` · `boolean` True if all tags exist on this actor.

## ActorHasAnyTags

**Runtime** · Server, Client

**Mode** · METHOD

Return true if this actor owns ANY tag in the given list. An empty list returns false. Callable on both Server and Client; each side reads its own local Tags and NO value replication is performed between them.

**Parameters**

- `TagList` · `string[]` Array of tag names to check.

**Returns**

- `Result` · `boolean` True if at least one tag exists on this actor.

## ActorHasTag

**Runtime** · Server, Client

**Mode** · METHOD

Check if actor has tag.

**Parameters**

- `Tag` · `string` Actor tag name to query.

**Returns**

- `Result` · `boolean` True when the Actor owns the requested tag.

## AddTag

**Runtime** · Server, Client

**Mode** · METHOD

Add a tag to this actor. If a same-name tag already exists, or the input is nil/empty string, this call is a silent no-op. Callable on both Server and Client; each side operates on its own local Tags and NO value replication is performed between them.

**Parameters**

- `Tag` · `string` Tag name to add. nil or empty string will be ignored.

## ClearTags

**Runtime** · Server, Client

**Mode** · METHOD

Clear all tags on this actor. Callable on both Server and Client; each side operates on its own local Tags and NO value replication is performed between them.

## CountComponentsWithTag

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Count how many ActorComponents on this actor have ComponentTags containing the given tag. Empty/nil tag returns 0. Callable on both Server and Client.

**Parameters**

- `Tag` · `string` Tag name to count.

**Returns**

- `Count` · `number` Number of components containing the tag.

## Destroy

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Schedule Actor destruction after 0.1 seconds through the sandbox override.

## DisableInput

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Disable this Actor's UE InputComponent for the specified PlayerController. This does not block the mobile virtual movement joystick; use PlayerController:SetIgnoreMoveInput instead.

**Parameters**

- `PlayerController` · `WoWPlayerControllerBase` Controller whose UE InputComponent events are disabled for this Actor.

## EnableInput

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Enable this Actor's UE InputComponent for the specified PlayerController. This does not enable the mobile virtual joystick; use PlayerController movement-input control instead.

**Parameters**

- `PlayerController` · `WoWPlayerControllerBase` Controller that supplies UE InputComponent events.

## GetActorBounds

**Runtime** · Server, Client

**Mode** · METHOD

Get the actor's world-space axis-aligned bounding box.

**Parameters**

- `bOnlyCollidingComponents` · `boolean` Include only colliding components when true.
- `Origin` · `FVector|nil` Optional output placeholder for the world-space bounds center in cm.
- `BoxExtent` · `FVector|nil` Optional output placeholder for the axis-aligned half extent in cm.

**Returns**

- `Origin` · `FVector` World-space bounds center in centimeters (cm).
- `BoxExtent` · `FVector` Axis-aligned bounds half extent in centimeters (cm).

## GetActorEnableCollision

**Runtime** · Server, Client

**Mode** · METHOD

Check if actor collision is enabled.

**Returns**

- `Enabled` · `boolean` True when Actor collision is enabled.

## GetActorForwardVector

**Runtime** · Server, Client

**Mode** · METHOD

Get the world-space forward unit vector derived from Actor rotation.

**Returns**

- `Forward` · `FVector` World-space unit direction; no distance unit.

## GetActorHiddenInGameByPlayer

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get actor visibility in game for player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `bHidden` · `boolean` True if the actor is hidden in game for the given player.

## GetActorRelativeScale3D

**Runtime** · Server, Client

**Mode** · METHOD

Get actor scale relative to parent.

**Returns**

- `RelativeScale` · `FVector` Parent-relative unitless scale multipliers.

## GetActorRightVector

**Runtime** · Server, Client

**Mode** · METHOD

Get the world-space right unit vector derived from Actor rotation.

**Returns**

- `Right` · `FVector` World-space unit direction; no distance unit.

## GetActorScale3D

**Runtime** · Server, Client

**Mode** · METHOD

Get Actor world scale.

**Returns**

- `Scale` · `FVector` Unitless scale multipliers; (1,1,1) is 100%.

## GetActorTickInterval

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for custom Actors] Custom Actors do not support Tick by default. Although callable, this API is not recommended; use AddTimer and related timer APIs instead.

**Returns**

- `TickInterval` · `number` Time between Actor ticks in seconds; 0 means every frame.

## GetActorTimeDilation

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated with custom-Actor Tick APIs] Custom Actors do not support Tick by default. Although callable, this API is not recommended; use AddTimer and related timer APIs instead.

**Returns**

- `TimeDilation` · `number` Unitless effective time-dilation multiplier; 1.0 is normal speed.

## GetActorUpVector

**Runtime** · Server, Client

**Mode** · METHOD

Get the world-space up unit vector derived from Actor rotation.

**Returns**

- `Up` · `FVector` World-space unit direction; no distance unit.

## GetAllChildActors

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get all child actors.

**Parameters**

- `bIncludeDescendants` · `boolean|nil` Include recursively nested child Actors when true; defaults to false.

**Returns**

- `ChildActors` · `WoWActorBase[]` Child Actors owned through ChildActorComponents; may be empty.

## GetAttachParentActor

**Runtime** · Server, Client

**Mode** · METHOD

Get parent actor.

**Returns**

- `ParentActor` · `WoWActorBase|nil` Current attach parent Actor, or nil when not attached.

## GetAttachParentSocketName

**Runtime** · Server, Client

**Mode** · METHOD

Get parent socket name.

**Returns**

- `SocketName` · `string` Attach socket name on the parent component; empty when no socket is used.

## GetAttachedActors

**Runtime** · Server, Client

**Mode** · METHOD

Get list of attached actors.

**Returns**

- `AttachedActors` · `WoWActorBase[]` Direct Actors attached to this Actor.

## GetComponentByClass

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the first component matching an imported Wrapper class. Pass the class reference returned by import(), not a class-name string. Correct usage: local Component = self:GetComponentByClass(import("WoWActorComponentBase")). On Client, calling Component:GetName() on the result returns its original Unreal object name; that native name is different from the component variable name configured in Actor Editor.

**Parameters**

- `ComponentClass` · `Class` ActorComponent class obtained through import(), used as the class filter.

**Returns**

- `Component` · `WoWActorComponent|nil` First matching component, or nil when none exists. Component:GetName() returns the original Unreal object name.

## GetComponentByName

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Find a component by the component variable name configured in Actor Editor. This lookup name is not the original Unreal object name returned by Component:GetName() on Client.

**Parameters**

- `Name` · `string` Component variable name filled in through Actor Editor; do not pass Component:GetName() unless both names happen to be identical.

**Returns**

- `Component` · `WoWActorComponent|nil` Component with the requested Actor Editor variable name, or nil.

## GetComponentByTag

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the first ActorComponent on this actor whose ComponentTags contain the given tag. Empty/nil tag returns nil; returns nil when no component matches. Callable on both Server and Client.

**Parameters**

- `Tag` · `string` Tag name to search for.

**Returns**

- `Result` · `WoWActorComponent|nil` First matched component, or nil if none.

## GetComponentsByAllTags

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get all ActorComponents on this actor whose ComponentTags contain ALL of the given tags. An empty tag list returns all components (vacuous truth). Callable on both Server and Client.

**Parameters**

- `TagList` · `string[]` Array of tag names to match. Empty list returns all components.

**Returns**

- `Result` · `WoWActorComponent[]` Array of matched components (may be empty).

## GetComponentsByAnyTags

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get all ActorComponents on this actor whose ComponentTags contain ANY of the given tags. An empty tag list returns an empty array. Callable on both Server and Client.

**Parameters**

- `TagList` · `string[]` Array of tag names to match. Empty list returns empty result.

**Returns**

- `Result` · `WoWActorComponent[]` Array of matched components (may be empty).

## GetComponentsByClass

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get all components matching an imported Wrapper class. Pass the class reference returned by import(), not a class-name string. Correct usage: local Components = self:GetComponentsByClass(import("WoWActorComponentBase")). On Client, each returned Component:GetName() is the original Unreal object name, not the component variable name configured in Actor Editor.

**Parameters**

- `ComponentClass` · `Class` ActorComponent class obtained through import(), used as the class filter.

**Returns**

- `Components` · `WoWActorComponent[]` All matching ActorComponents; may be empty.

## GetComponentsByTag

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get all ActorComponents on this actor whose ComponentTags contain the given tag. Empty/nil tag returns an empty array. Callable on both Server and Client; each side reads its own local ComponentTags and NO value replication is performed between them.

**Parameters**

- `Tag` · `string` Tag name to search for.

**Returns**

- `Result` · `WoWActorComponent[]` Array of matched components (may be empty).

## GetDistanceTo

**Runtime** · Server, Client

**Mode** · METHOD

Get three-dimensional distance between Actor root locations.

**Parameters**

- `Other` · `WoWActorBase` Other Actor to measure against.

**Returns**

- `Distance` · `number` World-space distance in centimeters (cm).

## GetDotProductTo

**Runtime** · Server, Client

**Mode** · METHOD

Get dot product to another actor direction.

**Parameters**

- `Other` · `WoWActorBase` Other Actor that defines the target direction.

**Returns**

- `DotProduct` · `number` Unitless dot product between forward direction and direction to Other, normally -1 to 1.

## GetGameTimeSinceCreation

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated with custom-Actor Tick APIs] Custom Actors do not support Tick by default. Although callable, this API is not recommended; use timer APIs for elapsed-time logic.

**Returns**

- `ElapsedTime` · `number` Game time elapsed since Actor creation in seconds.

## GetHorizontalDistanceTo

**Runtime** · Server, Client

**Mode** · METHOD

Get horizontal distance to another actor (ignoring Z).

**Parameters**

- `Other` · `WoWActorBase` Other Actor to measure against.

**Returns**

- `Distance` · `number` World-space XY-plane distance in centimeters (cm); Z is ignored.

## GetHorizontalDotProductTo

**Runtime** · Server, Client

**Mode** · METHOD

Get horizontal dot product to another actor (ignoring Z).

**Parameters**

- `Other` · `WoWActorBase` Other Actor that defines the target direction.

**Returns**

- `DotProduct` · `number` Unitless XY-plane dot product, normally -1 to 1; Z is ignored.

## GetInstigator

**Runtime** · Server, Client

**Mode** · METHOD

Get instigator pawn.

**Returns**

- `Instigator` · `WoWPawnBase|nil` Pawn responsible for creating or causing this Actor, or nil.

## GetInstigatorController

**Runtime** · Server, Client

**Mode** · METHOD

Get instigator controller.

**Returns**

- `Controller` · `WoWControllerBase|nil` Controller associated with the instigator Pawn, or nil.

## GetLifeSpan

**Runtime** · Server, Client

**Mode** · METHOD

Get remaining Actor lifespan.

**Returns**

- `Lifespan` · `number` Remaining lifetime in seconds; 0 means no automatic destruction.

## GetOverlappingActors

**Runtime** · Server, Client

**Mode** · METHOD

Get overlapping actors.

**Parameters**

- `ClassFilter` · `Class|nil` Optional Actor class filter obtained through import(); nil accepts all Actor classes.

**Returns**

- `OverlappingActors` · `WoWActorBase[]` Actors currently overlapping this Actor; may be empty.

## GetOverlappingComponents

**Runtime** · Server, Client

**Mode** · METHOD

Get overlapping components.

**Returns**

- `OverlappingComponents` · `WoWPrimitiveComponent[]` PrimitiveComponents currently overlapping this Actor; may be empty.

## GetOwner

**Runtime** · Server, Client

**Mode** · METHOD

Get actor owner.

**Returns**

- `Owner` · `WoWActorBase|nil` Logical owner Actor, or nil.

## GetParentActor

**Runtime** · Server, Client

**Mode** · METHOD

Get parent actor.

**Returns**

- `ParentActor` · `WoWActorBase|nil` Parent Actor from the creating ChildActorComponent, or nil.

## GetParentComponent

**Runtime** · Server, Client

**Mode** · METHOD

Get parent component.

**Returns**

- `ParentComponent` · `WoWActorComponent|nil` ChildActorComponent that created this Actor, or nil.

## GetSquaredDistanceTo

**Runtime** · Server, Client

**Mode** · METHOD

Get squared three-dimensional distance between Actor root locations.

**Parameters**

- `Other` · `WoWActorBase` Other Actor to measure against.

**Returns**

- `DistanceSquared` · `number` Squared world-space distance in square centimeters (cm^2).

## GetTags

**Runtime** · Server, Client

**Mode** · METHOD

Return a snapshot of this actor's tags as a plain Lua array table. Returns an empty table if no tags. Callable on both Server and Client; each side reads its own local Tags and NO value replication is performed between them.

**Returns**

- `Result` · `string[]` Array of tag names (may be empty).

## GetTickableWhenPaused

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for custom Actors] Custom Actors do not support Tick by default. Although callable, this API is not recommended; use AddTimer and related timer APIs instead.

**Returns**

- `TickableWhenPaused` · `boolean` True when Actor tick may run while the game is paused.

## GetTransform

**Runtime** · Server, Client

**Mode** · METHOD

Get the complete Actor world transform.

**Returns**

- `Transform` · `FTransform` World transform containing translation in cm, rotation as a unit FQuat (X/Y/Z/W), and unitless scale.

## GetVelocity

**Runtime** · Server, Client

**Mode** · METHOD

Get actor velocity.

**Returns**

- `Velocity` · `FVector` World-space velocity in centimeters per second (cm/s).

## GetVerticalDistanceTo

**Runtime** · Server, Client

**Mode** · METHOD

Get signed vertical separation from this Actor to another Actor.

**Parameters**

- `Other` · `WoWActorBase` Other Actor to measure against.

**Returns**

- `Distance` · `number` Signed world-space Z difference in centimeters (cm).

## IsActorBeingDestroyed

**Runtime** · Server, Client

**Mode** · METHOD

Check if actor is being destroyed.

**Returns**

- `Result` · `boolean` True after Actor destruction has begun.

## IsActorTickEnabled

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for custom Actors] Custom Actors do not support Tick by default. Although callable, this API is not recommended; use AddTimer and related timer APIs instead.

**Returns**

- `Enabled` · `boolean` True when Actor tick is enabled.

## IsAttaching

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Check whether this actor is currently attached to another actor.

**Returns**

- `Result` · `boolean` True when this Actor currently has an attach parent.

## IsChildActor

**Runtime** · Server, Client

**Mode** · METHOD

Check if this is a child actor.

**Returns**

- `Result` · `boolean` True when this Actor was created by a ChildActorComponent.

## IsCustomActor

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Check whether this actor is authored in the actor editor (custom actor) rather than spawned by engine/gameplay logic. Returns true for author-created actors, false for engine-spawned ones.

**Returns**

- `Result` · `boolean` True if this actor is created via the actor editor; false if spawned by engine/gameplay logic.

## IsOverlappingActor

**Runtime** · Server, Client

**Mode** · METHOD

Check if overlapping with actor.

**Parameters**

- `Other` · `WoWActorBase` Other Actor to test for overlap.

**Returns**

- `Result` · `boolean` True when this Actor overlaps Other.

## K2_AddActorLocalOffset

**Runtime** · Server, Client

**Mode** · METHOD

Add offset to actor location in local space.

**Parameters**

- `DeltaLocation` · `FVector` Actor-local offset in centimeters (cm).
- `bSweep` · `boolean|nil` Sweep the root component when true; defaults to false.
- `SweepHitResult` · `FHitResult|nil` Optional sweep hit-result output placeholder.
- `bTeleport` · `boolean|nil` Teleport physics state when true; defaults to false.

## K2_AddActorLocalRotation

**Runtime** · Server, Client

**Mode** · METHOD

Add rotation to actor in local space.

**Parameters**

- `DeltaRotation` · `FRotator` Actor-local Pitch, Yaw, and Roll delta in degrees.
- `bSweep` · `boolean|nil` Sweep the root component when true; rotation sweep may not be supported by all components.
- `SweepHitResult` · `FHitResult|nil` Optional sweep hit-result output placeholder.
- `bTeleport` · `boolean|nil` Teleport physics state when true; defaults to false.

## K2_AddActorLocalTransform

**Runtime** · Server, Client

**Mode** · METHOD

Accumulate an Actor-local translation and rotation delta. Scale is exceptional: it replaces the current relative scale with DeltaTransform.Scale3D instead of multiplying it.

**Parameters**

- `DeltaTransform` · `FTransform` Actor-local translation/rotation delta plus target relative scale. Prefer FTransform(FRotator(Pitch,Yaw,Roll), FVector(X,Y,Z), FVector(ScaleX,ScaleY,ScaleZ)); the constructor converts FRotator to FQuat. When passing a table directly, Rotation must be a unit FQuat {X,Y,Z,W}. Scale3D is assigned as the resulting relative scale, not multiplied by the current scale; use (1,1,1) for unit scale.
- `bSweep` · `boolean|nil` Sweep the root component when true; defaults to false.
- `SweepHitResult` · `FHitResult|nil` Optional sweep hit-result output placeholder.
- `bTeleport` · `boolean|nil` Teleport physics state when true; defaults to false.

## K2_AddActorWorldOffset

**Runtime** · Server, Client

**Mode** · METHOD

Add a world-space offset to Actor location.

**Parameters**

- `DeltaLocation` · `FVector` World-space offset in centimeters (cm).
- `bSweep` · `boolean|nil` Sweep the root component when true; defaults to false.
- `SweepHitResult` · `FHitResult|nil` Optional sweep hit-result output placeholder.
- `bTeleport` · `boolean|nil` Teleport physics state when true; defaults to false.

## K2_AddActorWorldRotation

**Runtime** · Server, Client

**Mode** · METHOD

Add a world-space rotation delta to the Actor.

**Parameters**

- `DeltaRotation` · `FRotator` World-space Pitch, Yaw, and Roll delta in degrees.
- `bSweep` · `boolean|nil` Sweep the root component when true; rotation sweep may not be supported by all components.
- `SweepHitResult` · `FHitResult|nil` Optional sweep hit-result output placeholder.
- `bTeleport` · `boolean|nil` Teleport physics state when true; defaults to false.

## K2_AddActorWorldTransform

**Runtime** · Server, Client

**Mode** · METHOD

Accumulate a world-space translation and rotation delta. The current native implementation does not accumulate scale: it ignores DeltaTransform.Scale3D and writes unit world scale (1,1,1).

**Parameters**

- `DeltaTransform` · `FTransform` World-space translation/rotation delta. Prefer FTransform(FRotator(Pitch,Yaw,Roll), FVector(X,Y,Z), FVector(1,1,1)); the constructor converts FRotator to FQuat. When passing a table directly, use {Translation={X,Y,Z}, Rotation={X,Y,Z,W}, Scale3D={X,Y,Z}} and provide Rotation as a unit FQuat. Scale3D is currently ignored by this API.
- `bSweep` · `boolean|nil` Sweep the root component when true; defaults to false.
- `SweepHitResult` · `FHitResult|nil` Optional sweep hit-result output placeholder.
- `bTeleport` · `boolean|nil` Teleport physics state when true; defaults to false.

## K2_AttachToActor

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Attach actor to another actor.

**Parameters**

- `ParentActor` · `WoWActorBase` Actor to use as the new attach parent.
- `SocketName` · `string` Optional socket to attach to on the parent.
- `LocationRule` · `EAttachmentRule` How to handle transforms when attaching.
- `RotationRule` · `EAttachmentRule` How to handle transforms when attaching.
- `ScaleRule` · `EAttachmentRule` How to handle transforms when attaching.
- `WeldSimulatedBodies` · `boolean` Whether to weld together simulated physics bodies.

## K2_AttachToComponent

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Attach actor to component.

**Parameters**

- `Parent` · `SceneComponent` SceneComponent to use as the new attach parent.
- `SocketName` · `string` Optional parent-component socket name.
- `LocationRule` · `Enum_EAttachmentRule` How world/relative location in cm is preserved when attaching.
- `RotationRule` · `Enum_EAttachmentRule` How world/relative rotation in degrees is preserved when attaching.
- `ScaleRule` · `Enum_EAttachmentRule` How unitless world/relative scale is preserved when attaching.
- `WeldSimulatedBodies` · `boolean` Whether to weld together simulated physics bodies.

## K2_DetachFromActor

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Detach actor from parent.

**Parameters**

- `LocationRule` · `EDetachmentRule` How world/relative location in cm is preserved when detaching.
- `RotationRule` · `EDetachmentRule` How world/relative rotation in degrees is preserved when detaching.
- `ScaleRule` · `EDetachmentRule` How unitless world/relative scale is preserved when detaching.

## K2_GetActorLocation

**Runtime** · Server, Client

**Mode** · METHOD

Get the Actor root location in world space.

**Returns**

- `Location` · `FVector` World-space location in centimeters (cm).

## K2_GetActorRotation

**Runtime** · Server, Client

**Mode** · METHOD

Get Actor rotation in world space.

**Returns**

- `Rotation` · `FRotator` World-space Pitch, Yaw, and Roll in degrees.

## K2_GetRootComponent

**Runtime** · Server, Client

**Mode** · METHOD

Get root component.

**Returns**

- `RootComponent` · `SceneComponent|nil` Actor root SceneComponent, or nil when no root exists.

## K2_SetActorLocation

**Runtime** · Server, Client

**Mode** · METHOD

Set actor location in world space.

**Parameters**

- `NewLocation` · `FVector` Target world-space location in centimeters (cm).
- `bSweep` · `boolean|nil` Sweep the root component to the target when true; defaults to false.
- `SweepHitResult` · `FHitResult|nil` Optional sweep hit-result output placeholder.
- `bTeleport` · `boolean|nil` Teleport physics state instead of updating velocity when true; defaults to false.

**Returns**

- `Success` · `boolean` True when the requested location was applied.

## K2_SetActorLocationAndRotation

**Runtime** · Server, Client

**Mode** · METHOD

Set Actor world location and rotation together.

**Parameters**

- `NewLocation` · `FVector` Target world-space location in centimeters (cm).
- `NewRotation` · `FRotator` Target world-space rotation in degrees.
- `bSweep` · `boolean|nil` Sweep the root component to the target when true; defaults to false.
- `SweepHitResult` · `FHitResult|nil` Optional sweep hit-result output placeholder.
- `bTeleport` · `boolean|nil` Teleport physics state when true; defaults to false.

**Returns**

- `Success` · `boolean` True when the requested location and rotation were applied.

## K2_SetActorRelativeLocation

**Runtime** · Server, Client

**Mode** · METHOD

Set Actor location relative to its attach parent.

**Parameters**

- `NewRelativeLocation` · `FVector` Parent-relative location in centimeters (cm).
- `bSweep` · `boolean|nil` Sweep the root component when true; defaults to false.
- `SweepHitResult` · `FHitResult|nil` Optional sweep hit-result output placeholder.
- `bTeleport` · `boolean|nil` Teleport physics state when true; defaults to false.

## K2_SetActorRelativeRotation

**Runtime** · Server, Client

**Mode** · METHOD

Set Actor rotation relative to its attach parent.

**Parameters**

- `NewRelativeRotation` · `FRotator` Parent-relative Pitch, Yaw, and Roll in degrees.
- `bSweep` · `boolean|nil` Sweep the root component when true; rotation sweep may not be supported.
- `SweepHitResult` · `FHitResult|nil` Optional sweep hit-result output placeholder.
- `bTeleport` · `boolean|nil` Teleport physics state when true; defaults to false.

## K2_SetActorRelativeTransform

**Runtime** · Server, Client

**Mode** · METHOD

Set the complete Actor transform relative to its attach parent.

**Parameters**

- `NewRelativeTransform` · `FTransform` Parent-relative transform. Lua table shape: {Translation={X,Y,Z}, Rotation={X,Y,Z,W}, Scale3D={X,Y,Z}}. Translation uses cm, Rotation must be a unit FQuat (do not pass Pitch/Yaw/Roll), and scale is unitless.
- `bSweep` · `boolean|nil` Sweep the root component when true; defaults to false.
- `SweepHitResult` · `FHitResult|nil` Optional sweep hit-result output placeholder.
- `bTeleport` · `boolean|nil` Teleport physics state when true; defaults to false.

## K2_SetActorRotation

**Runtime** · Server, Client

**Mode** · METHOD

Set Actor rotation in world space.

**Parameters**

- `NewRotation` · `FRotator` Target world-space Pitch, Yaw, and Roll in degrees.
- `bTeleportPhysics` · `boolean|nil` Teleport physics state when true; defaults to false.

**Returns**

- `Success` · `boolean` True when the requested rotation was applied.

## K2_SetActorTransform

**Runtime** · Server, Client

**Mode** · METHOD

Set the complete Actor world transform.

**Parameters**

- `NewTransform` · `FTransform` Target world transform. Lua table shape: {Translation={X,Y,Z}, Rotation={X,Y,Z,W}, Scale3D={X,Y,Z}}. Translation uses cm, Rotation must be a unit FQuat (do not pass Pitch/Yaw/Roll), and scale is unitless.
- `bSweep` · `boolean|nil` Sweep the root component to the target when true; defaults to false.
- `SweepHitResult` · `FHitResult|nil` Optional sweep hit-result output placeholder.
- `bTeleport` · `boolean|nil` Teleport physics state when true; defaults to false.

**Returns**

- `Success` · `boolean` True when the requested transform was applied.

## K2_TeleportTo

**Runtime** · Server, Client

**Mode** · METHOD

Teleport Actor to a world-space location and rotation without sweep movement.

**Parameters**

- `DestLocation` · `FVector` Destination world-space location in centimeters (cm).
- `DestRotation` · `FRotator` Destination world-space rotation in degrees.

**Returns**

- `Success` · `boolean` True when teleportation succeeded.

## RemoveTag

**Runtime** · Server, Client

**Mode** · METHOD

Remove all same-name tags from this actor. If no matching tag exists, or the input is nil/empty string, this call is a silent no-op. Callable on both Server and Client; each side operates on its own local Tags and NO value replication is performed between them.

**Parameters**

- `Tag` · `string` Tag name to remove. nil or empty string will be ignored.

## SetActorEnableCollision

**Runtime** · Server, Client

**Mode** · METHOD

Enable or disable actor collision.

**Parameters**

- `bEnable` · `boolean` Enable Actor collision when true.

## SetActorHiddenInGame

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set actor visibility in game.

**Parameters**

- `bNewHidden` · `boolean` Hide the Actor and its components in game when true.

## SetActorHiddenInGameForPlayer

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set per-player Actor visibility in game.

**Parameters**

- `bNewHidden` · `boolean` Hide the Actor for the specified player when true.
- `PlayerState` · `WoWPlayerStateBase` Player whose local visibility state is changed.

## SetActorRelativeScale3D

**Runtime** · Server, Client

**Mode** · METHOD

Set actor scale relative to parent.

**Parameters**

- `NewScale` · `FVector` Parent-relative unitless scale multipliers.

## SetActorScale3D

**Runtime** · Server, Client

**Mode** · METHOD

Set Actor world scale.

**Parameters**

- `NewScale` · `FVector` Unitless non-uniform scale multipliers; (1,1,1) is 100%.

## SetActorTickEnabled

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for custom Actors] Custom Actors do not support Tick by default. Although callable, this API is not recommended; use AddTimer and related timer APIs instead.

**Parameters**

- `bEnabled` · `boolean` Enable Actor tick when true.

## SetActorTickInterval

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for custom Actors] Custom Actors do not support Tick by default. Although callable, this API is not recommended; use AddTimer and related timer APIs instead.

**Parameters**

- `TickInterval` · `number` Time between Actor ticks in seconds; 0 requests every frame.

## SetLifeSpan

**Runtime** · Server, Client

**Mode** · METHOD

Set actor lifespan before destruction.

**Parameters**

- `InLifespan` · `number` Lifetime in seconds before automatic destruction; 0 means no automatic destruction.

## SetOwner

**Runtime** · Server, Client

**Mode** · METHOD

Set actor owner.

**Parameters**

- `NewOwner` · `WoWActorBase|nil` New logical owner Actor, or nil to clear ownership.

## SetTickableWhenPaused

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for custom Actors] Custom Actors do not support Tick by default. Although callable, this API is not recommended; use AddTimer and related timer APIs instead.

**Parameters**

- `bTickableWhenPaused` · `boolean` Allow Actor tick while the game is paused when true.

## TakeDamage

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Apply damage to this actor

**Parameters**

- `DamageAmount` · `number` How much damage to apply
- `DamageType` · `Enum_UGCLuaDamageType` The damage type.
- `EventInstigator` · `WoWController|nil` The Controller responsible for the damage.
- `DamageCauser` · `WoWActor` The Actor that directly caused the damage (e.g. the projectile that exploded, the rock that landed on you)

**Returns**

- `damage` · `number` The amount of damage actually applied.

## Example

[Lua example `WoWActorBaseExample`](../Examples/1-WoWActorBase.lua)

```lua
-- Host setup: in the Advanced Editor PC interface, select the target Actor
-- and bind its corresponding Actor script. Call this helper from that bound
-- script at the lifecycle point described below, passing the required objects.
-- This file exports helper functions; it is not an Actor lifecycle class to bind.

---@class WoWActorBaseExample
local Example = {}

-- Client camera-rig binding excerpt. Call after the intended character exists.
-- Pass that character explicitly: the first pawn in a list need not be local.
-- Current Wrapper metadata marks class queries deprecated. Use editor component
-- names when known; the class path below explains existing map compatibility.
---@param character WoWActorBase The actor that owns the camera and spring arm.
---@param cameraName string|nil Camera variable name configured in Actor Editor.
---@param springArmName string|nil Spring-arm variable name configured in Actor Editor.
---@return WoWCameraComponentBase|nil camera
---@return WoWSpringArmComponentBase|nil springArm
function Example.Run(character, cameraName, springArmName)
    assert(WoWClient, "Run on the client")
    if not character or not character:IsValid() then return nil, nil end

    -- import resolves a published Wrapper class to a wrapped UE class object.
    -- It does not spawn an actor, add a component, or load a Lua module.
    -- require("EnvLua.Core.WoWActor") has a different purpose: loading Lua code.
    local CameraClass = import("WoWCameraComponentBase")
    local SpringArmClass = import("WoWSpringArmComponentBase")

    ---@type WoWCameraComponentBase|nil
    local camera = cameraName and character:GetComponentByName(cameraName) or nil
    ---@type WoWSpringArmComponentBase|nil
    local springArm = springArmName and character:GetComponentByName(springArmName) or nil

    -- Preserve the map's name-first, class-fallback binding order.
    -- A class filter is the imported object, NOT the string containing its name.
    -- A preset AssetRef is a resource reference, not a component class filter.
    if not camera and CameraClass then
        camera = character:GetComponentByClass(CameraClass)
    end
    if not springArm and SpringArmClass then
        springArm = character:GetComponentByClass(SpringArmClass)
    end

    -- Import success does not mean this actor contains that component.
    -- Queries include derived classes and search this actor's owned components.
    -- With multiple matches, the first is not guaranteed to be the active camera.
    -- Named components must have the stated types; EmmyLua is not a runtime cast.
    if camera then print("Camera field of view:", camera.FieldOfView) end
    if springArm then
        print("Spring arm length:", springArm.TargetArmLength)
        print("Spring arm target rotation:", springArm:GetTargetRotation())
    end
    return camera, springArm
end

---Inspect candidates when the first class match is ambiguous.
---This enumeration extends the map's diagnostic binding flow using the current Wrapper.
---@param character WoWActorBase The actor whose components should be inspected.
---@return integer count Number of matching spring arms.
function Example.ListSpringArms(character)
    assert(WoWClient, "Run on the client")
    if not character or not character:IsValid() then return 0 end
    local SpringArmClass = import("WoWSpringArmComponentBase")
    if not SpringArmClass then return 0 end
    local components = character:GetComponentsByClass(SpringArmClass)
    if not components then return 0 end

    -- This is a wrapped UE array: Num()/Get(index), with indices starting at 0.
    -- Do not treat it as a 1-based Lua list or select an active camera by order.
    for index = 0, components:Num() - 1 do
        ---@type WoWSpringArmComponentBase
        local arm = components:Get(index)
        if arm and arm:IsValid() then
            -- GetName is the native UE object name, useful for diagnostics.
            -- It is NOT necessarily the variable name accepted by GetComponentByName.
            print("Spring arm candidate:", index, arm:GetName(), arm.TargetArmLength)
        end
    end
    return components:Num()
end

return Example
```
