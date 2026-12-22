# WoWPawnMovementComponentBase

UE PawnMovementComponent wrapper for low-level world-space movement input accumulation and consumption.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWPawnMovementComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWNavMovementComponentBase`](WoWNavMovementComponentBase.md)

## AddInputVector

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

**Has override**

[Deprecated for PUBG Mobile UGC] Add a world-space vector to the owning Pawn's accumulated UE movement input. This queues input for a movement update; it does not directly set velocity or move the Pawn. This wrapper clamps each vector component to [0, 5000] (negative components become zero) and always passes bForce=false, so the owning Pawn's IsMoveInputIgnored() is respected. No input is added without a Pawn owner. For player movement input, use WoWClassicPlayerControllerBase:MoveForward, MoveRight or MoveUp on client.

**Parameters**

- `WorldVector` · `FVector` World-space direction scaled by input strength, usually with magnitude between 0 and 1; not a velocity or displacement. This wrapper modifies the supplied vector in place by clamping X/Y/Z individually to [0, 5000].

## ConsumeInputVector

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Return the owning Pawn's pending UE movement input, save it as the last input vector, and reset pending input to zero. This is normally performed by the Pawn or movement component during a movement update; calling it early can remove input before movement processes it. For submitting player movement input, use WoWClassicPlayerControllerBase:MoveForward, MoveRight or MoveUp on client.

**Returns**

- `InputVector` · `FVector` World-space input vector consumed by this call; zero when there is no Pawn owner or no pending input.

## GetLastInputVector

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Read the owning Pawn's UE movement input saved by the most recent ConsumeInputVector() call. This is the last consumed world-space input, not current velocity or newly accumulated input. For submitting player movement input, use WoWClassicPlayerControllerBase:MoveForward, MoveRight or MoveUp on client.

**Returns**

- `InputVector` · `FVector` Last consumed world-space input vector; zero when there is no Pawn owner.

## GetPawnOwner

**Runtime** · Server, Client

**Mode** · METHOD

Return the Pawn that owns this UE movement component's UpdatedComponent.

**Returns**

- `PawnOwner` · `WoWPawnBase` Owning Pawn, or nil when no Pawn owner is assigned.

## GetPendingInputVector

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Read the owning Pawn's accumulated UE movement input in world space without clearing it. This is input awaiting consumption, not the Pawn's velocity. For submitting player movement input, use WoWClassicPlayerControllerBase:MoveForward, MoveRight or MoveUp on client.

**Returns**

- `InputVector` · `FVector` Pending world-space input vector; zero when there is no Pawn owner or no pending input.

## IsMoveInputIgnored

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Query the UE movement-input ignore state. Returns true when UpdatedComponent or Pawn owner is missing; otherwise delegates to the owning Pawn's IsMoveInputIgnored(). This does not determine whether the Pawn can actually move. For submitting player movement input, use WoWClassicPlayerControllerBase:MoveForward, MoveRight or MoveUp on client.

**Returns**

- `bIgnored` · `boolean` Whether movement input is ignored according to the component/owning Pawn state.
