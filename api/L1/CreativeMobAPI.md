# CreativeMobAPI

CreativeMobAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/CreativeMobAPI)

**Runtime** · Server

**Group** · Monster / NPC

## AddBuff

**Runtime** · Server

**Mode** · METHOD

Apply a buff to a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.
- `BuffID` · `BuffPreset` The buff configuration ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `Layer` · `number` Layer count to apply. Defaults to 1. Will be clamped to the buff's LayerMax configured in UI preset.

**Returns**

- `result` · `number` The buff configuration ID, or -1 on failure.

## AddForceToMob

**Runtime** · Server

**Mode** · METHOD

Apply a force to a monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to apply force to.
- `Force` · `FVector` The force direction vector.

## BanMonsterState

**Runtime** · Server

**Mode** · METHOD

Ban monster state.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.
- `State` · `number` The state to ban.

## ChangeSensedThroughWall

**Runtime** · Server

**Mode** · METHOD

Set whether a monster can sense through walls.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `CanCross` · `boolean` False means cannot pass through walls, true means can pass through walls.

## ClearBuff

**Runtime** · Server

**Mode** · METHOD

Remove all buffs from a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.

## DestoryMob

**Runtime** · Server

**Mode** · METHOD

Destroy a monster character by inflicting fatal damage.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character to destroy.

**Returns**

- `result` · `boolean` Whether the destruction was successful.

## DestoryMobByFatalDamage

**Runtime** · Server

**Mode** · METHOD

Destroy a monster by inflicting fatal damage.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to destroy.
- `DamageCauserObject` · `WoWObjectBase` The entity that causes the damage.

**Returns**

- `result` · `boolean` Whether the destruction was successful.

## GetAllMonsters

**Runtime** · Server

**Mode** · METHOD

Get all monsters.

**Returns**

- `result` · `WoWCharacterBase[]` Array of all monsters.

## GetLevel

**Runtime** · Server

**Mode** · METHOD

Get the level of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to query.

**Returns**

- `result` · `number` The level value.
- `result` · `number` The monster level.

## GetLivingMonstersCount

**Runtime** · Server

**Mode** · METHOD

Get the count of living monsters.

**Returns**

- `result` · `number` The number of living monsters.

## GetLivingMonstersInBox

**Runtime** · Server

**Mode** · METHOD

Get all living monster characters within a rectangular area.

**Parameters**

- `BoxCenter` · `FVector` The center of the box.
- `RectangleX` · `number` The X extent of the box.
- `RectangleY` · `number` The Y extent of the box.
- `RectangleZ` · `number` The Z extent of the box.

**Returns**

- `result` · `WoWCharacterBase[]` Array of living monsters within the box.

## GetLivingMonstersInSphere

**Runtime** · Server

**Mode** · METHOD

Get all living monster characters within a spherical area.

**Parameters**

- `SphereCenter` · `FVector` The center of the sphere.
- `SphereRadius` · `number` The radius of the sphere.

**Returns**

- `result` · `WoWCharacterBase[]` Array of living monsters within the sphere.

## GetMobAttackMultiplier

**Runtime** · Server

**Mode** · METHOD

Get the attack multiplier of a monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to query.

**Returns**

- `result` · `number` The attack multiplier of the monster.

## GetMobDirection

**Runtime** · Server

**Mode** · METHOD

Get the direction of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to query.

**Returns**

- `result` · `FVector` The direction of the monster.

## GetMobFootPosition

**Runtime** · Server

**Mode** · METHOD

Get the foot position of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to query.

**Returns**

- `result` · `FVector` The foot position of the monster.

## GetMobHealth

**Runtime** · Server

**Mode** · METHOD

Get the current health of a monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to query.

**Returns**

- `result` · `number` The current health of the monster.

## GetMobMaxHealth

**Runtime** · Server

**Mode** · METHOD

Get the maximum health of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to query.

**Returns**

- `result` · `number` The maximum health of the monster.

## GetMobMoveSpeed

**Runtime** · Server

**Mode** · METHOD

Get the movement speed of a monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to query.

**Returns**

- `result` · `number` The movement speed of the monster.

## GetMobPosition

**Runtime** · Server

**Mode** · METHOD

Get the position of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to query.

**Returns**

- `result` · `FVector` The position of the monster.

## GetMobRotation

**Runtime** · Server

**Mode** · METHOD

Get the rotation of a monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to query.

**Returns**

