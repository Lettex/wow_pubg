# WeaponAPI

WeaponAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/WeaponAPI)

**Runtime** · Server

**Group** · Skills / Talents / Weapons

## GetMuzzleLocation

**Runtime** · Server

**Mode** · METHOD

DS-specific solution: pure Lua interpolation, directly reading the StaticMuzzleOffsetData table to obtain muzzle offset, independent of mesh animation and whether C++ layer data has been loaded.

**Parameters**

- `PawnObject` · `WoWObjectBase` The player character to query.

**Returns**

- `result` · `Vector` The muzzle world location.
- `result` · `Vector` The muzzle world location, or nil if invalid.

## GetPlayerWeaponAmmo

**Runtime** · Server

**Mode** · METHOD

Get weapon remaining ammo.

**Parameters**

- `PawnObject` · `WoWObjectBase` The player character to query.
- `WeaponPropSlot` · `Enum_UGCLuaSurviveWeaponPropSlot` The weapon slot.

**Returns**

- `result` · `number` The remaining ammo in the current clip, or 0 if invalid.
- `result` · `number` The remaining ammo in the current clip, or 0 if invalid.

## GetPlayerWeaponMagazineCapacity

**Runtime** · Server

**Mode** · METHOD

Get weapon magazine capacity.

**Parameters**

- `PawnObject` · `WoWObjectBase` The player character to query.
- `WeaponPropSlot` · `Enum_UGCLuaSurviveWeaponPropSlot` The weapon slot.

**Returns**

- `result` · `number` The magazine capacity, or 0 if invalid.
- `result` · `number` The magazine capacity, or 0 if invalid.

## GetWeaponProperty

**Runtime** · Server

**Mode** · METHOD

Get weapon property value by property name.

**Parameters**

- `PawnObject` · `WoWObjectBase` The player character to query.
- `WeaponPropSlot` · `Enum_UGCLuaSurviveWeaponPropSlot` The weapon slot.
- `PropertyName` · `Enum_UGCLuaWeaponPropertyName` The weapon property name (must be a value from UGCLuaGlobalDefine.Enum_UGCLuaWeaponPropertyName).

**Returns**

- `result` · `number` The property value, or 0 if invalid.
- `result` · `number` The property value, or 0 if invalid.

## ReloadPlayerWeapon

**Runtime** · Server

**Mode** · METHOD

Reload weapon.

**Parameters**

- `PawnObject` · `WoWObjectBase` The player character to reload.
- `WeaponPropSlot` · `Enum_UGCLuaSurviveWeaponPropSlot` The weapon slot.
- `bConsumeSpareBullets` · `boolean` Whether to consume spare bullets.

## ResetAllWeaponProperties

**Runtime** · Server

**Mode** · METHOD

Reset all modifications made through this API on the given weapon. Modifications from accessories/talents/buffs are preserved.

**Parameters**

- `PawnObject` · `WoWObjectBase` The player character to modify.
- `WeaponPropSlot` · `Enum_UGCLuaSurviveWeaponPropSlot` The weapon slot.

## ResetWeaponProperty

**Runtime** · Server

**Mode** · METHOD

Reset one weapon property, only reverting modifications made through this API. Modifications from accessories/talents/buffs are preserved.

**Parameters**

- `PawnObject` · `WoWObjectBase` The player character to modify.
- `WeaponPropSlot` · `Enum_UGCLuaSurviveWeaponPropSlot` The weapon slot.
- `PropertyName` · `Enum_UGCLuaWeaponPropertyName` The weapon property name (must be a value from UGCLuaGlobalDefine.Enum_UGCLuaWeaponPropertyName).

## SetWeaponProperty

**Runtime** · Server

**Mode** · METHOD

The change goes through UAttrModifyComponent, with anti-cheat checks, lower and upper bounds, and replication handled by the component.

**Parameters**

- `PawnObject` · `WoWObjectBase` The player character to modify.
- `WeaponPropSlot` · `Enum_UGCLuaSurviveWeaponPropSlot` The weapon slot.
- `PropertyName` · `Enum_UGCLuaWeaponPropertyName` The weapon property name (must be a value from UGCLuaGlobalDefine.Enum_UGCLuaWeaponPropertyName).
- `Value` · `number` The target property value.

## SwitchPlayerWeapon

**Runtime** · Server

**Mode** · METHOD

Switch held weapon.

**Parameters**

- `PawnObject` · `WoWObjectBase` The player character to switch weapon.
- `WeaponPropSlot` · `Enum_UGCLuaSurviveWeaponPropSlot` The weapon slot.
