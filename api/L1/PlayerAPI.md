# PlayerAPI

PlayerAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/PlayerAPI)

**Runtime** · Server

**Group** · Player

## AddPlayerExp

**Runtime** · Server

**Mode** · METHOD

Add experience to a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `AddExp` · `number` The experience value to add.

**Returns**

- `result` · `boolean` Whether the operation was successful.

## AddPlayerHealth

**Runtime** · Server

**Mode** · METHOD

Increase the health of the specified player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The unique identifier of the player.
- `AddHealth` · `number` The health value to add.

**Returns**

- `Health` · `number` The health value after adding.

## AddPlayerLevel

**Runtime** · Server

**Mode** · METHOD

Add levels to a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `AddLevel` · `number` The number of levels to add.

**Returns**

- `result` · `boolean` Whether the operation was successful.

## AddPlayerReviveCount

**Runtime** · Server

**Mode** · METHOD

Add to the player's revival count.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `AddReviveCount` · `number` The number of revivals to add.

## ClearBuff

**Runtime** · Server

**Mode** · METHOD

Remove all buffs from the player character.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to clear buffs from.

## DeclareLocomotion

**Runtime** · Server

**Mode** · METHOD

Declare script-package locomotion slots for one DynamicHeroID. F9 reads this. No declaration means no AddItem.

**Parameters**

- `DynamicHeroID` · `number` Form id the slots belong to.
- `slots` · `table` Slot name to OfficialPresetID or CustomAssetKey. No functions.

**Returns**

- `result` · `boolean` Whether the declaration was stored.

## EnterTransform

**Runtime** · Server

**Mode** · METHOD

Occupy + ServerChooseHeroData(shell). Requires SetDynamicHero first.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to transform.
- `StateKey` · `string` Occupancy slot, default ShapeShifting.

**Returns**

- `result` · `boolean` Whether enter succeeded.

## ExitTransform

**Runtime** · Server

**Mode** · METHOD

Exit shell via ServerChooseHeroData(0). No-op if not in shell.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to revert.

**Returns**

- `result` · `boolean` Whether exit succeeded.

## GetActiveTransform

**Runtime** · Server

**Mode** · METHOD

Read current DynamicHero occupancy {StateKey, DynamicHeroID}, or nil.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `table` Occupancy table or nil.

## GetBuffLeftTime

**Runtime** · Server

**Mode** · METHOD

Get the remaining time of a player's buff.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `BuffID` · `BuffPreset` The predefined buff ID.

**Returns**

- `result` · `number|nil` The remaining time in seconds, or nil if buff not found.

## GetPlayerAvatarImageID

**Runtime** · Server

**Mode** · METHOD

Token encodes the player's UID; DS later reads PlayerState.IconURL. Returns 0 if unavailable.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose avatar token is requested.

**Returns**

- `result` · `number` AvatarImageID Opaque image token, or 0 if unavailable.

## GetPlayerCharacterVariableValue

**Runtime** · Server

**Mode** · METHOD

Get a custom player character variable value from the player's PlayerState actor.

**Parameters**

- `PlayerUUID` · `WoWPlayerStateBase` The player to query.
- `VariableName` · `string` Player character variable name.

**Returns**

- `result` · `any` The variable value, or nil if not found.

## GetPlayerDirection

**Runtime** · Server

**Mode** · METHOD

Get the player's direction.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `Vector` The player's current direction.

## GetPlayerExp

**Runtime** · Server

**Mode** · METHOD

Get the player's current experience.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `number` The player's current experience.

## GetPlayerFootLocation

**Runtime** · Server

**Mode** · METHOD

Get the player's foot location.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `Vector` The player's foot coordinates.

## GetPlayerHealth

**Runtime** · Server

**Mode** · METHOD

Get player current health

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.

## GetPlayerLevel

**Runtime** · Server

**Mode** · METHOD

Get the player's current level.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `number` The player's current level.

## GetPlayerLocation

**Runtime** · Server

**Mode** · METHOD

Get the player's location.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `Vector` The player's current location.

## GetPlayerLookDirection

**Runtime** · Server

**Mode** · METHOD

Get the player's look direction.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `Vector` The direction the player is looking at.

## GetPlayerMaxHealth

**Runtime** · Server

**Mode** · METHOD

