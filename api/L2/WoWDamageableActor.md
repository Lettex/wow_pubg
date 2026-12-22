# WoWDamageableActor

Env-facing WoWDamageableActor wrapper for player inheritance and core helper methods.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWDamageableActor)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWCustomDamageableActorBase`](WoWCustomDamageableActorBase.md)

**Environment class** · `EnvLua.Core.WoWDamageableActor`

## OnDie

**Runtime** · Server

**Mode** · METHOD

**Implementable method**

Callback invoked when this damageable actor dies. Override to implement death behaviors (VFX, drop, cleanup, etc.).

## OnTakeDamage

**Runtime** · Server

**Mode** · METHOD

**Implementable method**

Callback invoked when this damageable actor takes damage. Override to modify or observe the incoming damage. Return the final damage value that should be applied.

**Parameters**

- `Damage` · `number` The incoming damage amount before mitigation.
- `DamageEvent` · `FDamageEvent` The damage event payload describing the damage context.
- `EventInstigator` · `WoWController` The controller responsible for causing the damage (may be nil).
- `DamageCauser` · `WoWActorBase` The actor that directly caused the damage (may be nil).
- `HitResult` · `HitResult|nil` The hit result associated with the damage (may be nil for non-point damage).
- `DamageInfo` · `WoWDamageInfo` Mutable damage context. Modify its fields to alter the applied damage.

**Returns**

- `result` · `number` The final damage value to apply after handling.
