# FakePlayerAPI

FakePlayerAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/FakePlayerAPI)

**Runtime** · Server

**Group** · Monster / NPC

## AddBuff

**Runtime** · Server

**Mode** · METHOD

Apply a buff to an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to apply buff to.
- `BuffID` · `BuffPreset` Buff configuration ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `Layer` · `number` Layer count to apply. Defaults to 1. Will be clamped to the buff's LayerMax configured in UI preset.

**Returns**

- `result` · `BuffPreset` The buff configuration ID, or -1 if failed.

## AddForce

**Runtime** · Server

**Mode** · METHOD

Apply force to an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to apply force to.
- `Force` · `FVector` The force vector.

## BanState

**Runtime** · Server

**Mode** · METHOD

Disable a specific state of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `State` · `ForbiddenPawnState` The state to disable.

## ClearBuff

**Runtime** · Server

**Mode** · METHOD

Remove all buffs from the armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to clear buffs from.

## DamageAIPlayer

**Runtime** · Server

**Mode** · METHOD

Inflict damage on an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to damage.
- `DamageNum` · `number` Damage amount.
- `DamageType` · `number` Damage source, UEnums.DamageType.

## DamageFakePlayer

**Runtime** · Server

**Mode** · METHOD

Inflict damage on an armed AI character from a specified source.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to damage.
- `Damage` · `number` The damage amount.
- `DamagObject` · `WoWObjectBase` The damage source object.
- `DamageType` · `number` The damage type.

## DamageTargetsInBox

**Runtime** · Server

**Mode** · METHOD

Cause damage to targets within a rectangular area.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character dealing the damage.
- `Center` · `FVector` The center of the box.
- `Length` · `number` The length of the box.
- `Width` · `number` The width of the box.
- `Height` · `number` The height of the box.
- `Damage` · `number` The damage amount.
- `DamageType` · `number` The damage type.

## DamageTargetsInSphere

**Runtime** · Server

**Mode** · METHOD

Cause damage to targets within a spherical area.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character dealing the damage.
- `Center` · `FVector` The center of the sphere.
- `Radius` · `number` The radius of the sphere.
- `Damage` · `number` The damage amount.
- `DamageType` · `number` The damage type.

## DestoryAIPlayer

**Runtime** · Server

**Mode** · METHOD

Destroy an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to destroy.

**Returns**

- `result` · `boolean` Whether the destruction was successful.

## GetAIPlayerTypeID

**Runtime** · Server

**Mode** · METHOD

Get the preset type ID of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to query.

**Returns**

- `result` · `ArmedAIPreset` The preset type ID.

## GetAIPlayersByBuff

**Runtime** · Server

**Mode** · METHOD

Get armed AI characters with the specified buff.

**Parameters**

- `BuffID` · `BuffPreset` Buff configuration ID.

**Returns**

- `result` · `WoWCharacterBase[]` Array of armed AI characters with the buff.

## GetAIPlayersByTeamID

**Runtime** · Server

**Mode** · METHOD

Get armed AI characters by team ID.

**Parameters**

- `TeamID` · `number` Team ID.

**Returns**

- `result` · `WoWCharacterBase[]` Array of armed AI characters in the team.

## GetAIPlayersByTypeID

**Runtime** · Server

**Mode** · METHOD

Get armed AI characters with specified preset.

**Parameters**

- `TypeID` · `ArmedAIPreset` Preset ID.

**Returns**

- `result` · `WoWCharacterBase[]` Array of armed AI characters matching the preset.

## GetAIPlayersCount

**Runtime** · Server

**Mode** · METHOD

Get the number of armed AI characters.

**Returns**

- `result` · `number` The count of armed AI characters.

## GetAIPlayersInBox

**Runtime** · Server

**Mode** · METHOD

Retrieve armed AI characters within a rectangular area.

**Parameters**

- `Center` · `FVector` Center of the area.
- `X` · `number` Length X of the area.
- `Y` · `number` Width Y of the area.
- `Z` · `number` Height Z of the area.

