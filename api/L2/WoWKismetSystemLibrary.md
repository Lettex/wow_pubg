# WoWKismetSystemLibrary

Kismet System Library API wrapper. All world-space positions, distances, and dimensions use centimeters (cm).

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWKismetSystemLibrary)

**Runtime** · Server, Client

**Group** · Utility

## BoxOverlapActors

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Box overlap query for actors with optional class filter.

**Parameters**

- `BoxPos` · `FVector` Box center position in centimeters (cm).
- `BoxExtent` · `FVector` Box extent (half size) in centimeters (cm).
- `ObjectTypes` · `table` EObjectTypeQuery list, e.g. { CollisionObjectType.WorldDynamic }.
- `ActorClassFilter` · `WoWClass|nil` Optional actor class filter.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.

**Returns**

- `bOverlapped` · `boolean` True when any actor overlaps.
- `OutActors` · `table` Overlapped actors.

## BoxOverlapComponents

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Box overlap query for primitive components with optional class filter.

**Parameters**

- `BoxPos` · `FVector` Box center position in centimeters (cm).
- `BoxExtent` · `FVector` Box extent (half size) in centimeters (cm).
- `ObjectTypes` · `table` EObjectTypeQuery list, e.g. { CollisionObjectType.WorldDynamic }.
- `ComponentClassFilter` · `WoWClass|nil` Optional primitive component class filter.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.

**Returns**

- `bOverlapped` · `boolean` True when any component overlaps.
- `OutComponents` · `table` Overlapped primitive components.

## BoxTraceMulti

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Multi box trace with an optional collision channel; defaults to channel 0 for backward compatibility.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `HalfSize` · `FVector` Distance from box center to each axis in centimeters (cm).
- `Orientation` · `FRotator` Box sweep orientation.
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.
- `TraceChannel` · `number|nil` Optional ETraceTypeQuery index, not an ECollisionChannel value. Defaults to TraceTypeQuery1 (0), mapped to Visibility in this project.

**Returns**

- `bHit` · `boolean` True when a blocking hit is found.
- `HitResults` · `table` Trace hit results sorted by distance; spatial values are in centimeters (cm).

## BoxTraceMultiForObjects

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Multi box trace for object types with default debug settings.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `HalfSize` · `FVector` Distance from box center to each axis in centimeters (cm).
- `Orientation` · `FRotator` Box sweep orientation.
- `ObjectTypes` · `table` EObjectTypeQuery list, e.g. { CollisionObjectType.WorldStatic }.
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.

**Returns**

- `bHit` · `boolean` True when a hit is found.
- `HitResults` · `table` Trace hit results sorted by distance; spatial values are in centimeters (cm).

## BoxTraceSingle

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Box trace with an optional collision channel; defaults to channel 0 for backward compatibility.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `HalfSize` · `FVector` Distance from box center to each axis in centimeters (cm).
- `Orientation` · `FRotator` Box sweep orientation.
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.
- `TraceChannel` · `number|nil` Optional ETraceTypeQuery index, not an ECollisionChannel value. Defaults to TraceTypeQuery1 (0), mapped to Visibility in this project.

**Returns**

- `bHit` · `boolean` True when a blocking hit is found.
- `HitResult` · `HitResult` Trace hit result data; spatial values are in centimeters (cm).

## BoxTraceSingleForObjects

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Box trace for object types with default debug settings.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `HalfSize` · `FVector` Distance from box center to each axis in centimeters (cm).
- `Orientation` · `FRotator` Box sweep orientation.
- `ObjectTypes` · `table` EObjectTypeQuery list, e.g. { CollisionObjectType.WorldStatic }.
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.

**Returns**

- `bHit` · `boolean` True when a hit is found.
- `HitResult` · `HitResult` Trace hit result data; spatial values are in centimeters (cm).

## CapsuleOverlapActors

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Capsule overlap query for actors with optional class filter.

**Parameters**

- `CapsulePos` · `FVector` Capsule center position in centimeters (cm).
- `Radius` · `number` Capsule radius in centimeters (cm).
- `HalfHeight` · `number` Capsule half height in centimeters (cm).
- `ObjectTypes` · `table` EObjectTypeQuery list, e.g. { CollisionObjectType.WorldDynamic }.
- `ActorClassFilter` · `WoWClass|nil` Optional actor class filter.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.

**Returns**

- `bOverlapped` · `boolean` True when any actor overlaps.
- `OutActors` · `table` Overlapped actors.

## CapsuleOverlapComponents

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Capsule overlap query for primitive components with optional class filter.

**Parameters**

