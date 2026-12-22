# GameTaskAPI

GameTaskAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/GameTaskAPI)

**Runtime** · Server

**Group** · Settlement / MVP

## AddGameTaskToPlayer

**Runtime** · Server

**Mode** · METHOD

Assign a task to a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to assign the task to.
- `TaskPresetID` · `number` The task preset ID.

## AddTaskGuidance

**Runtime** · Server

**Mode** · METHOD

Add a guidance point for a task.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to add guidance for, or nil for all players assigned this task.
- `TaskPresetID` · `number` The task preset ID.
- `GuidanceUUID` · `string` The guidance instance UUID (not an EEntityType entity).

## GetPlayerCurrentTaskStageIndex

**Runtime** · Server

**Mode** · METHOD

Get the current stage index of the task.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `TaskPresetID` · `number` The task preset ID.

**Returns**

- `result` · `number` The current stage index.
- `result` · `number` The current stage index.

## GetPlayerOngoingTaskPresets

**Runtime** · Server

**Mode** · METHOD

Get the player's active tasks.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `number[]` Array of task preset IDs.
- `result` · `number[]` Array of task preset IDs.

## GetPlayerTaskStateByPresetID

**Runtime** · Server

**Mode** · METHOD

Get the state of a specific task for the player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `TaskPresetID` · `number` The task preset ID.

**Returns**

- `result` · `Enum_TaskStatus` The task status.
- `result` · `Enum_TaskStatus` The task status.

## IssueTaskRewardToPlayer

**Runtime** · Server

**Mode** · METHOD

Award rewards for a specified task to a player without completing the task, with optional UI display for reward issuance.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to issue rewards to.
- `TaskPresetID` · `number` The task preset ID.
- `ShowRewrdUI` · `boolean` Whether to show the task reward UI.

## RemoveTaskGuidance

**Runtime** · Server

**Mode** · METHOD

Remove a task guidance point.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to remove guidance for, or nil for all players.
- `TaskPresetID` · `number` The task preset ID.
- `GuidanceUUID` · `string` The guidance instance UUID (not an EEntityType entity).

## SetPlayerTaskState

**Runtime** · Server

**Mode** · METHOD

Set player task state (Pending Accept, In Progress, Success, Fail, Pending Submit). May not always succeed.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `TaskPresetID` · `number` The task preset ID.
- `TaskStatus` · `Enum_TaskStatus` The task status.

## SetPlayerTaskTargetProcessComplete

**Runtime** · Server

**Mode** · METHOD

Set player task target process complete.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `TaskPresetID` · `number` The task preset ID.
- `ProgressIndex` · `number` The progress index.
