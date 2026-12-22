# CreativeWorldQueryAPI

CreativeWorldQueryAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/CreativeWorldQueryAPI)

**Runtime** · Server, Client

**Group** · Scene / Environment

## GetWaterSurfaceLocation

**Runtime** · Server, Client

**Mode** · METHOD

Query water surface around a world location.

**Parameters**

- `Location` · `any` Center location in meters.
- `UpDistance` · `number` Upward query distance in meters, default 100.
- `DownDistance` · `number` Downward query distance in meters, default 100.

**Returns**

- `result` · `boolean` Whether water surface was found.
- `result` · `any` Water surface location in meters.

## LineTrace

**Runtime** · Server, Client

**Mode** · METHOD

Trace a line segment through the world.

**Parameters**

- `StartLocation` · `any` Trace start position in meters.
- `EndLocation` · `any` Trace end position in meters.
- `TraceChannel` · `number` Integer corresponding to ECollisionChannel enum (e.g. ECollisionChannel.ECC_Visibility); default 0.
- `bIgnorePawn` · `boolean` Whether to ignore pawn actors, default true.

**Returns**

- `result` · `boolean` Whether a valid blocking hit was found.
- `result` · `any` Hit location in meters.
- `result` · `any` Hit normal.
- `result` · `number` Hit distance in meters.
- `result` · `number` Hit object UUID, or 0 if no object was mapped.

## LineTraceFromPlayerView

**Runtime** · Server, Client

**Mode** · METHOD

Trace from the player's camera along the player's look direction.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to trace from. Client always uses the local player's view.
- `MaxDistance` · `number` Trace distance in meters.
- `TraceChannel` · `number` Integer corresponding to ECollisionChannel enum (e.g. ECollisionChannel.ECC_Visibility); default 0.
- `bIgnorePawn` · `boolean` Whether to ignore pawn actors, default true.

**Returns**

- `result` · `boolean` Whether a valid blocking hit was found.
- `result` · `any` Hit location in meters.
- `result` · `any` Hit normal.
- `result` · `number` Hit distance in meters.
- `result` · `number` Hit object UUID, or 0 if no object was mapped.

## VerticalLineTrace

**Runtime** · Server, Client

**Mode** · METHOD

Trace vertically around a location.

**Parameters**

- `Location` · `any` Center location in meters.
- `UpDistance` · `number` Upward distance in meters.
- `DownDistance` · `number` Downward distance in meters.
- `TraceChannel` · `number` Integer corresponding to ECollisionChannel enum (e.g. ECollisionChannel.ECC_Visibility); default 0.
- `bIgnorePawn` · `boolean` Whether to ignore pawn actors, default true.

**Returns**

- `result` · `boolean` Whether a valid blocking hit was found.
- `result` · `any` Hit location in meters.
- `result` · `any` Hit normal.
- `result` · `number` Hit distance in meters.
- `result` · `number` Hit object UUID, or 0 if no object was mapped.
