# CreativeGameAPI

CreativeGameAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/CreativeGameAPI)

**Runtime** · Server, Client

**Group** · Global / Game

## AddComponent

**Runtime** · Server, Client

**Mode** · METHOD

Add a component to an existing actor by ComponentID.

**Parameters**

- `ActorObject` · `WoWObjectBase` The target actor to add the component to.
- `ComponentID` · `ComponentPreset` Component ID from CreativeActorEditorDefine.Enum_ComponentID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `ComponentName` · `string|nil` Optional custom name for the component.
- `overrideLuaFile` · `string|nil` Optional Lua file path to override the default one.
- `AttachedComponentName` · `string|nil` Optional parent component name to attach to (defaults to actor's RootComponent if nil).
- `ParentSocketName` · `string|nil` Optional socket/bone name on the parent component to attach to.

**Returns**

- `result` · `WoWObjectBase|nil` Save the returned Component reference for direct calls and RemoveComponent.
- `result` · `WoWObjectBase|nil` The created component, or nil on failure.

## AddDropGroup

**Runtime** · Server

**Mode** · METHOD

Add a drop group to a pawn.

**Parameters**

- `UObject` · `WoWObjectBase` The pawn to modify.
- `GroupID` · `DropGroupPreset` The drop group ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)

## AddDropGroupArray

**Runtime** · Server

**Mode** · METHOD

Add an array of drop groups to a pawn.

**Parameters**

- `UObject` · `WoWObjectBase` The pawn to modify.
- `GroupIDArray` · `table` Array of drop group IDs. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)

## AddDropItem

**Runtime** · Server

**Mode** · METHOD

Add extra drop items to a pawn.

**Parameters**

- `UObject` · `WoWObjectBase` The pawn to add drop items to.
- `DropItemID` · `ItemPreset` The drop item ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `DropItemCount` · `number` The number of items to drop (1~9999).

## AddForbiddenState

**Runtime** · Server

**Mode** · METHOD

Add a forbidden state to a pawn.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The object to add the forbidden state to.
- `ForbiddenState` · `Enum_ForbiddenPawnState` The forbidden state to add.

## AddImpulse

**Runtime** · Server, Client

**Mode** · METHOD

Apply an impulse to a pawn.

**Parameters**

- `PawnObject` · `WoWObjectBase` The pawn to apply impulse to.
- `Impulse` · `FVector` The impulse vector.

## BroadcastSignal

**Runtime** · Server

**Mode** · METHOD

Broadcast a signal.

**Parameters**

- `SignalName` · `string` The signal name.

## BroadcastSignalWithPlayer

**Runtime** · Server

**Mode** · METHOD

Broadcast a signal with player context.

**Parameters**

- `SignalName` · `string` The signal name.
- `PlayerState` · `WoWPlayerStateBase` The player associated with the signal.

## CreateActor

**Runtime** · Server, Client

**Mode** · METHOD

Create a custom actor by ActorID with optional transform parameters.

**Parameters**

- `ActorID` · `ActorPreset` Actor ID from ActorConfig. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `Location` · `FVector|nil` Spawn location in meters.
- `Rotation` · `FRotator|nil` Spawn rotation.
- `Scale` · `FVector|nil` Spawn scale.
- `overrideLuaFile` · `string|nil` Optional Lua file path to override the default one.

**Returns**

- `result` · `WoWObjectBase|nil` Save the returned Actor reference for AddComponent and DestroyActor.
- `result` · `WoWObjectBase|nil` The spawned actor, or nil on failure.

## CreateBoxActor

**Runtime** · Server, Client

**Mode** · METHOD

Create a visible box with box collision, managed like CreateActor and removed when returning to editor.

**Parameters**

- `Location` · `FVector|nil` Center location in meters; defaults to the origin.
- `Rotation` · `FRotator|nil` Rotation; defaults to zero.
- `Size` · `FVector|nil` Full dimensions in meters; each axis must be positive. Defaults to (1, 1, 1).

**Returns**

