# GameItemAPI

GameItemAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/GameItemAPI)

**Runtime** · Server

**Group** · Items / Pickup

## AIPlayerHasItem

**Runtime** · Server

**Mode** · METHOD

Check if the armed AI has the specified item.

**Parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI to check.
- `ItemID` · `ItemPreset` Item ID.

**Returns**

- `result` · `boolean` Whether the armed AI has the item.

## AddBuffToPlayer

**Runtime** · Server

**Mode** · METHOD

Apply a buff to the player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to apply buff to.
- `BuffID` · `BuffPreset` Buff configuration ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `Layer` · `number` Layer count to apply. Defaults to 1. Will be clamped to the buff's LayerMax configured in UI preset.

**Returns**

- `result` · `number` The buff ID applied, or -1 if failed.

## AddCoinToPlayer

**Runtime** · Server

**Mode** · METHOD

Add coins to the player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to add coins to.
- `CoinNum` · `number` Number of coins.

## AddEquipmentToPlayer

**Runtime** · Server

**Mode** · METHOD

Grant equipment to the player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The target player.
- `EquipmentID` · `ItemPreset` Equipment item ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `EquipmentSlot` · `number` Equipment slot: 1: Main Weapon 1, 2: Main Weapon 2, 3: Off-hand Weapon, 4: Helmet, 5: Armor, 6: Backpack.

## AddItemToAIPlayer

**Runtime** · Server

**Mode** · METHOD

Deliver items to the armed AI.

**Parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI to deliver items to.
- `ItemID` · `ItemPreset` Item ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `ItemNum` · `number` Number of items.

## AddItemToPlayer

**Runtime** · Server

**Mode** · METHOD

Deliver items to the player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to deliver items to.
- `ItemID` · `ItemPreset` Item ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `ItemNum` · `number` Item quantity.

## AddSkillToPlayer

**Runtime** · Server

**Mode** · METHOD

Grant a skill to the player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to grant skill to.
- `Slot` · `number` Skill slot.
- `SkillID` · `SkillPreset` Skill ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `Adaptation` · `number` Slot conflict handling policy.

**Returns**

- `result` · `number` The slot where the skill was placed.

## CreateItemAtPosition

**Runtime** · Server

**Mode** · METHOD

Create an item at the specified position.

**Parameters**

- `ItemID` · `ItemPreset` The item ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `ItemCount` · `number` Item count.
- `Position` · `FVector` The spawn position.

**Returns**

- `result` · `WoWActorBase|int` The created item, or 0 if creation failed.

## DestroyEquipmentFromPlayer

**Runtime** · Server

**Mode** · METHOD

Destroy equipment from the player's equipment slot.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to destroy equipment from.
- `EquipmentSlot` · `number` Equipment slot: 1: Main Weapon 1, 2: Main Weapon 2, 3: Off-hand Weapon, 4: Helmet, 5: Armor, 6: Backpack.

## DropEquipmentFromPlayer

**Runtime** · Server

**Mode** · METHOD

Drop equipment from the player's equipment slot.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to drop equipment from.
- `EquipmentSlot` · `number` Equipment slot: 1: Main Weapon 1, 2: Main Weapon 2, 3: Secondary Weapon, 4: Helmet, 5: Armor, 6: Backpack.

## DropItemFromPlayerByID

**Runtime** · Server

**Mode** · METHOD

Drop an item with a specified ID from a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to drop item from.
- `ItemID` · `ItemPreset` The item ID.
- `ItemCount` · `number` The number of items.

## GetAIPlayerMainWeapon1

**Runtime** · Server

**Mode** · METHOD

Get the primary weapon 1 of the armed AI.

**Parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI to query.

**Returns**

- `result` · `ItemPreset` The weapon item ID, or 0 if not found.

## GetAIPlayerMainWeapon2

**Runtime** · Server

**Mode** · METHOD

Get the primary weapon 2 of the armed AI.

**Parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI to query.

**Returns**

- `result` · `ItemPreset` The weapon item ID, or 0 if not found.

## GetCoinNum

**Runtime** · Server

**Mode** · METHOD

Get the number of coins the player has.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `number` The coin count.

