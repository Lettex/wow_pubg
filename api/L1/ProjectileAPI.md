# ProjectileAPI

ProjectileAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/ProjectileAPI)

**Runtime** · Server

**Group** · Skills / Talents / Weapons

## DestroyProjectile

**Runtime** · Server

**Mode** · METHOD

Destroy projectile, return to bullet pool without actual destruction.

**Parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to destroy.

## GetAllProjectileByPreset

**Runtime** · Server

**Mode** · METHOD

Get all projectiles with specified preset on the field.

**Parameters**

- `InPreset` · `CreativeProjectilePreset` The preset ID.

**Returns**

- `result` · `WoWActorBase[]` Array of projectiles matching the preset.

## GetProjectileDamageScale

**Runtime** · Server

**Mode** · METHOD

Get the damage scale of a projectile instance.

**Parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to query.

**Returns**

- `result` · `number` The current damage scale, default is 1.0.

## GetProjectileIsOnePrest

**Runtime** · Server

**Mode** · METHOD

Check if projectile is of a specific preset type.

**Parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to check.
- `InPreset` · `CreativeProjectilePreset` The preset ID to compare.

**Returns**

- `result` · `boolean` Whether the projectile matches the specified preset.

## GetProjectileLocation

**Runtime** · Server

**Mode** · METHOD

Get projectile location.

**Parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to query.

**Returns**

- `result` · `Vector|nil` The current location in meters, or nil if the projectile is invalid.

## GetProjectileOwner

**Runtime** · Server

**Mode** · METHOD

Get projectile owner.

**Parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to query.

**Returns**

- `result` · `WoWObjectBase|nil` The owner pawn, or nil if the projectile is invalid.

## GetProjectileOwnerIsBelongOneTeam

**Runtime** · Server

**Mode** · METHOD

Check if projectile owner belongs to a specific team.

**Parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to check.
- `TeamId` · `number` The team ID to compare.

**Returns**

- `result` · `boolean` Whether the projectile owner belongs to the specified team.

## GetProjectilePreset

**Runtime** · Server

**Mode** · METHOD

Get projectile preset.

**Parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to query.

**Returns**

- `result` · `CreativeProjectilePreset|nil` The preset ID, or nil if the projectile is invalid.

## LaunchProjectile

**Runtime** · Server

**Mode** · METHOD

Launch projectile, spawn projectile of specified type with direction and speed, requires owner.

**Parameters**

- `ProjectilePreset` · `CreativeProjectilePreset` The projectile preset ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `SpawnLocation` · `Vector` The spawn location.
- `SpawnRotation` · `Rotator` The spawn direction.
- `InitialSpeed` · `number` The initial speed.
- `GravityScale` · `number` The gravity scale.
- `PawnObject` · `WoWObjectBase` The owner character.
- `SpawnMeshRotation` · `Rotator|nil` The projectile mesh rotation on spawn.

**Returns**

- `result` · `WoWActorBase|nil` The launched projectile, or nil if launch failed.

## SetProjectileDamageScale

**Runtime** · Server

**Mode** · METHOD

Set the damage scale for a projectile instance.

**Parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to modify.
- `DamageScale` · `number` The damage scale value (0.01-100).

## SetProjectileNumberValue

**Runtime** · Server

**Mode** · METHOD

Set number value for projectile instance.

**Parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to modify.
- `ParameterName` · `string` The name of the parameter to modify.
- `NewValue` · `number` The new value.

## SetProjectileOverridedOwnerPawn

**Runtime** · Server

**Mode** · METHOD

Set custom OwnerPawn for projectile.

**Parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to modify.
- `OwnerPawnObject` · `WoWObjectBase` The character to assign ownership to.
