# BankProductAPI

BankProductAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/BankProductAPI)

**Runtime** · Server

**Group** · Shop / Bank

## BankProductChangeTeam

**Runtime** · Server

**Mode** · METHOD

Change the team ownership of a contested object.

**Parameters**

- `BankProductActor` · `WoWActorBase` The contested object to change.
- `TeamID` · `number` The target team ID.

## BankProductCreate

**Runtime** · Server

**Mode** · METHOD

Create a contested object at a specified position.

**Parameters**

- `Pos` · `FVector` Spawn position in 3D vector (unit: meter).
- `AssetID` · `BankProductPreset` Asset ID (Normal/Silver/Gold spawner enum value). (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `TeamID` · `number` Team ID for the contested object.

**Returns**

- `result` · `WoWActorBase|nil` The created contested object, or nil if creation failed.

## BankProductCreateToPlayer

**Runtime** · Server

**Mode** · METHOD

Create a contested object directly in a player's hand.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who will get the contested object.
- `AssetID` · `BankProductPreset` Asset ID (Normal/Silver/Gold spawner). (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `TeamID` · `number` Team ID for the contested object.

## BankProductDestroy

**Runtime** · Server

**Mode** · METHOD

Destroy a contested object.

**Parameters**

- `BankProductActor` · `WoWActorBase` The contested object to destroy.

## BankProductPassToPlayer

**Runtime** · Server

**Mode** · METHOD

Give a contested object to a player.

**Parameters**

- `BankProductActor` · `WoWActorBase` The contested object to give.
- `PlayerState` · `WoWPlayerStateBase` The player who will receive the contested object.

## BankProductPlayAnim

**Runtime** · Server

**Mode** · METHOD

Play the hand-in animation for a contested object.

**Parameters**

- `BankProductActor` · `WoWActorBase` The contested object to animate.

## BankProductRelease

**Runtime** · Server

**Mode** · METHOD

Force a contested object to drop.

**Parameters**

- `BankProductActor` · `WoWActorBase` The contested object to drop.

## BankProductShowDistance

**Runtime** · Server

**Mode** · METHOD

Set whether the distance text for a contested object is displayed.

**Parameters**

- `BankProductActor` · `WoWActorBase` The contested object to set.
- `isOpenText` · `boolean` Whether to enable distance display text.

## BankProductShowNav

**Runtime** · Server

**Mode** · METHOD

Set whether the screen-out arrow for a contested object is displayed.

**Parameters**

- `BankProductActor` · `WoWActorBase` The contested object to set.
- `isOpenArrow` · `boolean` Whether to enable screen-out arrow display.

## GetAllBankProductPlayers

**Runtime** · Server

**Mode** · METHOD

Retrieve all players currently holding the contested object.

**Returns**

- `result` · `WoWPlayerStateBase[]` List of players holding the contested object.

## GetAllPickupBankProducts

**Runtime** · Server

**Mode** · METHOD

Retrieve all held contested objects on the field

**Returns**

- `result` · `WoWActorBase[]` List of held contested objects.

## GetBankProductByPlayer

**Runtime** · Server

**Mode** · METHOD

Get the objective held by a specific player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `WoWActorBase|nil` The objective held by the player.

## GetBankProductLocation

**Runtime** · Server

**Mode** · METHOD

Get the center coordinates of a contested object.

**Parameters**

- `BankProductActor` · `WoWActorBase` The contested object to query.

**Returns**

- `result` · `FVector` The position of the contested object.

## GetBankProductTeamID

**Runtime** · Server

**Mode** · METHOD

Retrieve the team ID associated with the contested object

**Parameters**

- `ActorObject` · `WoWObjectBase` The contested object to query.

**Returns**

- `TeamID` · `number` The team ID.

## GetPlayerByBankProduct

**Runtime** · Server

**Mode** · METHOD

Get the player currently holding a specific objective.

**Parameters**

- `BankProductObject` · `WoWActorBase` The objective to query.

**Returns**

- `result` · `WoWPlayerStateBase|nil` The player character holding the objective.

## isBankProductBePickup

**Runtime** · Server

**Mode** · METHOD

Determine whether the contested object has been picked up.

**Parameters**

- `ActorObject` · `WoWObjectBase` The contested object to be checked.

**Returns**

- `result` · `boolean` True if the contested object has been picked up, false otherwise.

## isPlayerGetBankProduct

**Runtime** · Server

**Mode** · METHOD

Determine whether a specific player is holding the contested object.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.

**Returns**

- `result` · `boolean` True if the player is holding the contested object, false otherwise.
