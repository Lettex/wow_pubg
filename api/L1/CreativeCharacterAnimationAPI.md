# CreativeCharacterAnimationAPI

CreativeCharacterAnimationAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/CreativeCharacterAnimationAPI)

**Runtime** · Server

**Group** · Animation

## PlayUpperBodyAnim

**Runtime** · Server

**Mode** · METHOD

Play upper body animation.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to play the animation on.
- `AnimID` · `CharacterAnimationPreset` Animation ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `bIsLoop` · `boolean` Whether to loop.
- `PlayRate` · `number` Play rate.
- `StartTimePercentage` · `number` Start time percentage.

## PlayWholeBodyAnim

**Runtime** · Server

**Mode** · METHOD

Play whole body animation.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to play the animation on.
- `AnimID` · `CharacterAnimationPreset` Animation ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `StartTimePercentage` · `number` Start time percentage, default 0.
- `bIsLoop` · `boolean` Whether to loop, default true.

## StopAllAnim

**Runtime** · Server

**Mode** · METHOD

Stop all animations.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to stop all animations on.

## StopUpperBodyAnim

**Runtime** · Server

**Mode** · METHOD

Stop upper body animation.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to stop the animation on.

## StopWholeBodyAnim

**Runtime** · Server

**Mode** · METHOD

Stop whole body animation.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to stop the animation on.
