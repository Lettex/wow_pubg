# WoWAIControllerBase

WoW AIController wrapper - AIController-specific information.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWAIControllerBase)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWControllerBase`](WoWControllerBase.md)

## Fields

### `LastPerceptionActors` · `WoWActor[]`

**Runtime** · Server

**Mode** · READ_ONLY

Read-only. Snapshot of all actors currently perceived by this AI (any configured sense). Returns an empty table when no perception component exists.

**Getter implementation**

`GetLastPerceptionActors`

### `OnTargetPerceptionUpdated` · `delegate`

**Runtime** · Server

**Mode** · READ_ONLY

Delegate Params(Actor:WoWActor, Stimulus:FAIStimulus) Broadcast when a single target's perception state changes; fires before OnPerceptionUpdated.

## ClearFocus

**Runtime** · Server

**Mode** · METHOD

**Has override**

Clear the focus actor and the focal point of this AI controller. Server-only.

## GetFocalPoint

**Runtime** · Server

**Mode** · METHOD

Get the final world-space position that this AI controller is looking at. Server-only.

**Returns**

- `result` · `FVector` Current focal point in world space.

## GetFocusActor

**Runtime** · Server

**Mode** · METHOD

Get the actor currently being focused on by this AI controller. Server-only.

**Returns**

- `result` · `WoWActorBase|nil` Focused actor, or nil if none.

## GetIsMoving

**Runtime** · Server

**Mode** · METHOD

**Has override**

Check whether this AI Controller is currently following a path. Server-only. Returns false when the underlying controller does not expose IsMoving.

**Returns**

- `result` · `boolean` True if the AI is currently moving along a path.

## GetMoveStatus

**Runtime** · Server

**Mode** · METHOD

Get the current path following status of this AI Controller. Server-only.

**Returns**

- `result` · `Enum_PathFollowingStatus` Current path following status. One of: Idle, Waiting, Paused, Moving.

## GetPerceptionConfig

**Runtime** · Server

**Mode** · METHOD

**Has override**

Read back the current sight sense configuration. Requires UAIPerceptionComponent with sight sense configured. Server-only.

**Returns**

- `OutConfig` · `FActorEditorAISightConfig` Snapshot of the current sight sense configuration (valid only when the first return is true).

## HasActiveStimulus

**Runtime** · Server

**Mode** · METHOD

Check whether the given actor currently has an active perception stimulus (successful, not expired, within MaxActiveAge) from any configured sense on this controller. Server-only.

**Parameters**

- `Target` · `WoWActor` Actor to test.

**Returns**

- `result` · `boolean` True if the actor is currently perceived; false otherwise or when preconditions are not met.

## HasReachedActor

**Runtime** · Server

**Mode** · METHOD

Check whether the AI has reached the target actor within the given radius. Server-only.

**Parameters**

- `Target` · `WoWActor` Target actor to test.
- `Radius` · `number` Reach test radius.
- `IsNavigationDistance` · `boolean` True: use navigation distance; false: use straight-line distance.

**Returns**

- `result` · `boolean` True if the target actor has been reached.

## HasReachedLocation

**Runtime** · Server

**Mode** · METHOD

Check whether the AI has reached the target location within the given radius. Server-only.

**Parameters**

- `Location` · `FVector` Target world location to test.
- `Radius` · `number` Reach test radius.
- `IsNavigationDistance` · `boolean` True: use navigation distance; false: use straight-line distance.

**Returns**

- `result` · `boolean` True if the target location has been reached.

## MoveToActor

**Runtime** · Server

**Mode** · METHOD

Make the AI move toward the specified goal actor (destination is continuously updated). Aborts any active path following. Server-only.

**Parameters**

- `Goal` · `WoWActor` Target actor to move toward.
- `AcceptanceRadius` · `number` Finish move if the pawn gets within this radius of the goal. Pass -1 to use the default acceptance radius.
- `bStopOnOverlap` · `boolean` If true, the pawn's own radius is added to AcceptanceRadius.
- `bUsePathfinding` · `boolean` If true, use navigation data to calculate the path; otherwise move in a straight line.
- `bCanStrafe` · `boolean` Sets the focus related flag bAllowStrafe on the controller.
- `FilterClass` · `WoWNavigationQueryFilter` Navigation query filter class for pathfinding adjustments. Pass nil to use the default navigation filter class.
- `bAllowPartialPath` · `boolean` If true, allow using an incomplete path when the goal cannot be reached.

**Returns**

- `result` · `Enum_PathFollowingRequestResult` Move request result. One of: Failed, AlreadyAtGoal, RequestSuccessful.

## MoveToLocation

**Runtime** · Server

**Mode** · METHOD

Make the AI move toward the specified destination location. Aborts any active path following. Server-only.

**Parameters**

- `Dest` · `FVector` Destination world location to move toward.
- `AcceptanceRadius` · `number` Finish move if the pawn gets within this radius of the destination. Pass -1 to use the default acceptance radius.
- `bStopOnOverlap` · `boolean` If true, the pawn's own radius is added to AcceptanceRadius.
- `bUsePathfinding` · `boolean` If true, use navigation data to calculate the path; otherwise move in a straight line.
- `bProjectDestinationToNavigation` · `boolean` If true, project the destination onto navigation data before using it.
- `bCanStrafe` · `boolean` Sets the focus related flag bAllowStrafe on the controller.
- `FilterClass` · `WoWNavigationQueryFilter` Navigation query filter class for pathfinding adjustments. Pass nil to use the default navigation filter class.
- `bAllowPartialPath` · `boolean` If true, allow using an incomplete path when the destination cannot be reached.

**Returns**

- `result` · `Enum_PathFollowingRequestResult` Move request result. One of: Failed, AlreadyAtGoal, RequestSuccessful.

## SetFocalPoint

**Runtime** · Server

**Mode** · METHOD

**Has override**

Set the world-space position that the AI controller should look at. Server-only.

**Parameters**

- `FP` · `FVector` Target focal point in world space.

## SetFocus

**Runtime** · Server

**Mode** · METHOD

**Has override**

Set the focus actor for this AI controller; the focal point is derived from it. Server-only.

**Parameters**

- `NewFocus` · `WoWActorBase` Actor to focus on.

## SetPerceptionConfig

**Runtime** · Server

**Mode** · METHOD

Apply new sight sense configuration and request an immediate stimuli listener update. Requires UAIPerceptionComponent with sight sense configured; does NOT create the sense (use SetupAIPerception for that). Server-only.

**Parameters**

- `InConfig` · `FActorEditorAISightConfig` New sight sense configuration to apply.

**Returns**

- `result` · `boolean` True on success; false if perception component or sight sense is missing.

## SetPerceptionEnabled

**Runtime** · Server

**Mode** · METHOD

Enable or disable the sight sense. Requires UAIPerceptionComponent and a pre-configured sight sense (via SetupAIPerception). Server-only.

**Parameters**

- `bEnabled` · `boolean` True to enable sight; false to disable.

**Returns**

- `result` · `boolean` True on success; false if perception component or sight sense is missing.

## StopMovement

**Runtime** · Server

**Mode** · METHOD

Abort the move that this AI Controller is currently performing. Server-only.