**Returns**

- `result` · `WoWCharacterBase[]` Array of armed AI characters in the area.

## GetAIPlayersInSphere

**Runtime** · Server

**Mode** · METHOD

Get armed AI characters within a spherical area.

**Parameters**

- `Center` · `FVector` Center of the area.
- `Radius` · `number` Radius of the area.

**Returns**

- `result` · `WoWCharacterBase[]` Array of armed AI characters in the area.

## GetAllAIPlayers

**Runtime** · Server

**Mode** · METHOD

Get all armed AI characters.

**Returns**

- `result` · `WoWCharacterBase[]` Array of all armed AI characters.

## GetArmedAIFootPosition

**Runtime** · Server

**Mode** · METHOD

Get the foot position of an armed AI character.

**Parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI character to query.

**Returns**

- `result` · `FVector` The foot position of the armed AI character.

## GetDamageScale

**Runtime** · Server

**Mode** · METHOD

Get the damage coefficient of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to query.

**Returns**

- `result` · `number` The damage scale factor.

## GetDirection

**Runtime** · Server

**Mode** · METHOD

Get the direction of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to query.

**Returns**

- `result` · `FVector` The direction vector.

## GetHealth

**Runtime** · Server

**Mode** · METHOD

Get the current health of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to query.

**Returns**

- `result` · `number` The current health value.

## GetLevel

**Runtime** · Server

**Mode** · METHOD

Get the level of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to query.

**Returns**

- `result` · `number` The level of the armed AI character.
- `result` · `number` The level of the armed AI character.

## GetMaxBulletNumInOneClipRate

**Runtime** · Server

**Mode** · METHOD

Get the magazine capacity multiplier for an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to query.

**Returns**

- `result` · `number` The magazine capacity multiplier.

## GetMaxHealth

**Runtime** · Server

**Mode** · METHOD

Get the maximum health of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to query.

**Returns**

- `result` · `number` The maximum health value.

## GetOneAIPlayerByTeamID

**Runtime** · Server

**Mode** · METHOD

Get a random armed AI character by team ID.

**Parameters**

- `TeamID` · `number` Team ID.

**Returns**

- `result` · `WoWCharacterBase|int` A random armed AI character, or 0 if not found.

## GetPosition

**Runtime** · Server

**Mode** · METHOD

Get the position of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to query.

**Returns**

- `result` · `FVector` The current position.

## GetRotation

**Runtime** · Server

**Mode** · METHOD

Get the rotation of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to query.

**Returns**

- `result` · `FRotator` The current rotation.

## GetSpeedRate

**Runtime** · Server

**Mode** · METHOD

Get the speed scaling multiplier of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to query.

**Returns**

- `result` · `number` The speed multiplier.

## GetTakeDamageScale

**Runtime** · Server

**Mode** · METHOD

Get the received damage coefficient of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to query.

**Returns**

- `result` · `number` The damage taken scale factor.

## GetTeamID

**Runtime** · Server

**Mode** · METHOD

Get the team ID of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to query.

**Returns**

- `result` · `number` The team ID, or -1 if invalid.

## GetWeaponReloadTimeRate

**Runtime** · Server

**Mode** · METHOD

Get the weapon reload speed multiplier for an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to query.

**Returns**

- `result` · `number` The reload speed multiplier.

## InternalSpawnAIPlayerNew

**Runtime** · Server

**Mode** · METHOD

Spawn a new AI player (fake player) at the specified position with the given configuration.

**Parameters**

- `AIPlayerConfigID` · `ArmedAIPreset` The armed AI preset configuration ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `SpawnPos` · `FVector` The spawn location in meters.
- `TeamId` · `number` The team ID to assign to the AI player.
- `Callback` · `function` Callback function invoked when the AI player spawns successfully.
- `bSync` · `boolean` Whether to spawn synchronously.
- `Level` · `number` The level of the AI player.