- `result` · `WoWObjectBase|nil` The created Actor; release with DestroyActor, or nil on failure.
- `result` · `WoWObjectBase|nil` The created Actor; release with DestroyActor, or nil on failure.

## CreateCapsuleActor

**Runtime** · Server, Client

**Mode** · METHOD

Create a visible capsule with capsule collision, managed like CreateActor and removed when returning to editor.

**Parameters**

- `Location` · `FVector|nil` Center location in meters; defaults to the origin.
- `Rotation` · `FRotator|nil` Rotation; defaults to zero.
- `Radius` · `number|nil` Positive radius in meters; defaults to 0.5.
- `HalfHeight` · `number|nil` Half of the total height including the round ends, in meters; must be at least Radius. Defaults to 1.

**Returns**

- `result` · `WoWObjectBase|nil` The created Actor; release with DestroyActor, or nil on failure.
- `result` · `WoWObjectBase|nil` The created Actor; release with DestroyActor, or nil on failure.

## CreateSphereActor

**Runtime** · Server, Client

**Mode** · METHOD

Create a visible sphere with sphere collision, managed like CreateActor and removed when returning to editor.

**Parameters**

- `Location` · `FVector|nil` Center location in meters; defaults to the origin.
- `Radius` · `number|nil` Positive radius in meters; defaults to 0.5.

**Returns**

- `result` · `WoWObjectBase|nil` The created Actor; release with DestroyActor, or nil on failure.
- `result` · `WoWObjectBase|nil` The created Actor; release with DestroyActor, or nil on failure.

## DamageTarget

**Runtime** · Server

**Mode** · METHOD

Deal damage to a player.

**Parameters**

- `TakePlayerState` · `WoWPlayerStateBase` The player who takes damage.
- `nDamage` · `number` The damage amount.
- `DamageActorObject` · `WoWObjectBase` The actor causing damage.
- `DamageType` · `Enum_UGCLuaDamageType` The damage type.

## DamageTargetsInRectangle

**Runtime** · Server

**Mode** · METHOD

Inflict damage on all player characters, armed AI characters, and monster characters within a rectangular area.

**Parameters**

- `DamagePlayerState` · `WoWPlayerStateBase` The damage dealer.
- `RectangleCenter` · `FVector` The center of the rectangle, in meters.
- `RectangleX` · `number` The X half extent of the rectangle, in meters.
- `RectangleY` · `number` The Y half extent of the rectangle, in meters.
- `RectangleZ` · `number` The Z half extent of the rectangle, in meters.
- `nDamage` · `number` The damage amount.
- `DamageType` · `Enum_UGCLuaDamageType` The damage type.
- `bUseTrace` · `boolean` Whether to use trace for damage detection.

## DamageTargetsInSphere

**Runtime** · Server

**Mode** · METHOD

Inflict damage on all player characters, armed AI characters, and monster characters within a spherical area.

**Parameters**

- `DamagePlayerState` · `WoWPlayerStateBase` The damage dealer.
- `SphereCenter` · `FVector` The center of the sphere, in meters.
- `SphereRadius` · `number` The radius of the sphere, in meters.
- `nDamage` · `number` The damage value.
- `DamageType` · `Enum_UGCLuaDamageType` The damage type.
- `bUseTrace` · `boolean` Whether to use trace for damage detection.

## DestroyActor

**Runtime** · Server, Client

**Mode** · METHOD

Destroy an actor that was created by CreateActor, CreateBoxActor, CreateCapsuleActor or CreateSphereActor.

**Parameters**

- `ActorObject` · `WoWObjectBase` The actor to destroy.

**Returns**

- `result` · `boolean` Whether destruction succeeded.
- `result` · `boolean` Whether the actor was successfully destroyed.

## GetAllAlivePlayers

**Runtime** · Server

**Mode** · METHOD

Get all alive players, excluding AI.

**Parameters**

- `TeamID` · `number` The TeamID to filter by, 0 or nil means all teams.

**Returns**

- `result` · `WoWPlayerStateBase[]` Array of alive players.

## GetAllPlayerBySkill

**Runtime** · Server

**Mode** · METHOD

