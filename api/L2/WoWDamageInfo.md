# WoWDamageInfo

Read-only damage context describing a damage event.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWDamageInfo)

**Runtime** · Server, Client

**Group** · DataTypes

## Fields

### `Caster` · `WoWActor`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Logical attacker actor (may be nil).

### `Damage` · `number`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Final damage amount to apply.

### `DamageHitPos` · `number`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Hit body-part / position id (-1 if unset).

### `DamageSubType` · `number`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Damage sub-type id (-1 if unset).

### `DamageType` · `number`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Damage type id (-1 if unset).

### `ImpactPoint` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_ONLY

World-space impact point of the damage.

### `Instigator` · `WoWController`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Controller responsible for causing the damage (may be nil).

### `Source` · `WoWActor`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Direct source actor of the damage, e.g. weapon or projectile (may be nil).

### `Target` · `WoWActor`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Actor receiving the damage.
