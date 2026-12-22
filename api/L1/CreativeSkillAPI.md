# CreativeSkillAPI

CreativeSkillAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/CreativeSkillAPI)

**Runtime** · Server

**Group** · Skills / Talents / Weapons

## ChangeSkillCD

**Runtime** · Server

**Mode** · METHOD

Modify current CD.

**Parameters**

- `SkillObject` · `WoWObjectBase` The skill to modify.
- `NewCD` · `number` The new current cooldown value (0-999).

## ChangeSkillMaxCD

**Runtime** · Server

**Mode** · METHOD

Modify the maximum cooldown (CD).

**Parameters**

- `SkillObject` · `WoWObjectBase` The skill to modify.
- `NewCD` · `number` The new maximum cooldown value (0-999).

## ChangeSkillMaxCount

**Runtime** · Server

**Mode** · METHOD

Modify maximum charge count.

**Parameters**

- `SkillObject` · `WoWObjectBase` The skill to modify.
- `NewCount` · `number` The new maximum charge count (1-10).

## ClearAllSkill

**Runtime** · Server

**Mode** · METHOD

Clear all skills of the player character.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.

## DeleteSkill

**Runtime** · Server

**Mode** · METHOD

Delete the specified skill of the player character.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `SkillID` · `SkillPreset` The skill ID.

## GetAllSkill

**Runtime** · Server

**Mode** · METHOD

Get all skills in the player character's slots.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `SkillPreset[]` Array of skill IDs.

## GetSkillButtonSlot

**Runtime** · Server

**Mode** · METHOD

Get skill button slot.

**Parameters**

- `SkillObject` · `WoWObjectBase` The skill to query.

**Returns**

- `result` · `number` The button slot index, or -1 if not found.

## GetSkillByPlayerAndButtonSlot

**Runtime** · Server

**Mode** · METHOD

Get the skill instance at the specified skill slot of the player character.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `SkillButtonSlot` · `number` The skill slot.

**Returns**

- `result` · `WoWObjectBase` The skill instance, or 0 if not found.

## GetSkillByPlayerAndSkillID

**Runtime** · Server

**Mode** · METHOD

Get the skill instance corresponding to the skill preset of the player character.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `SkillID` · `SkillPreset` The skill ID.

**Returns**

- `result` · `WoWObjectBase` The skill instance, or 0 if not found.

## GetSkillBySlot

**Runtime** · Server

**Mode** · METHOD

Get the skill in the specified slot of the player character.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `SkillButtonSlot` · `number` The skill slot.

**Returns**

- `result` · `SkillPreset` The skill ID, or 0 if not found.

## GetSkillConsumeItems

**Runtime** · Server

**Mode** · METHOD

Get the item presets required to cast the skill.

**Parameters**

- `SkillID` · `SkillPreset` The skill ID.

**Returns**

- `result` · `ItemPreset` The item ID required to cast the skill.

## GetSkillCoolDownTime

**Runtime** · Server

**Mode** · METHOD

Get the remaining cooldown time of a specific skill of the player character.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `SkillID` · `SkillPreset` The skill ID.

**Returns**

- `result` · `number` The remaining cooldown time in seconds, or -1 if the skill does not exist.

## GetSkillID

**Runtime** · Server

**Mode** · METHOD

Get skill preset ID.

**Parameters**

- `SkillObject` · `WoWObjectBase` The skill to query.

**Returns**

- `result` · `SkillPreset` The skill preset ID.

## GetSkillLeftCount

**Runtime** · Server

**Mode** · METHOD

Get the current remaining usage count of a specific skill of the player character.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `SkillID` · `SkillPreset` The skill ID.

**Returns**

- `result` · `number` The remaining usage count, or -1 if the skill does not exist.

## GetSkillOwner

**Runtime** · Server

**Mode** · METHOD

Get skill owner player character.

**Parameters**

- `SkillObject` · `WoWObjectBase` The skill to query.

**Returns**

- `result` · `WoWObjectBase` The owner pawn.

## GetSkillSlot

**Runtime** · Server

**Mode** · METHOD

Get the slot position of a specified skill owned by the player character.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `SkillID` · `SkillPreset` The skill ID.

**Returns**

- `result` · `number` The slot position, or -1 if not found.

## HasSkill

**Runtime** · Server

**Mode** · METHOD

Check whether the player has the specified skill.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.
- `SkillID` · `SkillPreset` The skill ID.

**Returns**

- `result` · `boolean` Whether the player has the specified skill.

## SkillAddCharge

**Runtime** · Server

**Mode** · METHOD

Add skill charges.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `SkillID` · `SkillPreset` The skill ID.
- `ChargeNum` · `number` The number of charges to add.

## SkillEnterCD

**Runtime** · Server

**Mode** · METHOD

Make player's skill enter cooldown.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `SkillID` · `SkillPreset` The skill ID.

## SkillExitCD

**Runtime** · Server

**Mode** · METHOD

Complete player's skill cooldown.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `SkillID` · `SkillPreset` The skill ID.

## SkillIsCDReady

**Runtime** · Server

**Mode** · METHOD

Check if the specified skill of the player is ready (cooldown completed).

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.
- `SkillID` · `SkillPreset` The skill ID.

**Returns**

- `result` · `boolean` Whether the skill cooldown is ready.

## SkillIsEqual

**Runtime** · Server

**Mode** · METHOD

Check whether two skill presets are identical.

**Parameters**

- `SkillID1` · `SkillPreset` The first skill ID.
- `SkillID2` · `SkillPreset` The second skill ID.

**Returns**

- `result` · `boolean` Whether the two skill IDs are equal.

## SkillReduceCharge

**Runtime** · Server

**Mode** · METHOD

Reduce skill charges.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `SkillID` · `SkillPreset` The skill ID.
- `ChargeNum` · `number` The number of charges to reduce.

## SkillSlotEnterCD

**Runtime** · Server

**Mode** · METHOD

The specified skill slot of the player character enters cooldown.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `SkillButtonSlot` · `number` The skill slot.

## SkillSlotExitCD

**Runtime** · Server

**Mode** · METHOD

The specified skill slot of the player character completes cooldown.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `SkillButtonSlot` · `number` The skill slot.

## StopSkill

**Runtime** · Server

**Mode** · METHOD

Interrupt the player's current skill.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.

## TriggerSkill

**Runtime** · Server

**Mode** · METHOD

Trigger the specified skill of the player character.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to trigger the skill.
- `SkillID` · `SkillPreset` The skill ID to trigger.