- `CapsulePos` · `FVector` Capsule center position in centimeters (cm).
- `Radius` · `number` Capsule radius in centimeters (cm).
- `HalfHeight` · `number` Capsule half height in centimeters (cm).
- `ObjectTypes` · `table` EObjectTypeQuery list, e.g. { CollisionObjectType.WorldDynamic }.
- `ComponentClassFilter` · `WoWClass|nil` Optional primitive component class filter.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.

**Returns**

- `bOverlapped` · `boolean` True when any component overlaps.
- `OutComponents` · `table` Overlapped primitive components.

## CapsuleTraceMulti

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Multi capsule trace with an optional collision channel; defaults to channel 0 for backward compatibility.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `Radius` · `number` Capsule radius in centimeters (cm).
- `HalfHeight` · `number` Distance from capsule center to end-cap tip in centimeters (cm).
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.
- `TraceChannel` · `number|nil` Optional ETraceTypeQuery index, not an ECollisionChannel value. Defaults to TraceTypeQuery1 (0), mapped to Visibility in this project.

**Returns**

- `bHit` · `boolean` True when a blocking hit is found.
- `HitResults` · `table` Trace hit results sorted by distance; spatial values are in centimeters (cm).

## CapsuleTraceMultiForObjects

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Multi capsule trace for object types with default debug settings.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `Radius` · `number` Capsule radius in centimeters (cm).
- `HalfHeight` · `number` Distance from capsule center to end-cap tip in centimeters (cm).
- `ObjectTypes` · `table` EObjectTypeQuery list, e.g. { CollisionObjectType.WorldStatic }.
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.

**Returns**

- `bHit` · `boolean` True when a hit is found.
- `HitResults` · `table` Trace hit results sorted by distance; spatial values are in centimeters (cm).

## CapsuleTraceSingle

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Capsule trace with an optional collision channel; defaults to channel 0 for backward compatibility.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `Radius` · `number` Capsule radius in centimeters (cm).
- `HalfHeight` · `number` Distance from capsule center to end-cap tip in centimeters (cm).
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.
- `TraceChannel` · `number|nil` Optional ETraceTypeQuery index, not an ECollisionChannel value. Defaults to TraceTypeQuery1 (0), mapped to Visibility in this project.

**Returns**

- `bHit` · `boolean` True when a blocking hit is found.
- `HitResult` · `HitResult` Trace hit result data; spatial values are in centimeters (cm).

## CapsuleTraceSingleForObjects

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Capsule trace for object types with default debug settings.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `Radius` · `number` Capsule radius in centimeters (cm).
- `HalfHeight` · `number` Distance from capsule center to end-cap tip in centimeters (cm).
- `ObjectTypes` · `table` EObjectTypeQuery list, e.g. { CollisionObjectType.WorldStatic }.
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.

**Returns**

- `bHit` · `boolean` True when a hit is found.
- `HitResult` · `HitResult` Trace hit result data; spatial values are in centimeters (cm).

## DeprojectScreenToWorld

**Runtime** · Client

**Mode** · METHOD

**Has override**

Convert a screen-space position into a world-space ray for the local player.

**Parameters**

- `ScreenPosition` · `FVector|FVector2D` Screen-space pixel position; Z is ignored.

**Returns**

- `bSuccess` · `boolean` True when the screen position was converted successfully.
- `WorldPosition` · `FVector` World-space origin of the screen ray in centimeters (cm).
- `WorldDirection` · `FVector` Normalized world-space direction of the screen ray.

## DrawDebugArrow

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Draw a runtime debug arrow when the game was initialized in editor mode.

**Parameters**

- `Start` · `FVector` Arrow start position in centimeters (cm).
- `End` · `FVector` Arrow end position in centimeters (cm).
- `ArrowSize` · `number|nil` Arrow head size in centimeters (cm); defaults to 10 cm.
- `LineColor` · `FLinearColor|nil` Line color; defaults to white.
- `Duration` · `number|nil` Display duration in seconds; defaults to 0.
- `Thickness` · `number|nil` Line thickness; defaults to 0.

## DrawDebugBox

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Draw a runtime debug box when the game was initialized in editor mode.

**Parameters**

- `Center` · `FVector` Box center in centimeters (cm).
- `Extent` · `FVector` Box half extent in centimeters (cm).
- `LineColor` · `FLinearColor|nil` Line color; defaults to white.
- `Rotation` · `FRotator|nil` Box rotation; defaults to zero.
- `Duration` · `number|nil` Display duration in seconds; defaults to 0.
- `Thickness` · `number|nil` Line thickness; defaults to 0.

## DrawDebugCapsule

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Draw a runtime debug capsule when the game was initialized in editor mode.

**Parameters**