Get all players who have the specified Skill.

**Parameters**

- `SkillID` · `SkillPreset` Skill ID.

**Returns**

- `result` · `WoWPlayerStateBase[]` Array of players with the specified Skill.

## GetAllPlayers

**Runtime** · Server, Client

**Mode** · METHOD

Get all players.

**Parameters**

- `TeamID` · `number` The TeamID to filter by, 0 or nil means all teams.
- `FilterNonPlayable` · `boolean` Whether to filter players who cannot continue playing.

**Returns**

- `result` · `WoWPlayerStateBase[]` Lua table of PlayerStates.
- `result` · `WoWPlayerStateBase[]` Array of players.

## GetAllPlayersByBuff

**Runtime** · Server

**Mode** · METHOD

Get all players who have the specified Buff.

**Parameters**

- `BuffID` · `BuffPreset` Buff configuration ID.

**Returns**

- `result` · `WoWPlayerStateBase[]` Array of players with the specified Buff.

## GetCurrentServerTime

**Runtime** · Server, Client

**Mode** · METHOD

Get server current time.

**Returns**

- `result` · `number` Current server time.
- `result` · `number` Timestamp of server current time in seconds since January 1, 1970 00:00:00.

## GetEnterPlayProcessPassedSeconds

**Runtime** · Server, Client

**Mode** · METHOD

Get current game time.

**Returns**

- `result` · `number` Time elapsed since UGC game initialization, or 0 if the current phase has not started counting.
- `result` · `number` Time elapsed since UGC game initialization, or 0 if the current phase has not started counting.

## GetGlobalCustomParameterStruct

**Runtime** · Server

**Mode** · METHOD

Get a field value from a global struct custom parameter.

**Parameters**

- `CustomParameterID` · `number` The ID of the struct custom parameter.
- `FieldName` · `string` The selected struct field in StructName.FieldName form.

**Returns**

- `result` · `any|nil` Field value, or nil if unavailable
- `result` · `any|nil` The field value, or nil if not found.

## GetGlobalCustomParameterValue

**Runtime** · Server

**Mode** · METHOD

Get the value of a global custom parameter.

**Parameters**

- `CustomParameterID` · `number` The ID of the custom parameter.

**Returns**

- `result` · `number|nil` The custom parameter value, or nil if not found.

## GetJumpZRatio

**Runtime** · Server, Client

**Mode** · METHOD

Get the jump height ratio of a pawn.

**Parameters**

- `UObject` · `WoWObjectBase` The pawn to query.

**Returns**

- `result` · `number` Current jump-height ratio.
- `result` · `number` The jump height ratio.

## GetMoveSpeedRatio

**Runtime** · Server, Client

**Mode** · METHOD

Get the movement speed ratio of a pawn.

**Parameters**

- `UObject` · `WoWObjectBase` The pawn to query.

**Returns**

- `result` · `number` Current movement-speed ratio.
- `result` · `number` The speed ratio.

## GetPawnScale

**Runtime** · Server, Client

**Mode** · METHOD

Get the scale of a pawn.

**Parameters**

- `PawnObject` · `WoWObjectBase` The pawn to query.

**Returns**

- `result` · `number` Current Pawn scale.
- `result` · `number` The pawn scale value.

## GetPlayerByTeamIDAndTeamIndex

**Runtime** · Server, Client

**Mode** · METHOD

Get a player by TeamID and TeamIndex.

**Parameters**

- `TeamID` · `number` The TeamID to filter by.
- `TeamIndex` · `number` The index of the player within the team.
- `FilterNonPlayable` · `boolean` Whether to filter players who cannot continue playing.

**Returns**

- `result` · `WoWPlayerStateBase|nil` The matching PlayerState, or nil.
- `result` · `WoWPlayerStateBase|int` The player, or 0 if not found.

## GetPlayerCustomParameterStruct

**Runtime** · Server

**Mode** · METHOD

Get a field value from a player's struct custom parameter.

**Parameters**

- `CustomParameterID` · `number` The ID of the struct custom parameter.
- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `FieldName` · `string` The selected struct field in StructName.FieldName form.

