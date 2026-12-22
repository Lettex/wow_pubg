# PropShopAPI

PropShopAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/PropShopAPI)

**Runtime** · Server

**Group** · Shop / Bank

## GetPlayerDamageScale

**Runtime** · Server

**Mode** · METHOD

Get the damage scale for a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `result` · `number` The current damage scale, default is 1.0.

## GetPlayerPropCount

**Runtime** · Server

**Mode** · METHOD

Get the prop count for a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `PropID` · `number` The prop ID.

**Returns**

- `result` · `number` The prop count.

## IsPlayerOwnProp

**Runtime** · Server

**Mode** · METHOD

Check if a player owns a specific prop.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to check.
- `PropID` · `number` The prop ID.

**Returns**

- `result` · `boolean` Whether the player owns the prop.

## SetPlayerDamageScale

**Runtime** · Server

**Mode** · METHOD

Set the damage scale for a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `DamageScale` · `number` The damage scale value (0.01-100).

## SetPlayerHPHeal

**Runtime** · Server

**Mode** · METHOD

Set the HP heal rate for a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `Heal` · `number` The heal multiplier value.

## SetPlayerMoveSpeed

**Runtime** · Server

**Mode** · METHOD

Set the movement speed multiplier for a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `Speed` · `number` The speed multiplier value.

## SetPlayerTakeDamageScale

**Runtime** · Server

**Mode** · METHOD

Set the take damage scale for a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to set.
- `TakeDamageScale` · `number` The take damage scale value (0.01-100).

## ShowTargetProp

**Runtime** · Server

**Mode** · METHOD

Show the purchase popup for a target prop.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to show the popup to.
- `PropID` · `number` The prop ID.

## ShowTargetShop

**Runtime** · Server

**Mode** · METHOD

Show a target shop for a player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to show the shop to.
- `ShopIndex` · `number` The shop index.

## UsePlayerProps

**Runtime** · Server

**Mode** · METHOD

Consume a player's quantity-based props.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to consume props for.
- `PropID` · `string` The prop ID.
- `Number` · `number` The quantity to consume.
