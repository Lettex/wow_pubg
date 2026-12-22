# WoWParticleSystemComponentBase

Particle System Component wrapper. Only exposes reflection-only APIs; custom-logic fields/methods are declared in WoWCustomParticleSystemComponentWrapperConfig.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWParticleSystemComponentBase)

**Runtime** · Client

**Group** · Components

**Extends** · [`WoWPrimitiveComponentBase`](WoWPrimitiveComponentBase.md)

## Activate

**Runtime** · Client

**Mode** · METHOD

Activate the particle system component.

**Parameters**

- `bReset` · `boolean` Whether to reset the particle system.

## Deactivate

**Runtime** · Client

**Mode** · METHOD

Deactivate the particle system component.

## GenerateParticleEvent

**Runtime** · Client

**Mode** · METHOD

Generate a particle event to trigger event-driven modules in the particle system.

**Parameters**

- `InEventName` · `string` The name of the event to generate.
- `InEmitterTime` · `number` The emitter time at which the event occurs.
- `InLocation` · `FVector` The location of the event.
- `InDirection` · `FVector` The direction of the event.
- `InVelocity` · `FVector` The velocity of the event.

## GetNumActiveParticles

**Runtime** · Client

**Mode** · METHOD

Get the total number of currently active particles across all emitters.

**Returns**

- `result` · `integer` The number of active particles.

## IsActive

**Runtime** · Client

**Mode** · METHOD

Check if the particle system is currently active.

## SetActive

**Runtime** · Client

**Mode** · METHOD

Set whether the particle system is active.

**Parameters**

- `bNewActive` · `boolean` Whether the particle system should be active.
- `bReset` · `boolean` Whether to reset the particle system.

## SetEmitterEnable

**Runtime** · Client

**Mode** · METHOD

Enable or disable a specific emitter in the particle system by name.

**Parameters**

- `EmitterName` · `string` The name of the emitter to enable or disable.
- `bNewEnableState` · `boolean` Whether the emitter should be enabled.

## SetHiddenInGame

**Runtime** · Client

**Mode** · METHOD

Set whether the particle system is hidden in game.

**Parameters**

- `bNewHidden` · `boolean` Whether the particle system should be hidden.
- `bPropagateToChildren` · `boolean` Whether to propagate to child components.

## SetVisibility

**Runtime** · Client

**Mode** · METHOD

Set whether the particle system is visible.

**Parameters**

- `bNewVisibility` · `boolean` Whether the particle system should be visible.
- `bPropagateToChildren` · `boolean` Whether to propagate to child components.
