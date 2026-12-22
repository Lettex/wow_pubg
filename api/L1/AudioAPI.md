# AudioAPI

AudioAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/AudioAPI)

**Runtime** · Server, Client

**Group** · Audio

## PlayAudio

**Runtime** · Server, Client

**Mode** · METHOD

Play audio at a target location for specified audience.

**Parameters**

- `TargetObject` · `WoWObjectBase|Vector` UUID of the target (PlayerState, BuildingInstance, Marker, or other Actor), or a Vector position where the audio should be played.
- `AudioID` · `SoundPreset` Config identifier for the audio resource to be played. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `Duration` · `number` Length of time (in seconds) the audio should play.
- `Volume` · `number` Volume level of the audio, typically a value between 0 (silent) and 1 (maximum volume).
- `bAllMap` · `boolean` If true, the audio is played across the entire map; if false, it is played only at the specified target.
- `bShowMark` · `boolean` If true, a visual indicator or marker is shown where the audio is played.
- `AudiencePlayerState` · `WoWPlayerStateBase|nil` (Server-only) The specific player who should hear the audio. If nil, the audio is played for all players. On Client, this parameter is ignored and the audio is always played to the local player only.

**Returns**

- `result` · `number` The audio instance UUID (not an EEntityType entity).

## StopAudio

**Runtime** · Server, Client

**Mode** · METHOD

Stop playing audio across all players.

**Parameters**

- `AudioInstanceUUID` · `number` The audio instance UUID (not an EEntityType entity).

## StopAudioByPlayer

**Runtime** · Server

**Mode** · METHOD

Stop audio playback for a specific player.

**Parameters**

- `TargetPlayerState` · `WoWPlayerStateBase` The player for whom the audio will be stopped.
- `AudioInstanceUUID` · `number` The audio instance UUID (not an EEntityType entity).