Get player maximum health

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.

## GetPlayerOfflineTime

**Runtime** · Server

**Mode** · METHOD

Get the player's offline time.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `integer` The offline time in seconds.

## GetPlayerPawnState

**Runtime** · Server

**Mode** · METHOD

Get all pawn states the player currently has.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `Enum_UGCLuaPawnState[]` Array of current pawn states.

## GetPlayerReviveCount

**Runtime** · Server

**Mode** · METHOD

Get the player's revival count.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `number` The current revival count.

## GetPlayerRotation

**Runtime** · Server

**Mode** · METHOD

Get the player's rotation.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `Rotator` The player's current rotation.

## GetPlayerSwimSpeedMul

**Runtime** · Server

**Mode** · METHOD

Get the swim speed multiplier of a player. Only takes effect on water instance.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `number` The swim speed multiplier value.

## GetPlayerTeamID

**Runtime** · Server

**Mode** · METHOD

Get player TeamID

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `number` The player's TeamID.

## GetPlayerTeamIDAndTeamIndexFromCPP

**Runtime** · Server

**Mode** · METHOD

Get player TeamID and TeamIndex. Can use GetPlayerTeamIDAndTeamIndex directly.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `number` The player's TeamID.
- `result` · `number` The player's TeamIndex.

## GetPlayerTeamIndex

**Runtime** · Server

**Mode** · METHOD

Get player TeamIndex

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `number` The player's TeamIndex.

## GetPlayerVehicle

**Runtime** · Server

**Mode** · METHOD

Get the vehicle the player is currently on.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `WoWActorBase|nil` The vehicle, or nil if not on a vehicle.

## HasPlayerPawnState

**Runtime** · Server

**Mode** · METHOD

Check if the player is in a specific pawn state.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.
- `UGCLuaPawnState` · `Enum_UGCLuaPawnState` The state to check.

**Returns**

- `result` · `boolean` Whether the player is in that state.

## HasTransformOccupancy

**Runtime** · Server

**Mode** · METHOD

Whether the player currently occupies a DynamicHero slot.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `StateKey` · `string` Optional occupancy slot filter.

**Returns**

- `result` · `boolean` Whether occupied.

## HidePawnCharacterMesh

**Runtime** · Server

**Mode** · METHOD

Hide or restore the player Pawn's character mesh display. Does not affect child actors attached to the Pawn.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `bHidden` · `boolean` true to hide, false to restore.

**Returns**

- `result` · `boolean` Whether the operation was successful.

## IsPawnCharacterMeshHidden

**Runtime** · Server

**Mode** · METHOD

Query whether the player Pawn's character mesh is currently hidden.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `boolean` Whether the character mesh is hidden.

## IsPlayerAlive

**Runtime** · Server

**Mode** · METHOD

Check if the player is alive.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.

**Returns**

- `result` · `boolean` Whether the player is alive.

## IsPlayerDead

**Runtime** · Server

**Mode** · METHOD

Check if the player is dead.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.

**Returns**

- `result` · `boolean` Whether the player is dead.

## IsPlayerOnVehicle

**Runtime** · Server

**Mode** · METHOD

Check if the player is on a vehicle.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.

**Returns**

- `result` · `boolean` Whether the player is on a vehicle.

## LaunchCharacter

**Runtime** · Server

**Mode** · METHOD

Launch the player character into flying state.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to launch.
- `LaunchVelocity` · `Vector` Launch velocity vector (m/s).

**Returns**

- `result` · `boolean` Whether the launch was successful.

## RegisterDynamicHero

**Runtime** · Server

**Mode** · METHOD

Register a match-unique DynamicHero transform-data entry. Does not transform any player.

**Parameters**

- `DynamicHeroID` · `number` Unique in-match form id (not HeroID.DynamicTransform).
- `MeshKey` · `string` Official mesh path or CustomAssetKey.
- `SkeletonType` · `number` Skeleton tag matching bound SKM/AnimList.
- `CustomAnimBPID` · `number` 0 means the script-package TransformLocomotion graph. Omitted is the same as 0. A value >0 is a map or official graph id (100001 is not transform locomotion).

**Returns**

- `result` · `boolean`

## ResetAllPlayer

**Runtime** · Server

**Mode** · METHOD

Reset all players

**Parameters**

