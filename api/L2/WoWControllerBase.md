# WoWControllerBase

Controller wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWControllerBase)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWActorBase`](WoWActorBase.md)

## Fields

### `PlayerState` · `PlayerState`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Read-only field Player State.

## GetControlRotation

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Control Rotation.

## GetPlayerPawn

**Runtime** · Server, Client

**Mode** · METHOD

Get the player pawn controlled by this controller. For a regular controller this is equivalent to K2_GetPawn.

## GetPlayerState

**Runtime** · Server, Client

**Mode** · METHOD

Get the PlayerState associated with this controller.

## IsPlayerController

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Is Player Controller.

## K2_GetPawn

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Pawn.

## LineOfSightTo

**Runtime** · Server, Client

**Mode** · METHOD

Check whether the controller's pawn can see the given actor (line-of-sight test to its center and top).

**Parameters**

- `Other` · `WoWActorBase` Target actor whose visibility is being checked.
- `ViewPoint` · `FVector|nil` Eye position to check from. Pass FVector(0,0,0) or nil to use the current view target's eye position.
- `bAlternateChecks` · `boolean|nil` Used only by AIController implementation; defaults to false.

**Returns**

- `bVisible` · `boolean` True if the controller's pawn can see Other.

## Possess

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Possess.

**Parameters**

- `InPawn` · `Pawn` Parameter In Pawn.

## SetControlRotation

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Set Control Rotation.

**Parameters**

- `NewRotation` · `FRotator` Parameter New Rotation.

## UnPossess

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Un Possess.