**Returns**

- `result` · `any|nil` Field value, or nil if unavailable
- `result` · `any|nil` The field value, or nil if not found.

## GetPlayerCustomParameterValue

**Runtime** · Server

**Mode** · METHOD

Get the value of a player's custom parameter.

**Parameters**

- `CustomParameterID` · `number` The ID of the custom parameter.
- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `number|nil` The custom parameter value, or nil if not found.

## GetPlayersInRectangle

**Runtime** · Server, Client

**Mode** · METHOD

Get all players in an axis-aligned box. RectangleX/Y/Z are full dimensions in meters; each axis extends half that distance from RectangleCenter. Client requires FilterNonPlayable=false. Example: CreativeGameAPI:GetPlayersInRectangle(Center, 10, 10, 10, 0, false).

**Parameters**

- `RectangleCenter` · `FVector` The center of the rectangle, in meters.
- `RectangleX` · `number` The full size of the box along the X axis, in meters.
- `RectangleY` · `number` The full size of the box along the Y axis, in meters.
- `RectangleZ` · `number` The full size of the box along the Z axis, in meters.
- `TeamID` · `number` Team ID to filter, 0 means all teams.
- `FilterNonPlayable` · `boolean` Whether to filter players who cannot continue playing.

**Returns**

- `result` · `WoWPlayerStateBase[]` Array of players.

## GetPlayersInSphere

**Runtime** · Server, Client

**Mode** · METHOD

Get all players in a spherical area. Center and radius are in meters. Client supports spatial/team filtering, but FilterNonPlayable must remain false. Example: CreativeGameAPI:GetPlayersInSphere(Center, 10, 0, false).

**Parameters**

- `SphereCenter` · `FVector` The center of the sphere, in meters.
- `SphereRadius` · `number` The radius of the sphere, in meters.
- `TeamID` · `number` Team ID to filter, 0 means all teams.
- `FilterNonPlayable` · `boolean` Whether to filter players who cannot continue playing.

**Returns**

- `result` · `WoWPlayerStateBase[]` Array of players.

## GetServerStartTime

**Runtime** · Server, Client

**Mode** · METHOD

Get server start time.

**Returns**

- `result` · `number` Timestamp of server startup time.
- `result` · `number` Timestamp of server startup time.

## GetTargetEnemyActor

**Runtime** · Server

**Mode** · METHOD

Get the target enemy actor of a pawn.

**Parameters**

- `PawnObject` · `WoWObjectBase` The pawn to query.

**Returns**

- `result` · `WoWCharacterBase|int` The target enemy, or 0 if none.

## GetWorldBBoxInMeter

**Runtime** · Server, Client

**Mode** · METHOD

Get the world bounding box center and half extent, in meters.

**Returns**

- `result` · `FVector` World bounding-box center in meters.
- `result` · `FVector` World bounding-box half extent in meters.
- `result` · `FVector` The world bounding box center, in meters.
- `result` · `FVector` The world bounding box half extent, in meters.

## GetWorldBBoxInternal

**Runtime** · Server, Client

**Mode** · METHOD

Get the world bounding box center and half extent, in meters.

**Returns**

- `result` · `FVector` The world bounding box center, in meters.
- `result` · `FVector` The world bounding box half extent, in meters.

## IsLoadingFinished

**Runtime** · Client

**Mode** · METHOD

[Client Only] Check whether the client Loading screen has finished. Editor mode always returns true because it does not dispatch the Loading-finished event and does not require an EditMainUI fallback event.

**Returns**

- `result` · `boolean` Whether Loading has finished.
- `result` · `boolean` Whether Loading has finished.

## KillPlayer

**Runtime** · Server

**Mode** · METHOD

Deal 99999 damage to a specified player, with the damage source being the poison zone.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to kill.
- `DamageCauserObject` · `WoWObjectBase` The damage causer.

## MoveTeamToAnother

**Runtime** · Server

**Mode** · METHOD

Transfers all players in this team to another team.

**Parameters**