- `Center` · `FVector` Capsule center in centimeters (cm).
- `HalfHeight` · `number` Capsule half height in centimeters (cm).
- `Radius` · `number` Capsule radius in centimeters (cm).
- `Rotation` · `FRotator|nil` Capsule rotation; defaults to zero.
- `LineColor` · `FLinearColor|nil` Line color; defaults to white.
- `Duration` · `number|nil` Display duration in seconds; defaults to 0.
- `Thickness` · `number|nil` Line thickness; defaults to 0.

## DrawDebugLine

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Draw a runtime debug line when the game was initialized in editor mode.

**Parameters**

- `Start` · `FVector` Line start position in centimeters (cm).
- `End` · `FVector` Line end position in centimeters (cm).
- `LineColor` · `FLinearColor|nil` Line color; defaults to white.
- `Duration` · `number|nil` Display duration in seconds; defaults to 0.
- `Thickness` · `number|nil` Line thickness; defaults to 0.

## DrawDebugPoint

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Draw a runtime debug point when the game was initialized in editor mode.

**Parameters**

- `Position` · `FVector` Point position in centimeters (cm).
- `Size` · `number` Point size.
- `PointColor` · `FLinearColor|nil` Point color; defaults to white.
- `Duration` · `number|nil` Display duration in seconds; defaults to 0.

## DrawDebugSphere

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Draw a runtime debug sphere when the game was initialized in editor mode.

**Parameters**

- `Center` · `FVector` Sphere center in centimeters (cm).
- `Radius` · `number|nil` Sphere radius in centimeters (cm); defaults to 100 cm.
- `Segments` · `number|nil` Segment count; defaults to 12.
- `LineColor` · `FLinearColor|nil` Line color; defaults to white.
- `Duration` · `number|nil` Display duration in seconds; defaults to 0.
- `Thickness` · `number|nil` Line thickness; defaults to 0.

## GetDisplayName

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Display Name.

**Parameters**

- `Object` · `WOWObject` Parameter Object.

## LineTraceMulti

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Multi line trace with an optional collision channel; defaults to channel 0 for backward compatibility.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.
- `TraceChannel` · `number|nil` Optional ETraceTypeQuery index, not an ECollisionChannel value. Defaults to TraceTypeQuery1 (0), mapped to Visibility in this project.

**Returns**

- `bHit` · `boolean` True when a blocking hit is found.
- `HitResults` · `table` Trace hit results sorted by distance; spatial values are in centimeters (cm).

## LineTraceMultiForObjects

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Multi line trace for object types with default debug settings.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `ObjectTypes` · `table` EObjectTypeQuery list, e.g. { CollisionObjectType.WorldStatic }.
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.

**Returns**

- `bHit` · `boolean` True when a hit is found.
- `HitResults` · `table` Trace hit results sorted by distance; spatial values are in centimeters (cm).

## LineTraceSingle

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Line trace with an optional collision channel; defaults to channel 0 for backward compatibility.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.
- `bDrawDebug` · `boolean|nil` Draw the trace and impact point when true; defaults to false.
- `DebugDrawDuration` · `number|nil` Debug draw duration in seconds; 0 draws for one frame.
- `TraceChannel` · `number|nil` Optional ETraceTypeQuery index, not an ECollisionChannel value. Defaults to TraceTypeQuery1 (0), mapped to Visibility in this project.

**Returns**

- `bHit` · `boolean` True when a blocking hit is found.
- `HitResult` · `HitResult` Trace hit result data; spatial values are in centimeters (cm).

## LineTraceSingleForObjects

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Line trace for object types with default debug settings.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `ObjectTypes` · `table` EObjectTypeQuery list, e.g. { CollisionObjectType.WorldStatic }.
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.

**Returns**

- `bHit` · `boolean` True when a blocking hit is found.
- `HitResult` · `HitResult` Trace hit result data; spatial values are in centimeters (cm).

## SphereOverlapActors

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Sphere overlap query for actors with optional class filter.

**Parameters**

- `SpherePos` · `FVector` Sphere center position in centimeters (cm).
- `SphereRadius` · `number` Sphere radius in centimeters (cm).
- `ObjectTypes` · `table` EObjectTypeQuery list, e.g. { CollisionObjectType.WorldDynamic }.
- `ActorClassFilter` · `WoWClass|nil` Optional actor class filter.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.

**Returns**

- `bOverlapped` · `boolean` True when any actor overlaps.
- `OutActors` · `table` Overlapped actors.

## SphereOverlapComponents

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Sphere overlap query for primitive components with optional class filter.

**Parameters**

- `SpherePos` · `FVector` Sphere center position in centimeters (cm).
- `SphereRadius` · `number` Sphere radius in centimeters (cm).
- `ObjectTypes` · `table` EObjectTypeQuery list, e.g. { CollisionObjectType.WorldDynamic }.
- `ComponentClassFilter` · `WoWClass|nil` Optional primitive component class filter.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.