## GetEquipmentItemIDFromPlayerBySlot

**Runtime** · Server

**Mode** · METHOD

Get the item ID of the equipment in the player's specified slot.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `EquipmentSlot` · `number` Equipment slot: 1: Main Weapon 1, 2: Main Weapon 2, 3: Off-hand Weapon, 4: Helmet, 5: Armor, 6: Backpack.

**Returns**

- `result` · `ItemPreset` The equipment item ID, or 0 if empty.

## GetInstanceItemCount

**Runtime** · Server

**Mode** · METHOD

Get the stack count of an item instance.

**Parameters**

- `ItemObject` · `WoWActorBase` The item instance to query.

**Returns**

- `result` · `number` The item count.

## GetInstanceItemPos

**Runtime** · Server

**Mode** · METHOD

Get the position of an item instance.

**Parameters**

- `ItemObject` · `WoWActorBase` The item instance to query.

**Returns**

- `result` · `FVector` The item position.

## GetInstanceItemTypeID

**Runtime** · Server

**Mode** · METHOD

Get the item type ID of an item instance.

**Parameters**

- `ItemObject` · `WoWActorBase` The item instance to query.

**Returns**

- `result` · `ItemPreset` The item type ID.

## GetItemDesc

**Runtime** · Server

**Mode** · METHOD

Get the description of the item.

**Parameters**

- `ItemID` · `ItemPreset` Item ID.

**Returns**

- `result` · `string` The item description.

## GetItemInHand

**Runtime** · Server

**Mode** · METHOD

Get the item ID of the item held by the player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `ItemPreset` The item ID of the held item, or 0 if none.

## GetItemMaxCount

**Runtime** · Server

**Mode** · METHOD

Get the maximum stack count of the item.

**Parameters**

- `ItemID` · `ItemPreset` Item ID.

**Returns**

- `result` · `number` The maximum stack count.

## GetItemName

**Runtime** · Server

**Mode** · METHOD

Get the name of the item.

**Parameters**

- `ItemID` · `ItemPreset` Item ID.

**Returns**

- `result` · `string` The item name.

## GetItemNum

**Runtime** · Server

**Mode** · METHOD

Get the number of a specific item the player has.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `ItemID` · `ItemPreset` Item ID.

**Returns**

- `result` · `number` The item count.

## GetItemWeight

**Runtime** · Server

**Mode** · METHOD

Get the weight of the item.

**Parameters**

- `ItemID` · `ItemPreset` Item ID.

**Returns**

- `result` · `number` The item weight.

## GetMainWeapon

**Runtime** · Server

**Mode** · METHOD

Get the main weapon of the player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `ItemPreset` The weapon item ID, or 0 if not found.

## GetPlayerTypeItem

**Runtime** · Server

**Mode** · METHOD

Get the item of a specified type in the player's inventory.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `ItemID` · `ItemPreset` Item ID.

**Returns**

- `result` · `WoWActorBase|int` The item, or 0 if not found.

## GetSkillFromPlayer

**Runtime** · Server

**Mode** · METHOD

Get the skill ID from the player at the specified slot.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `Slot` · `number` Skill slot.

**Returns**

- `result` · `number` The skill ID, or -1 if not found.

## GetSubShotWeapon

**Runtime** · Server

**Mode** · METHOD

Get the sub/sidearm weapon of the player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `ItemPreset` The weapon item ID, or 0 if not found.

## GetUsingWeapon

**Runtime** · Server

**Mode** · METHOD

Get the weapon currently being used by the player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `ItemPreset` The weapon item ID, or 0 if not found.

## HasBuff

**Runtime** · Server

**Mode** · METHOD

Check if the player has the specified buff.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.
- `BuffID` · `BuffPreset` Buff configuration ID.

**Returns**

- `result` · `boolean` Whether the player has the buff.

## HasItem

**Runtime** · Server

**Mode** · METHOD

Check if the player has the specified item.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.
- `ItemID` · `ItemPreset` Item ID.

**Returns**

- `result` · `boolean` Whether the player has the item.

## HasItemCount

**Runtime** · Server

**Mode** · METHOD