**Returns**

- `result` · `WoWCharacterBase|int` The fake player character, or 0 if spawn failed.

## IsFakePlayerType

**Runtime** · Server

**Mode** · METHOD

Check whether the armed AI character is of the specified preset type.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to check.
- `TypeID` · `ArmedAIPreset` The preset type ID.

**Returns**

- `result` · `boolean` Whether it is the specified type.

## IsInBox

**Runtime** · Server

**Mode** · METHOD

Check whether the armed AI character is inside a rectangular area.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to check.
- `BoxCenter` · `FVector` The center of the rectangle.
- `RectangleX` · `number` The length X of the rectangle.
- `RectangleY` · `number` The width Y of the rectangle.
- `RectangleZ` · `number` The height Z of the rectangle.

**Returns**

- `result` · `boolean` Whether the armed AI character is within the area.

## IsInTeam

**Runtime** · Server

**Mode** · METHOD

Check whether the armed AI character is in the specified team.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to check.
- `TeamID` · `number` The team ID.

**Returns**

- `result` · `boolean` Whether the armed AI character is in the team.
- `result` · `boolean` Whether the armed AI character is in the team.

## KillAIPlayer

**Runtime** · Server

**Mode** · METHOD

Kill an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to kill.
- `DamageType` · `number` Damage source, UEnums.DamageType.
- `DamageCauserObject` · `WoWObjectBase` The damage causer.

## RemoveBuff

**Runtime** · Server

**Mode** · METHOD

Remove a buff from an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to remove buff from.
- `BuffID` · `BuffPreset` Buff configuration ID.

## SetDamageScale

**Runtime** · Server

**Mode** · METHOD

Set the damage coefficient of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `ScaleValue` · `number` The damage scale factor.

## SetDirection

**Runtime** · Server

**Mode** · METHOD

Set the direction of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `Direction` · `FVector` The direction vector.

## SetHealth

**Runtime** · Server

**Mode** · METHOD

Set the health of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `Health` · `number` The health value to set.

## SetJumpHeightRate

**Runtime** · Server

**Mode** · METHOD

Set the jump height multiplier for an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `HeightRate` · `number` The jump height multiplier.

## SetMaxBulletNumInOneClipRate

**Runtime** · Server

**Mode** · METHOD

Set the magazine capacity multiplier for an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `AttrValue` · `number` The magazine capacity multiplier.

## SetMaxHealth

**Runtime** · Server

**Mode** · METHOD

Set the maximum health of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `MaxHealth` · `number` The maximum health value.

## SetMoveSpeedRate

**Runtime** · Server

**Mode** · METHOD

Set the movement speed multiplier for an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `MoveSpeedRate` · `number` The movement speed multiplier.

## SetPosition

**Runtime** · Server

**Mode** · METHOD

Set the position of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `Position` · `FVector` The target position.

## SetRotation

**Runtime** · Server

**Mode** · METHOD

Set the rotation of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `Rotation` · `FRotator` The desired rotation.

## SetScale

**Runtime** · Server

**Mode** · METHOD

Set the scale of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `Scale` · `number` The scale factor.
- `Duration` · `number` The duration in seconds.

## SetTakeDamageScale

**Runtime** · Server

**Mode** · METHOD

Set the damage taken scaling factor of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `ScaleValue` · `number` The damage taken scale factor.

## SetTeamID

**Runtime** · Server

**Mode** · METHOD

Set the team ID of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `TeamID` · `number` The team ID to assign.

## SetWeaponReloadTimeRate

**Runtime** · Server

**Mode** · METHOD

Set the weapon reload speed multiplier for an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `AttrValue` · `number` The reload speed multiplier.

## UnbanState

**Runtime** · Server

**Mode** · METHOD

Unban a specific state of an armed AI character.

**Parameters**

- `FakePlayerCharacter` · `WoWCharacterBase` The armed AI character to set.
- `State` · `ForbiddenPawnState` The state to unban.