**Returns**

- `bOverlapped` · `boolean` True when any component overlaps.
- `OutComponents` · `table` Overlapped primitive components.

## SphereTraceMulti

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Multi sphere trace with an optional collision channel; defaults to channel 0 for backward compatibility.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `Radius` · `number` Sphere sweep radius in centimeters (cm).
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.
- `TraceChannel` · `number|nil` Optional ETraceTypeQuery index, not an ECollisionChannel value. Defaults to TraceTypeQuery1 (0), mapped to Visibility in this project.

**Returns**

- `bHit` · `boolean` True when a blocking hit is found.
- `HitResults` · `table` Trace hit results sorted by distance; spatial values are in centimeters (cm).

## SphereTraceMultiForObjects

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Multi sphere trace for object types with default debug settings.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `Radius` · `number` Sphere sweep radius in centimeters (cm).
- `ObjectTypes` · `table` EObjectTypeQuery list, e.g. { CollisionObjectType.WorldStatic }.
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.

**Returns**

- `bHit` · `boolean` True when a hit is found.
- `HitResults` · `table` Trace hit results sorted by distance; spatial values are in centimeters (cm).

## SphereTraceSingle

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Sphere trace with an optional collision channel; defaults to channel 0 for backward compatibility.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `Radius` · `number` Sphere sweep radius in centimeters (cm).
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.
- `TraceChannel` · `number|nil` Optional ETraceTypeQuery index, not an ECollisionChannel value. Defaults to TraceTypeQuery1 (0), mapped to Visibility in this project.

**Returns**

- `bHit` · `boolean` True when a blocking hit is found.
- `HitResult` · `HitResult` Trace hit result data; spatial values are in centimeters (cm).

## SphereTraceSingleForObjects

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Sphere trace for object types with default debug settings.

**Parameters**

- `Start` · `FVector` Trace start position in centimeters (cm).
- `End` · `FVector` Trace end position in centimeters (cm).
- `Radius` · `number` Sphere sweep radius in centimeters (cm).
- `ObjectTypes` · `table` EObjectTypeQuery list, e.g. { CollisionObjectType.WorldStatic }.
- `bTraceComplex` · `boolean|nil` Use complex collision when true; defaults to false.
- `ActorsToIgnore` · `table|nil` Optional actor array to ignore.

**Returns**

- `bHit` · `boolean` True when a hit is found.
- `HitResult` · `HitResult` Trace hit result data; spatial values are in centimeters (cm).

## Example

[Lua example `WoWKismetSystemLibraryExample`](../Examples/26-WoWKismetSystemLibrary.lua)

```lua
---@class WoWKismetSystemLibraryExample
local Example = {}

-- Call after a player pawn exists, as in the game-start query demonstration.
---@param pawn WoWPawnBase The player pawn to trace from and exclude.
function Example.Run(pawn)
    -- import exposes a published class/library; it does not require a Lua module.
    -- These Kismet library functions use dot calls, with no component instance.
    local Kismet = import("WoWKismetSystemLibrary")
    if not Kismet then return end
    local start = pawn:K2_GetActorLocation()
    local forward = pawn:GetActorForwardVector()
    local finish = start + forward * 2000
    local ignored = {pawn}

    -- A channel query tests how each component RESPONDS to the selected channel.
    -- This Wrapper forwards ETraceTypeQuery indices to UE Kismet.
    -- Index 0 is TraceTypeQuery1, mapped to Visibility in this project.
    -- ECollisionChannel.ECC_Visibility is 3 and is NOT the same argument.
    local visibilityTraceType = 0
    -- false selects simple collision; authored collision geometry must exist.
    local channelHit, channelResult = Kismet.LineTraceSingle(
        start, finish, false, ignored, false, 0, visibilityTraceType)

    -- An object query filters by the components' OWN object types.
    -- Do not pass ECollisionChannel values here: object-query indices differ.
    -- WorldStatic/WorldDynamic happen to match; PhysicsBody is index 3 vs channel 5.
    local objectTypes = {CollisionObjectType.WorldStatic, CollisionObjectType.WorldDynamic}
    local objectHit, objectResult = Kismet.LineTraceSingleForObjects(
        start, finish, objectTypes, false, ignored)
    -- Read impact data only on a hit; a miss does not describe a surface.
    if channelHit then print("Channel hit:", channelResult.ImpactPoint) end
    if objectHit then print("Object hit:", objectResult.ImpactPoint) end
    return channelHit, channelResult, objectHit, objectResult
end

return Example
```