- `OldTeamID` · `number` Team ID to move from.
- `NewTeamID` · `number` Team ID to move to.

## PawnFaceTo

**Runtime** · Server, Client

**Mode** · METHOD

Set the facing direction of a pawn.

**Parameters**

- `PawnObject` · `WoWObjectBase` The pawn to rotate.
- `Direction` · `FVector` The direction vector to face.

## PawnJump

**Runtime** · Server, Client

**Mode** · METHOD

Make a pawn jump.

**Parameters**

- `PawnObject` · `WoWObjectBase` The pawn to make jump.

## PawnJumpZRatio

**Runtime** · Server

**Mode** · METHOD

Set the jump height ratio of a pawn.

**Parameters**

- `PawnObject` · `WoWObjectBase` The pawn to modify.
- `Z` · `number` The jump height ratio multiplier.

## PostCustomEvent

**Runtime** · Server, Client

**Mode** · METHOD

Post a custom event by name.

**Parameters**

- `CustomEventName` · `string` The name of the custom event.

## RemoveComponent

**Runtime** · Server, Client

**Mode** · METHOD

Remove a component from its owning actor.

**Parameters**

- `ComponentObject` · `WoWObjectBase` The component to remove.

**Returns**

- `result` · `boolean` Whether removal succeeded.
- `result` · `boolean` Whether the component was successfully removed.

## RemoveDropGroup

**Runtime** · Server

**Mode** · METHOD

Remove a drop group from a pawn.

**Parameters**

- `UObject` · `WoWObjectBase` The pawn to modify.
- `GroupID` · `DropGroupPreset` The drop group ID.

## RemoveDropGroupArray

**Runtime** · Server

**Mode** · METHOD

Remove an array of drop groups from a pawn.

**Parameters**

- `UObject` · `WoWObjectBase` The pawn to modify.
- `GroupIDArray` · `table` Array of drop group IDs.

## RemoveForbiddenState

**Runtime** · Server

**Mode** · METHOD

Remove a forbidden state from a pawn.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The object to remove the forbidden state from.
- `ForbiddenState` · `Enum_ForbiddenPawnState` The forbidden state to remove.

## SetCharacterCustomInstigator

**Runtime** · Server

**Mode** · METHOD

Set the custom instigator for a character.

**Parameters**

- `CharacterObject` · `WoWObjectBase` The character to modify.
- `InstigatorObject` · `WoWObjectBase` The instigator to set.

## SetGlobalCustomParameterStruct

**Runtime** · Server

**Mode** · METHOD

Set a field value on a global struct custom parameter.

**Parameters**

- `CustomParameterID` · `number` The ID of the struct custom parameter.
- `FieldName` · `string` The selected struct field in StructName.FieldName form.
- `NewValue` · `any` The new field value.

## SetGlobalCustomParameterValue

**Runtime** · Server

**Mode** · METHOD

Set the value of a global custom parameter.

**Parameters**

- `CustomParameterID` · `number` The ID of the custom parameter.
- `NewValue` · `number` The new value.

## SetPlayerCustomParameterStruct

**Runtime** · Server

**Mode** · METHOD

Set a field value on a player's struct custom parameter.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to modify.
- `CustomParameterID` · `number` The ID of the struct custom parameter.
- `FieldName` · `string` The selected struct field in StructName.FieldName form.
- `NewValue` · `any` The new field value.

## SetPlayerCustomParameterValue

**Runtime** · Server

**Mode** · METHOD

Set the value of a player's custom parameter.

**Parameters**

- `CustomParameterID` · `number` The ID of the custom parameter.
- `PlayerState` · `WoWPlayerStateBase` The player to modify.
- `NewValue` · `number` The new value.

## TrackOutline

**Runtime** · Server, Client

**Mode** · METHOD

Enable or disable a character silhouette outline that remains visible through walls (player / monster / armed AI).

**Parameters**

- `PawnObject` · `WoWObjectBase` The character to highlight.
- `bEnable` · `boolean` Whether outline see-through is enabled. Default true.

**Returns**

- `result` · `boolean` Whether the operation was accepted.