- `bKeepItems` · `Whether` Whether to keep items
- `bKeepBuffAndSkills` · `Whether` Whether to keep skills and buffs
- `bResetOnStartPosition` · `Whether` Whether to return to spawn point

## Revive

**Runtime** · Server

**Mode** · METHOD

Revive a player. Only takes effect when the revive type is UGCLuaCodeCustomRevive or PersonalRevive.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to revive.
- `bSkipReviveTime` · `boolean` Whether to skip the respawn time wait.

## SetDynamicHero

**Runtime** · Server

**Mode** · METHOD

Bind a player to a registered DynamicHeroID (replicates; does not enter shell unless already in).

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to bind.
- `DynamicHeroID` · `number` Registered form id.

**Returns**

- `result` · `boolean` Whether the bind succeeded.

## SetPlayerBirthLocation

**Runtime** · Server

**Mode** · METHOD

Set the player's birth location. Location setting priority is higher than gameplay device.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `BirthLocation` · `Vector` Spawn location coordinates.

## SetPlayerCharacterVariableValue

**Runtime** · Server

**Mode** · METHOD

Set a custom player character variable value on the player's PlayerState actor.

**Parameters**

- `PlayerUUID` · `WoWPlayerStateBase` The player to set.
- `VariableName` · `string` Player character variable name.
- `NewValue` · `any` New variable value.

**Returns**

- `result` · `boolean` Whether the value was written.

## SetPlayerDirection

**Runtime** · Server

**Mode** · METHOD

Set the player's direction.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `Direction` · `Vector` The direction to set.

## SetPlayerHealth

**Runtime** · Server

**Mode** · METHOD

Set player health

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` Player to set
- `PlayerMaxHealth` · `number` Health value

## SetPlayerMaxHealth

**Runtime** · Server

**Mode** · METHOD

Set the maximum health of a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `PlayerMaxHealth` · `number` The health value to set.

**Returns**

- `bFlag` · `boolean` Whether the setting was successful.
- `MaxHealth` · `number` The set health value.

## SetPlayerReviveCount

**Runtime** · Server

**Mode** · METHOD

Set the player's revival count.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `ReviveCount` · `number` The number of revivals to set.

## SetPlayerReviveLocation

**Runtime** · Server

**Mode** · METHOD

Set the player's respawn location. Location setting priority is higher than gameplay device.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `ReviveLocation` · `Vector` Revival location coordinates.

## SetPlayerReviveTime

**Runtime** · Server

**Mode** · METHOD

Set the player's revive time. Will override game parameter designer settings.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `ReviveTime` · `number` The revive time in seconds.

## SetPlayerRotation

**Runtime** · Server

**Mode** · METHOD

Set the player's rotation.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `Rotation` · `Rotator` The desired rotation of the player.

## SetPlayerSpeedMul

**Runtime** · Server

**Mode** · METHOD

Set the speed multiplier of a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `SpeedMul` · `number` The speed multiplier value.

**Returns**

- `result` · `boolean` Whether the setting was successful.

## SetPlayerSwimSpeedMul

**Runtime** · Server

**Mode** · METHOD

Set the swim speed multiplier of a player. Only takes effect on water instance.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `SwimSpeedMul` · `number` The swim speed multiplier value, range [0.1, 5].

**Returns**

- `result` · `boolean` Whether the setting was successful.

## SetPlayerTeamID

**Runtime** · Server

**Mode** · METHOD

Modify the player's team.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `NewTeamID` · `number` The TeamID to assign.

**Returns**

- `result` · `boolean` Whether the setting was successful.

## SetTransDuckSkin

**Runtime** · Server

**Mode** · METHOD

Set TransDuck appearance. If not a duck: grant transform skill 1014710 (skip if owned) and set default skin for next transform. If already a duck: apply skin immediately.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `SkinPresetValue` · `TransDuckSkin` TransDuck skin preset value 1-9.

**Returns**

- `result` · `boolean` Whether the operation was successful.
- `result` · `boolean` Whether the operation was successful.

## TeleportPawn

**Runtime** · Server

**Mode** · METHOD

Teleport the player to a specified coordinate.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to teleport.
- `SetToLocation` · `Vector` The coordinate to teleport to.

**Returns**

- `result` · `boolean` Whether the teleport was successful.