- `result` · `FRotator` The rotation of the monster.

## GetMobScaleSize

**Runtime** · Server

**Mode** · METHOD

Get the scale size of a monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to query.

**Returns**

- `result` · `number` The scale size of the monster.

## GetMobTakeDmgMultiplier

**Runtime** · Server

**Mode** · METHOD

Get the damage taken multiplier of a monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to query.

**Returns**

- `result` · `number` The damage taken multiplier of the monster.

## GetMobTeamID

**Runtime** · Server

**Mode** · METHOD

Get the team ID of a monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to query.

**Returns**

- `result` · `number` The team ID of the monster.

## GetMonsterConfigID

**Runtime** · Server

**Mode** · METHOD

Get monster configuration ID.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.

**Returns**

- `result` · `number` The monster configuration ID, or -1 if not found.

## GetMonstersByConfigID

**Runtime** · Server

**Mode** · METHOD

Get the list of monsters with the specified preset.

**Parameters**

- `MonsterConfigID` · `MonsterPreset` The monster configuration ID, customizable in the global settings panel.

**Returns**

- `result` · `WoWCharacterBase[]` Array of monsters matching the preset.

## GetMonstersInTeam

**Runtime** · Server

**Mode** · METHOD

Get all monster characters in the specified team.

**Parameters**

- `TeamID` · `number` The team ID.

**Returns**

- `result` · `WoWCharacterBase[]` Array of monsters in the team.

## IsMobInBoxArea

**Runtime** · Server

**Mode** · METHOD

Check if a monster is within a specified rectangular area.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to check.
- `BoxCenter` · `FVector` The center point of the rectangle.
- `RectangleX` · `number` The length of the rectangle along the X axis.
- `RectangleY` · `number` The length of the rectangle along the Y axis.
- `RectangleZ` · `number` The length of the rectangle along the Z axis.

**Returns**

- `result` · `boolean` Whether the monster is within the area.

## IsMobInSphereArea

**Runtime** · Server

**Mode** · METHOD

Check if a monster is within a specified spherical area.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to check.
- `SphereCenter` · `FVector` The center point of the sphere.
- `SphereRadius` · `number` The radius of the sphere.

**Returns**

- `result` · `boolean` Whether the monster is within the area.

## IssueMobOrderAttackMove

**Runtime** · Server

**Mode** · METHOD

Add an attack-and-move-to-target-position command to the monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.
- `TargetMeterPosition` · `FVector` The target position.
- `MaxTime` · `number` The maximum time.
- `IssueType` · `number` The insertion type.

## IssueMobOrderAttackTarget

**Runtime** · Server

**Mode** · METHOD

Issue attack target command to monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.
- `TargetActor` · `WoWObjectBase` The target entity.
- `MaxTime` · `number` The maximum time.
- `bStickToTarget` · `boolean` Whether to lock onto target.
- `StickRadius` · `number` The lock-on range.
- `IssueType` · `number` The insertion type.

## IssueMobOrderGuardArea

**Runtime** · Server

**Mode** · METHOD

Add guard area command to the monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.
- `TargetAreaCenterMeter` · `FVector` The target area center position.
- `RadiusMeter` · `number` The guard radius.
- `ChaseRadiusMeter` · `number` The maximum chase radius.
- `MaxTime` · `number` The maximum time.
- `IssueType` · `number` The insertion type.

## IssueMobOrderGuardTarget

**Runtime** · Server

**Mode** · METHOD

Add guard target command to the monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.
- `TargetPawn` · `WoWObjectBase` The target entity to guard.
- `RadiusMeter` · `number` The guard radius in meters.
- `ChaseRadiusMeter` · `number` The maximum chase radius in meters.
- `MaxTime` · `number` The maximum time.
- `IssueType` · `number` The insertion type.

## IssueMobOrderIdleShow

**Runtime** · Server

**Mode** · METHOD

Add animation command to monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.
- `IdleID` · `MonsterAnimPreset` The animation ID.
- `bIsLoop` · `boolean` Whether to loop.
- `MaxTime` · `number` The maximum time.
- `IssueType` · `number` The insertion type.

## IssueMobOrderMoveTo

**Runtime** · Server

**Mode** · METHOD

Add a move-to-target-position command to the monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.
- `TargetMeterPosition` · `FVector` The target position.
- `MaxDistanceToStop` · `number` The maximum stopping distance.
- `MaxTime` · `number` The maximum time.
- `IssueType` · `number` The insertion type.