Check if the player's item count satisfies the comparison condition.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.
- `ItemID` · `ItemPreset` Item ID.
- `Count` · `number` Count to compare.
- `OpType` · `number` Comparison type: 1 <, 2 >, 3 <=, 4 >=, 5 ==, 6 !=.

**Returns**

- `result` · `boolean` Whether the condition is met.

## HasItemInHand

**Runtime** · Server

**Mode** · METHOD

Check if the player has an item in hand.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.

**Returns**

- `result` · `boolean` Whether the player is holding an item.

## HasItemType

**Runtime** · Server

**Mode** · METHOD

Check if the player is holding the specified item.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.
- `ItemID` · `ItemPreset` Item ID.

**Returns**

- `result` · `boolean` Whether the item in hand matches.

## IsEquipmentSlotInUse

**Runtime** · Server

**Mode** · METHOD

Check if the player's equipment slot is occupied.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.
- `EquipmentSlot` · `number` Equipment slot: 1: Main Weapon 1, 2: Main Weapon 2, 3: Off-hand Weapon, 4: Helmet, 5: Armor, 6: Backpack.

**Returns**

- `result` · `boolean` Whether the slot is in use.

## IsInstanceItemCount

**Runtime** · Server

**Mode** · METHOD

Check if the item instance count satisfies the comparison condition.

**Parameters**

- `ItemObject` · `WoWActorBase` The item instance to check.
- `Count` · `number` Count to compare.
- `OpType` · `number` Comparison type: 1 <, 2 >, 3 <=, 4 >=, 5 ==, 6 !=.

**Returns**

- `result` · `boolean` Whether the condition is met.

## IsInstanceItemInSphere

**Runtime** · Server

**Mode** · METHOD

Check if the item instance is within the specified sphere area.

**Parameters**

- `ItemObject` · `WoWActorBase` The item instance to check.
- `SphereCenter` · `FVector` Sphere center position.
- `SphereRadius` · `number` Sphere radius.

**Returns**

- `result` · `boolean` Whether the item is within the sphere.

## IsInstanceItemType

**Runtime** · Server

**Mode** · METHOD

Check if the item instance is of the specified item type.

**Parameters**

- `ItemObject` · `WoWActorBase` The item instance to check.
- `ItemID` · `ItemPreset` Item ID.

**Returns**

- `result` · `boolean` Whether the item type matches.

## MoveItemToPosition

**Runtime** · Server

**Mode** · METHOD

Move item to the specified position.

**Parameters**

- `ItemObject` · `WoWActorBase` The item to move.
- `ItemPos` · `FVector` Target position.

## RemoveAllItemsFromPlayer

**Runtime** · Server

**Mode** · METHOD

Remove all items from the player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to remove all items from.

## RemoveBuffFromPlayer

**Runtime** · Server

**Mode** · METHOD

Remove a buff from the player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to remove buff from.
- `BuffID` · `BuffPreset` Buff configuration ID.

## RemoveCoinFromPlayer

**Runtime** · Server

**Mode** · METHOD

Remove coins from the player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to remove coins from.
- `CoinNum` · `number` Coin count.

## RemoveItemFromAIPlayer

**Runtime** · Server

**Mode** · METHOD

Remove items from the armed AI.

**Parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI to remove items from.
- `ItemID` · `ItemPreset` Item ID.
- `ItemNum` · `number` Item count.

## RemoveItemFromPlayer

**Runtime** · Server

**Mode** · METHOD

Remove items from the player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to remove items from.
- `ItemID` · `ItemPreset` Item ID.
- `ItemNum` · `number` Item quantity.

## RemoveItemFromPlayerByID

**Runtime** · Server

**Mode** · METHOD

Remove an item with a specified ID from a player (force).

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to remove item from.
- `ItemID` · `ItemPreset` Item ID.
- `ItemCount` · `number` Item count.

## RemoveItemFromPlayerByType

**Runtime** · Server

**Mode** · METHOD

Remove items of the specified type from the player's inventory.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to remove items from.
- `ItemType` · `number` Item type.

## RemoveSkillFromPlayer

**Runtime** · Server

**Mode** · METHOD

Remove the skill from the player at the specified slot.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to remove skill from.
- `Slot` · `number` Skill slot.
