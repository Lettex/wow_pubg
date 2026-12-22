# SceneEffectAPI

SceneEffectAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/SceneEffectAPI)

**Runtime** · Server

**Group** · Scene / Environment

## CreateSceneEffect

**Runtime** · Server

**Mode** · METHOD

Create a scene effect at a specified position.

**Parameters**

- `EffectID` · `EffectPreset` Effect configuration ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `EffectPos` · `FVector` Effect position.
- `Duration` · `number` Duration in seconds.

**Returns**

- `result` · `number` Effect instance ID, 0 means creation failed.

## CreateSceneEffectOnActor

**Runtime** · Server

**Mode** · METHOD

Create a scene effect attached to an actor.

**Parameters**

- `EffectID` · `EffectPreset` Effect configuration ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `AttachedActorObject` · `WoWObjectBase` The actor to attach the effect to.
- `Duration` · `number` Duration in seconds.

**Returns**

- `result` · `number` Effect instance ID, 0 means creation failed.

## DestroySceneEffect

**Runtime** · Server

**Mode** · METHOD

Destroy a scene effect.

**Parameters**

- `EffectInstanceID` · `number` Effect instance ID.

## SetSceneEffectPosition

**Runtime** · Server

**Mode** · METHOD

Set the position of the effect.

**Parameters**

- `EffectInstanceID` · `number` Effect instance ID.
- `Position` · `Vector` Effect position.

## SetSceneEffectRotation

**Runtime** · Server

**Mode** · METHOD

Set the rotation of the effect.

**Parameters**

- `EffectInstanceID` · `number` Effect instance ID.
- `Rotation` · `Rotator` Effect rotation.

## SetSceneEffectScale

**Runtime** · Server

**Mode** · METHOD

Set the scale of the effect.

**Parameters**

- `EffectInstanceID` · `number` Effect instance ID.
- `Scale` · `Vector` Effect scale.

## SetSceneEffectVisible

**Runtime** · Server

**Mode** · METHOD

Set the visibility of the effect for a specific player.

**Parameters**

- `EffectInstanceID` · `number` Effect instance ID.
- `PlayerState` · `WoWPlayerStateBase` The player to set visibility for.
- `Visible` · `boolean` Visibility state.