## IssueMobOrderMoveToTarget

**Runtime** · Server

**Mode** · METHOD

Add move to target command to the monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.
- `TargetPawn` · `WoWObjectBase` The target entity.
- `MaxDistanceToStop` · `number` The maximum stopping distance.
- `MaxTime` · `number` The maximum time.
- `IssueType` · `number` The insertion type.

## IssueMobOrderSkill

**Runtime** · Server

**Mode** · METHOD

Add skill command to monster.

**Parameters**

- `AIPawn` · `WoWCharacterBase` The monster character.
- `AccumulateTime` · `number` The charge time.
- `SkillID` · `SkillPreset` The skill ID.
- `MaxCastTime` · `number` The maximum execution time.
- `IssueType` · `number` The insertion type.

## IssueOrderCastBuildSkill

**Runtime** · Server

**Mode** · METHOD

Cast a build-type skill.

**Parameters**

- `AIPawn` · `WoWCharacterBase` The AI pawn.
- `BuildTargetPos` · `FVector` The build target position in meters, effective when bUseActorTarget is false.
- `bUseActorTarget` · `boolean` Whether to use actor as target.
- `TargetActor` · `WoWObjectBase` The target actor, effective when bUseActorTarget is true.
- `bChaseWhenMiss` · `boolean` Whether to chase when cannot hit.
- `MaxChaseDistance` · `number` The max chase distance in meters.
- `MaxChaseTime` · `number` The max chase duration in seconds.
- `SkillPresetID` · `SkillPreset` The skill preset ID.
- `TimeLimitSec` · `number` The time limit in seconds, default 10.
- `IssueType` · `number` The order issue rule.

## IssueOrderCastThrowSkill

**Runtime** · Server

**Mode** · METHOD

Cast a throw-type skill.

**Parameters**

- `AIPawn` · `WoWCharacterBase` The monster or AI pawn.
- `ThrowTargetPos` · `FVector` The throw target position in meters, effective when bUseActorTarget is false.
- `bUseActorTarget` · `boolean` Whether to use actor as target.
- `TargetActor` · `WoWObjectBase` The target actor, effective when bUseActorTarget is true.
- `bChaseWhenMiss` · `boolean` Whether to chase when cannot hit.
- `MaxChaseDistance` · `number` The maximum chase distance in meters.
- `MaxChaseTime` · `number` The maximum chase duration in seconds.
- `SkillPresetID` · `SkillPreset` The skill preset ID.
- `TimeLimitSec` · `number` The time limit in seconds, default 10.
- `IssueType` · `number` The order issue rule.
- `Tolerance` · `number` The throw target collision tolerance range.

## MobDamageBoxArea

**Runtime** · Server

**Mode** · METHOD

Inflict damage on a player.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to inflict damage.
- `BoxCenter` · `FVector` The rectangle center point.
- `RectangleX` · `number` The rectangle length X.
- `RectangleY` · `number` The rectangle length Y.
- `RectangleZ` · `number` The rectangle length Z.
- `Damage` · `number` The damage value.
- `DamageType` · `number` The damage type.

## MobDamagePlayer

**Runtime** · Server

**Mode** · METHOD

Cause the monster to deal damage to a target.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster that deals the damage.
- `TargetObject` · `WoWObjectBase` The target to damage.
- `Damage` · `number` The damage value.
- `DamageType` · `number` The damage type.

**Returns**

- `result` · `boolean` Whether the damage was successfully dealt.

## MobDamageSphereArea

**Runtime** · Server

**Mode** · METHOD

Cause damage to targets within a spherical area.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to cause damage.
- `SphereCenter` · `FVector` The sphere center point.
- `SphereRadius` · `number` The sphere radius.
- `Damage` · `number` The damage value.
- `DamageType` · `number` The damage type.

## MobDamagedByOther

**Runtime** · Server

**Mode** · METHOD

Deal damage to a monster from another entity.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to damage.
- `Damage` · `number` The damage value.
- `KillerObject` · `WoWObjectBase` The entity that deals the damage.
- `DamageType` · `number` The damage type.

## MobIsInTeam

**Runtime** · Server

**Mode** · METHOD

Check if a monster is in the specified team.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to check.
- `TeamID` · `number` The team ID.

**Returns**

- `result` · `boolean` Whether the monster is in the specified team.

## MobIsTypeOf

