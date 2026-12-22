# CreativeNPCAPI

CreativeNPCAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/CreativeNPCAPI)

**Runtime** · Server

**Group** · Monster / NPC

## CreateNPC

**Runtime** · Server

**Mode** · METHOD

Create an NPC.

**Parameters**

- `NPCID` · `NPCPreset` The NPC ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `Pos` · `Vector` The spawn position.
- `Rotation` · `Rotator` The spawn rotation.

**Returns**

- `result` · `WoWCharacterBase|nil` The created NPC, or nil on failure.

## DestroyNPC

**Runtime** · Server

**Mode** · METHOD

Destroy an NPC.

**Parameters**

- `NPCActor` · `WoWCharacterBase` The UUID of the NPC to destroy.

## PlayAnimation

**Runtime** · Server

**Mode** · METHOD

Play an animation for an NPC.

**Parameters**

- `NPCActor` · `WoWCharacterBase` The UUID of the NPC.
- `AnimationID` · `number` The animation ID.

## SetNPCRotation

**Runtime** · Server

**Mode** · METHOD

Set the rotation angle of an NPC.

**Parameters**

- `NPCActor` · `WoWCharacterBase` The UUID of the NPC.
- `Rotation` · `Rotator` The rotation to set.
