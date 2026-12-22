# WoWCustomActorBase

Env-facing WoWCustomActor wrapper for creative-mode actor inheritance and helper methods.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCustomActorBase)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWActorBase`](WoWActorBase.md), [`WoWNetInterface`](WoWNetInterface.md)

## GetActorHiddenInGameByPlayer

**Runtime** · Server, Client

**Mode** · METHOD

Get actor visibility in game for player.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.

**Returns**

- `bHidden` · `boolean` True if the actor is hidden in game for the given player.

## GetComponentByName

**Runtime** · Server, Client

**Mode** · METHOD

Find a component by the component variable name configured in Actor Editor. This is different from the original Unreal object name returned by Component:GetName() on Client.

**Parameters**

- `Name` · `string` Component variable name filled in through Actor Editor.

## IsAttaching

**Runtime** · Server, Client

**Mode** · METHOD

Check whether this actor is currently attached to another actor.

## SetActorHiddenInGameForPlayer

**Runtime** · Server, Client

**Mode** · METHOD

Set actor visibility in game for player

**Parameters**

- `bNewHidden` · `boolean` Parameter b New Hidden.
- `PlayerState` · `WoWPlayerStateBase` The player to set.