**Runtime** · Server

**Mode** · METHOD

Check if a monster is of a specified type.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to check.
- `MonsterConfigID` · `MonsterPreset` The monster configuration ID, customizable in the global settings panel.

**Returns**

- `result` · `boolean` Whether the monster is of the specified type.

## MobKillOtherShowTips

**Runtime** · Server

**Mode** · METHOD

Show tips when a monster kills another entity.

**Parameters**

- `KillerObject` · `WoWObjectBase` The killer entity.
- `VimtimObject` · `WoWObjectBase` The victim entity.
- `Duration` · `number` The duration to display the tips.

## MobKilledByOther

**Runtime** · Server

**Mode** · METHOD

Kill a monster by another entity.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to kill.
- `KillerObject` · `WoWObjectBase` The killer entity.

## RemoveBuff

**Runtime** · Server

**Mode** · METHOD

Remove a buff from a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.
- `BuffID` · `BuffPreset` The buff configuration ID.

## SetMobAttackMultiplier

**Runtime** · Server

**Mode** · METHOD

Set the attack multiplier of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `AttackMultiplier` · `number` The monster attack multiplier.

## SetMobColor

**Runtime** · Server

**Mode** · METHOD

Set the color of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `ColorEnum` · `number` The monster color index.

## SetMobDirection

**Runtime** · Server

**Mode** · METHOD

Set the direction of a monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `Direction` · `FVector` The direction to face.

## SetMobHealth

**Runtime** · Server

**Mode** · METHOD

Set the health of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `Health` · `number` The monster health.

## SetMobMaxHealth

**Runtime** · Server

**Mode** · METHOD

Set the maximum health of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `MaxHealth` · `number` The maximum health.

## SetMobMoveSpeed

**Runtime** · Server

**Mode** · METHOD

Set the movement speed of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `MoveSpeed` · `number` The monster movement speed.

## SetMobMoveSpeedMultiplier

**Runtime** · Server

**Mode** · METHOD

Set the movement speed multiplier of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `MoveSpeedMultiplier` · `number` The monster movement speed multiplier.

## SetMobPosition

**Runtime** · Server

**Mode** · METHOD

Set the position of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `Position` · `FVector` The monster position.

## SetMobRotation

**Runtime** · Server

**Mode** · METHOD

Set the rotation of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `Rotation` · `FRotator` The monster rotation.

## SetMobSize

**Runtime** · Server

**Mode** · METHOD

Set the size of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `SizeIndex` · `number` The monster size index.

## SetMobTakeDmgMultiplier

**Runtime** · Server

**Mode** · METHOD

Set the damage taken multiplier of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `DmgMultiplier` · `number` The damage taken multiplier.

## SetMonsterMoveSpd

**Runtime** · Server

**Mode** · METHOD

Set the movement properties of the specified monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.
- `Val` · `number` The movement speed multiplier.

## SetSensedAngle

**Runtime** · Server

**Mode** · METHOD

Set the sight angle of a monster.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `AngleValue` · `number` The sight angle value.

## SetSensedRadius

**Runtime** · Server

**Mode** · METHOD

Set the sense radius of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster to set.
- `RadiusValue` · `number` The sense radius value.

## SetTeamID

**Runtime** · Server

**Mode** · METHOD

Set the team ID of a monster character.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.
- `TeamID` · `number` The team ID.

## TrySpawnMonsterSync

**Runtime** · Server

**Mode** · METHOD

Internal interface to spawn monster. Use CreativeMobAPI.SpawnMonster instead

**Parameters**

- `MonsterConfigID` · `MonsterPreset` Monster configuration ID, customizable in the global settings panel (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `SpawnPos` · `FVector` Spawn position of the monster
- `Level` · `number` Monster level

**Returns**

- `result` · `any` Monster

## UnBanMonsterState

**Runtime** · Server

**Mode** · METHOD

Unban monster state.

**Parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster character.
- `State` · `number` The state to unban.

## _SpawnMonster

**Runtime** · Server

**Mode** · METHOD

Internal interface for spawning monsters. Users should use CreativeMobAPI.SpawnMonster instead.

**Parameters**

- `MonsterConfigID` · `MonsterPreset` The monster configuration ID. Can be customized in the global settings panel. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `SpawnPos` · `FVector` FVector Monster spawn position
- `Level` · `number` Monster level

**Returns**

- `result` · `Ret` SpawnID Number Monster spawn handle
