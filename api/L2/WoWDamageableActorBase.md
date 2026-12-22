# WoWDamageableActorBase

WoW DamageableActor wrapper - DamageableActor-specific information

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWDamageableActorBase)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWActorBase`](WoWActorBase.md)

## GetCurHealth

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the current health of this damageable actor.

**Returns**

- `result` · `number` The current health value.

## GetMaxHealth

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the maximum health of this damageable actor.

**Returns**

- `result` · `number` The maximum health value.

## IsDead

**Runtime** · Server, Client

**Mode** · METHOD

Check whether this damageable actor is dead.

**Returns**

- `result` · `bool` True if the actor is dead.

## SetHealth

**Runtime** · Server, Client

**Mode** · METHOD

Set the current health of this damageable actor.

**Parameters**

- `ToHealth` · `number` The health value to set.
